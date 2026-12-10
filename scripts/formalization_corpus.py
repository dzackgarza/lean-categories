#!/usr/bin/env python3
"""Search the live Formalization Corpus API from repository workflows.

The hosted API is a mandatory Sweep-II discovery surface, not a fallback after
local searches.  The public OpenAPI document is the only endpoint/method
authority for this client:

    https://formalization-corpus.dzackgarza.com/api/openapi.json

The client resolves operations by their OpenAPI ``operationId`` on every run;
paths and HTTP methods are deliberately not duplicated here.  Users who prefer
a generated client should use the client-generation examples exposed by the
Formalization Corpus API reference itself.
"""

from __future__ import annotations

import argparse
import base64
import json
import os
import pathlib
import sys
import urllib.error
import urllib.parse
import urllib.request
from typing import Any, Mapping, Sequence


DEFAULT_OPENAPI_URL = "https://formalization-corpus.dzackgarza.com/api/openapi.json"
OPENAPI_URL = os.environ.get("FORMALIZATION_CORPUS_OPENAPI", DEFAULT_OPENAPI_URL)
USER_AGENT = (
    "lean-categories formalization-corpus client/1 "
    "(https://github.com/dzackgarza/lean-categories)"
)


class CorpusAPIError(RuntimeError):
    """A failed or malformed Formalization Corpus API request."""


def load_openapi() -> dict[str, Any]:
    """Load the authoritative live API contract."""

    request = urllib.request.Request(
        OPENAPI_URL,
        headers={"Accept": "application/json", "User-Agent": USER_AGENT},
    )
    try:
        with urllib.request.urlopen(request, timeout=120) as response:
            value = json.load(response)
    except urllib.error.HTTPError as error:
        detail = error.read().decode("utf-8", "replace")
        raise CorpusAPIError(
            f"{request.full_url} returned HTTP {error.code}: {detail}"
        ) from error
    except (TimeoutError, urllib.error.URLError) as error:
        raise CorpusAPIError(f"failed to reach {request.full_url}: {error}") from error
    except json.JSONDecodeError as error:
        raise CorpusAPIError(f"non-JSON OpenAPI response from {request.full_url}") from error
    if not isinstance(value, dict):
        raise CorpusAPIError(f"non-object OpenAPI response from {request.full_url}")
    return value


def resolve_operation(spec: Mapping[str, Any], operation_id: str) -> tuple[str, str]:
    """Resolve one operation ID to its absolute URL and HTTP method."""

    servers = spec.get("servers")
    if not isinstance(servers, list) or not servers or not isinstance(servers[0], dict):
        raise CorpusAPIError("OpenAPI document has no usable server URL")
    base_url = servers[0].get("url")
    if not isinstance(base_url, str) or not base_url:
        raise CorpusAPIError("OpenAPI document has no usable server URL")

    paths = spec.get("paths")
    if not isinstance(paths, dict):
        raise CorpusAPIError("OpenAPI document has no paths object")
    matches: list[tuple[str, str]] = []
    for path, methods in paths.items():
        if not isinstance(path, str) or not isinstance(methods, dict):
            continue
        for method, operation in methods.items():
            if not isinstance(operation, dict):
                continue
            if operation.get("operationId") == operation_id:
                matches.append((str(method).upper(), path))
    if len(matches) != 1:
        raise CorpusAPIError(
            f"OpenAPI operationId {operation_id!r} resolved to {len(matches)} operations"
        )
    method, path = matches[0]
    return base_url.rstrip("/") + path, method


def call_operation(
    spec: Mapping[str, Any],
    operation_id: str,
    payload: Mapping[str, Any],
    *,
    timeout: float = 120,
) -> dict[str, Any]:
    """Invoke an operation resolved solely from the OpenAPI document."""

    body = json.dumps(payload).encode("utf-8")
    url, method = resolve_operation(spec, operation_id)
    if method == "GET":
        url += "?" + urllib.parse.urlencode(payload)
        body = None
    request = urllib.request.Request(
        url,
        data=body,
        method=method,
        headers={
            "Accept": "application/json",
            "Content-Type": "application/json",
            "User-Agent": USER_AGENT,
        },
    )
    try:
        with urllib.request.urlopen(request, timeout=timeout) as response:
            value = json.load(response)
    except urllib.error.HTTPError as error:
        detail = error.read().decode("utf-8", "replace")
        raise CorpusAPIError(
            f"{request.full_url} returned HTTP {error.code}: {detail}"
        ) from error
    except (TimeoutError, urllib.error.URLError) as error:
        raise CorpusAPIError(f"failed to reach {request.full_url}: {error}") from error
    except json.JSONDecodeError as error:
        raise CorpusAPIError(f"non-JSON response from {request.full_url}") from error
    if not isinstance(value, dict):
        raise CorpusAPIError(f"non-object response from {request.full_url}")
    return value


def decode_content(value: object) -> str:
    """Decode an API base64 content field, tolerating an absent field."""

    if not isinstance(value, str) or not value:
        return ""
    try:
        return base64.b64decode(value, validate=True).decode("utf-8", "replace")
    except (ValueError, UnicodeDecodeError) as error:
        raise CorpusAPIError("malformed base64 content in search result") from error


def search_payload(arguments: argparse.Namespace) -> dict[str, Any]:
    """Build the OpenAPI SearchRequest payload."""

    options: dict[str, Any] = {
        "MaxDocDisplayCount": arguments.max_files,
        "MaxMatchDisplayCount": arguments.max_matches,
        "ChunkMatches": True,
        "NumContextLines": arguments.context,
    }
    if arguments.whole:
        options["Whole"] = True
    return {"Q": arguments.query, "Opts": options}


def print_search(response: Mapping[str, Any], *, whole: bool) -> None:
    """Render search results with decoded source snippets."""

    result = response.get("Result")
    if not isinstance(result, dict):
        raise CorpusAPIError("search response has no Result object")
    files = result.get("Files", [])
    if not isinstance(files, list):
        raise CorpusAPIError("search Result.Files is not a list")

    print(
        "files="
        f"{result.get('FileCount', len(files))} "
        f"matches={result.get('MatchCount', '?')} "
        f"returned={len(files)}"
    )
    for index, file_match in enumerate(files, start=1):
        if not isinstance(file_match, dict):
            raise CorpusAPIError("search result contains a non-object file match")
        repository = file_match.get("Repository", "?")
        filename = file_match.get("FileName", "?")
        language = file_match.get("Language") or "?"
        role = file_match.get("FileRole") or "?"
        print(f"\n[{index}] {repository}\t{filename}\t{language}\t{role}")

        chunks = file_match.get("ChunkMatches") or []
        if not isinstance(chunks, list):
            raise CorpusAPIError("FileMatch.ChunkMatches is not a list")
        for chunk in chunks:
            if not isinstance(chunk, dict):
                raise CorpusAPIError("ChunkMatches contains a non-object entry")
            text = decode_content(chunk.get("Content"))
            if text:
                print(text.rstrip())

        if whole:
            content = decode_content(file_match.get("Content"))
            if content:
                print("\n--- complete file ---")
                print(content.rstrip())


def print_list(response: Mapping[str, Any]) -> None:
    """Render repository names and live index metadata."""

    listing = response.get("List")
    if not isinstance(listing, dict):
        raise CorpusAPIError("list response has no List object")
    repositories = listing.get("Repos") or []
    if not isinstance(repositories, list):
        raise CorpusAPIError("List.Repos is not a list")
    for entry in repositories:
        if not isinstance(entry, dict):
            raise CorpusAPIError("List.Repos contains a non-object entry")
        repository = entry.get("Repository")
        if not isinstance(repository, dict):
            raise CorpusAPIError("repository entry has no Repository object")
        stats = entry.get("Stats") if isinstance(entry.get("Stats"), dict) else {}
        metadata = (
            entry.get("IndexMetadata")
            if isinstance(entry.get("IndexMetadata"), dict)
            else {}
        )
        print(
            f"{repository.get('Name', '?')}\t"
            f"documents={stats.get('Documents', '?')}\t"
            f"indexed={metadata.get('IndexTime', '?')}"
        )


def load_batch_items(path: pathlib.Path) -> list[dict[str, Any]]:
    """Load batch search items from a JSON array or JSON Lines file."""

    text = path.read_text(encoding="utf-8")
    try:
        value = json.loads(text)
    except json.JSONDecodeError:
        value = [json.loads(line) for line in text.splitlines() if line.strip()]
    if not isinstance(value, list) or not value:
        raise CorpusAPIError("batch input must be a nonempty JSON array or JSON Lines file")
    items: list[dict[str, Any]] = []
    for index, item in enumerate(value, start=1):
        if not isinstance(item, dict):
            raise CorpusAPIError(f"batch item {index} is not an object")
        item_id = item.get("ID")
        if not isinstance(item_id, str) or not item_id:
            raise CorpusAPIError(f"batch item {index} has no nonempty ID")
        request = item.get("Request")
        if request is None:
            query = item.get("Q")
            if not isinstance(query, str) or not query:
                raise CorpusAPIError(f"batch item {index} has neither Request nor Q")
            request = {"Q": query}
            if isinstance(item.get("Opts"), dict):
                request["Opts"] = item["Opts"]
        if not isinstance(request, dict):
            raise CorpusAPIError(f"batch item {index} Request is not an object")
        items.append({"ID": item_id, "Request": request})
    return items


def print_batch(response: Mapping[str, Any]) -> None:
    """Render a compact per-query summary for a bulk search response."""

    results = response.get("Results")
    if not isinstance(results, list):
        raise CorpusAPIError("batch response has no Results list")
    for item in results:
        if not isinstance(item, dict):
            raise CorpusAPIError("batch Results contains a non-object entry")
        item_id = item.get("ID", "?")
        status = item.get("StatusCode", "?")
        cache = item.get("Cache") or "-"
        result = item.get("Result") if isinstance(item.get("Result"), dict) else {}
        print(
            f"{item_id}\tstatus={status}\tcache={cache}\t"
            f"files={result.get('FileCount', 0)}\tmatches={result.get('MatchCount', 0)}\t"
            f"error={item.get('Error') or ''}"
        )


def parse_arguments(argv: Sequence[str]) -> argparse.Namespace:
    """Parse CLI arguments."""

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--json",
        action="store_true",
        help="emit the API response verbatim instead of decoded human output",
    )
    subparsers = parser.add_subparsers(dest="command", required=True)

    search = subparsers.add_parser("search", help="run OpenAPI operation searchCorpus")
    search.add_argument("query", help="Zoekt query; bare terms search all repositories")
    search.add_argument("--max-files", type=int, default=20)
    search.add_argument("--max-matches", type=int, default=200)
    search.add_argument("--context", type=int, default=2)
    search.add_argument(
        "--whole",
        action="store_true",
        help="request and decode each complete matching file",
    )

    literature = subparsers.add_parser(
        "literature", help="look up a literary passage or reverse a declaration citation"
    )
    for field in ("work", "locator", "version", "repository", "revision", "declaration",
                  "relation", "provider"):
        literature.add_argument(f"--{field}")
    listing = subparsers.add_parser("list", help="run OpenAPI operation listSources")
    listing.add_argument(
        "query",
        nargs="?",
        default="",
        help="repository query, e.g. repo:mathlib4; empty lists all sources",
    )
    batch = subparsers.add_parser("batch", help="run OpenAPI operation searchCorpusBatch")
    batch.add_argument("input", type=pathlib.Path, help="JSON array or JSON Lines search batch")
    batch.add_argument("--concurrency", type=int, default=16)
    return parser.parse_args(argv)


def main(argv: Sequence[str] | None = None) -> int:
    """CLI entry point."""

    arguments = parse_arguments(sys.argv[1:] if argv is None else argv)
    try:
        spec = load_openapi()
        if arguments.command == "search":
            response = call_operation(spec, "searchCorpus", search_payload(arguments))
        elif arguments.command == "literature":
            fields = ("work", "locator", "version", "repository", "revision", "declaration",
                      "relation", "provider")
            query = {field: getattr(arguments, field) for field in fields if getattr(arguments, field)}
            if not query.keys() & {"work", "locator", "version", "repository", "revision", "declaration"}:
                raise CorpusAPIError("supply a work, locator, version, repository, revision or declaration")
            records = []
            offset = 0
            while True:
                page = call_operation(spec, "lookupLiterature", {**query, "offset": offset})
                if not isinstance(page.get("results"), list) or "next_offset" not in page:
                    raise CorpusAPIError("malformed literature lookup response")
                records.extend(page["results"])
                next_offset = page["next_offset"]
                if next_offset is None:
                    break
                if type(next_offset) is not int or next_offset <= offset:
                    raise CorpusAPIError("literature lookup returned a non-advancing offset")
                offset = next_offset
            response = {"results": records, "next_offset": None}
        elif arguments.command == "list":
            response = call_operation(spec, "listSources", {"Q": arguments.query})
        elif arguments.command == "batch":
            response = call_operation(
                spec,
                "searchCorpusBatch",
                {
                    "Searches": load_batch_items(arguments.input),
                    "MaxConcurrency": arguments.concurrency,
                },
                timeout=180,
            )
        else:  # argparse makes this unreachable.
            raise CorpusAPIError(f"unsupported command {arguments.command!r}")

        if arguments.json:
            json.dump(response, sys.stdout, ensure_ascii=False, indent=2)
            print()
        elif arguments.command == "literature":
            for record in response["results"]:
                print(json.dumps(record, ensure_ascii=False))
        elif arguments.command == "search":
            print_search(response, whole=arguments.whole)
        elif arguments.command == "batch":
            print_batch(response)
        else:
            print_list(response)
    except CorpusAPIError as error:
        print(f"formalization-corpus API error: {error}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

"""Tests of check_plan.py: every rule on a small pair of task documents."""
from __future__ import annotations

import json
import os
import subprocess
from pathlib import Path

import pytest

import check_plan

LINKS = "Formal milestone: lean-categories 015 v2.1; Leaves milestone: lean-cas-dsl-leaves published at 1234567."


def unit(position: int, identifier: str, needs: list[str], description: str = "Write it.", budget: str = "2h", paths: str = "a.md") -> str:
    values = {"order": position, "prerequisites": needs, "requirements": [], "evidence": {"pending": "output"}, "goals": [],
              "description": description, "acceptance": "`just test-commit` exits 0."}
    return (f"### Unit {position + 1}: {identifier}\nPaths: {paths}\nBudget: {budget}\n- [ ] {identifier} id = \"{identifier}\"\n"
            + "".join(f"    {name} = {json.dumps(value, ensure_ascii=False)}\n" for name, value in values.items()) + "\n")


def milestone(number: str, *units: str) -> str:
    return f"## Milestone {number}: Title\nDeliverable: x\nInspect: y\nAcceptance: just test-push\n\n" + "".join(units)


def document(repo: str, issue: int, *milestones: str) -> str:
    return (f"# Tasks for [name](https://github.com/dzackgarza/{repo}/issues/{issue})\n\n{check_plan.START}"
            + "".join(milestones) + check_plan.END + "\n")


@pytest.fixture
def plan(tmp_path: Path):
    """Writes both documents and returns the findings, without those about the original task ids."""
    def run(cas: str, formal: str = "", catalogue: Path | None = None, leaves: str = "") -> list[str]:
        repos = {}
        for repo, feature, text in (("cas-dsl", "002-version-2", cas), ("lean-categories", "015-version-2", formal)):
            path = tmp_path / repo / "specs" / feature / "tasks.md"
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(text or document(repo, 15, milestone("v2.1", unit(0, "T20001", []))), encoding="utf-8")
            repos[repo] = tmp_path / repo
        if leaves:
            path = tmp_path / "lean-cas-dsl-leaves/specs/094-version-2/tasks.md"
            path.parent.mkdir(parents=True)
            path.write_text(leaves, encoding="utf-8")
            repos["lean-cas-dsl-leaves"] = tmp_path / "lean-cas-dsl-leaves"
        findings, _, _ = check_plan.check(repos, catalogue)
        return [line for line in findings if "times, not once" not in line]
    return run


def test_a_correct_plan_has_no_findings(plan):
    text = document("cas-dsl", 2, milestone(
        "v2.1", unit(0, "T004", ["dzackgarza/lean-categories#15:T20001"], LINKS), unit(1, "T005", ["T004"], LINKS)))
    assert [f for f in plan(text) if "spec.md is missing" not in f] == []


@pytest.mark.parametrize("units, expected", [
    ([unit(0, "T004", [], LINKS, "5h")], "needs a Budget of at most 4h"),
    ([unit(0, "T004", [], LINKS, "4h"), *(unit(n, f"T{100 + n}", [], LINKS, "4h") for n in range(1, 13))], "plans 52h, more than 48h"),
    ([unit(0, "T004", [], LINKS), unit(1, "T004", [], LINKS)], "duplicate task id T004"),
    ([unit(1, "T004", [], LINKS)], "order 1 is not its position 0"),
    ([unit(0, "T004", ["T009"], LINKS)], "T009 does not exist"),
    ([unit(0, "T004", ["T005"], LINKS), unit(1, "T005", [], LINKS)], "does not come earlier"),
    ([unit(0, "T004", ["dzackgarza/lean-categories#99:T1"], LINKS)], "belongs to issue 99"),
    ([unit(0, "T004", [], LINKS, paths="")], "declares no Paths"),
    ([unit(0, "T004", [])], "names 0 of `Formal milestone`"),
    ([unit(0, "T004", [], LINKS.replace("v2.1", "v2.9"))], "v2.9 does not exist"),
    ([unit(0, "T004", [], "Investigate the matter. " + LINKS)], "planning verb"),
])
def test_findings(plan, units, expected):
    assert any(expected in line for line in plan(document("cas-dsl", 2, milestone("v2.1", *units))))


def test_missing_milestone_field(plan):
    text = document("cas-dsl", 2, milestone("v2.1", unit(0, "T004", [], LINKS))).replace("Inspect: y\n", "")
    assert any("does not declare Inspect" in line for line in plan(text))


def test_cycle_of_tasks_over_two_repositories(plan):
    cas = document("cas-dsl", 2, milestone("v2.1", unit(0, "T004", ["dzackgarza/lean-categories#15:T20001"], LINKS)))
    formal = document("lean-categories", 15, milestone("v2.1", unit(0, "T20001", ["dzackgarza/cas-dsl#2:T004"])))
    assert any(line.startswith("task cycle") for line in plan(cas, formal))


def test_cycle_of_milestones_without_a_cycle_of_tasks(plan):
    cas = document("cas-dsl", 2, milestone(
        "v2.1", unit(0, "T004", ["dzackgarza/lean-categories#15:T20001"], LINKS), unit(1, "T005", [], LINKS)))
    formal = document("lean-categories", 15, milestone(
        "v2.1", unit(0, "T20001", []), unit(1, "T20002", ["dzackgarza/cas-dsl#2:T005"])))
    findings = plan(cas, formal)
    assert any(line.startswith("milestone cycle") for line in findings)
    assert not any(line.startswith("task cycle") for line in findings)


def test_program_milestone_counts_all_repositories(plan):
    cas = document("cas-dsl", 2, milestone("v2.1a", *(unit(n, f"T{100 + n}", [], LINKS, "4h") for n in range(7))))
    formal = document("lean-categories", 15, milestone("v2.1", *(unit(n, f"T{200 + n}", [], budget="4h") for n in range(7))))
    assert any("milestone v2.1 plans 56h over all repositories" in line for line in plan(cas, formal))


def test_a_feature_outside_the_plan_adds_no_hours(tmp_path):
    """Feature 002 of ai numbers its own milestones from v1.0; feature 050 belongs to this plan."""
    root = tmp_path / "ai"
    for feature in ("002-commits", "050-workspaces"):
        path = root / "specs" / feature / "tasks.md"
        path.parent.mkdir(parents=True)
        path.write_text(document("ai", int(feature[:3]), milestone(
            "v1.1a", *(unit(n - 1, f"T{n:03d}", [], budget="4h") for n in range(1, 8))), milestone(
            "v1.1b", *(unit(n - 1, f"T{n:03d}", [], budget="4h") for n in range(8, 15)))), encoding="utf-8")
    findings, _, _ = check_plan.check({"ai": root}, None)
    assert [line for line in findings if "over all repositories" in line] == [
        "milestone v1.1 plans 56h over all repositories, more than 48h"]


def test_a_finished_correction_is_not_planned_work(plan, monkeypatch):
    correction = unit(1, "T005", [], "Record the findings of the review. Role: correction. " + LINKS, "1h")
    monkeypatch.setattr(check_plan, "VERSION_HOURS", {2: 6})
    over = "version 2 plans 7h, more than its total budget of 6h"
    assert over in plan(document("cas-dsl", 2, milestone("v2.1", unit(0, "T004", [], LINKS, "4h"), correction)))
    finished = correction.replace("- [ ] T005", "- [x] T005")
    assert over not in plan(document("cas-dsl", 2, milestone("v2.1", unit(0, "T004", [], LINKS, "4h"), finished)))


def test_total_budget_of_a_version_is_fixed(plan, monkeypatch):
    cas = document("cas-dsl", 2, milestone("v2.1", unit(0, "T004", [], LINKS, "4h")), milestone("v2.2", unit(1, "T005", [], LINKS, "3h")))
    formal = document("lean-categories", 15, milestone("v2.1", unit(0, "T20001", [], budget="2h")))
    monkeypatch.setattr(check_plan, "VERSION_HOURS", {2: 9})
    assert not any("total budget" in line for line in plan(cas, formal))
    monkeypatch.setattr(check_plan, "VERSION_HOURS", {2: 8.5})
    assert "version 2 plans 9h, more than its total budget of 8.5h" in plan(cas, formal)


def test_delivery_of_catalogue_items(plan, tmp_path):
    items = tmp_path / "items"
    items.mkdir()
    (items / "001-sets.md").write_text("# 001-sets: Sets\n\n### 001.map: map\nkind: map\norigin: native\ncompute: not computable\nengines: Sage: SetMorphism\n", encoding="utf-8")
    cas = document("cas-dsl", 2, milestone("v2.1", unit(0, "T004", [], f"Seal it. Role: test. Items: `001.map`. {LINKS}")))
    findings = plan(cas, catalogue=items)
    assert "catalogue 001-sets: no formalization task delivers 001.map" in findings
    assert "catalogue 001-sets: no contract task delivers 001.map" in findings
    assert not any("no test task" in line or "no leaf task" in line for line in findings)


def test_original_ids_occur_once(tmp_path):
    path = tmp_path / "specs/001-x/tasks.md"
    path.parent.mkdir(parents=True)
    path.write_text(document("cas-dsl", 2, milestone("v1.1", *(
        unit(n, name, [], LINKS, "0.1h") for n, name in enumerate(sorted(check_plan.ORIGINAL_TASKS - {"T007"}))))), encoding="utf-8")
    findings, _, _ = check_plan.check({"cas-dsl": tmp_path}, None)
    assert [line for line in findings if "not once" in line] == ["cas-dsl T007: occurs 0 times, not once"]


def test_exit_status(tmp_path, capsys):
    path = tmp_path / "specs/001-x/tasks.md"
    path.parent.mkdir(parents=True)
    path.write_text(document("cas-dsl", 2, milestone("v1.1", unit(0, "T001", [], LINKS))), encoding="utf-8")
    assert check_plan.main(["--repo", f"cas-dsl={tmp_path}"]) == 1
    assert "version 1  cas-dsl" in capsys.readouterr().out


ITEM = {"kind": "functor", "origin": "native", "engines": "none"}


@pytest.mark.parametrize("change, structural", [
    ({"compute": "identity on data."}, True),
    ({"compute": "total."}, True),
    ({"compute": "as 002.cardinality."}, True),
    ({"compute": "identity; the reflector by listing"}, False),
    ({"compute": "None for general X; Laurent expansion in charts."}, False),
    ({"compute": "total from the parts."}, False),
    ({"compute": "total.", "engines": "Sage: identity"}, False),
    ({"kind": "theorem", "compute": "finite search"}, True),
])
def test_items_that_no_backend_answers(change, structural):
    item = {**ITEM, **change}
    assert check_plan.is_structural(item) is structural
    assert ("leaf" in check_plan.roles_of(item)) is not structural


def leaf_document(prerequisites, role="leaf", paths="a.py"):
    return document("lean-cas-dsl-leaves", 94, milestone("v2.1", unit(0, "T20001", prerequisites, f"Implement it. Role: {role}.", paths=paths)))


SEALED = document("cas-dsl", 2, milestone("v2.1a", unit(0, "T004", [], f"Seal it. Role: test. {LINKS}")))


@pytest.mark.parametrize("prerequisites, found", [([], True), (["dzackgarza/cas-dsl#2:T004"], False)])
def test_a_leaf_task_follows_a_test_task(plan, prerequisites, found):
    lines = plan(SEALED, leaves=leaf_document(prerequisites))
    assert ("lean-cas-dsl-leaves 094 T20001: role leaf, and no test task comes before it" in lines) is found


def test_exemptions_need_a_reason_and_a_use(tmp_path):
    table = tmp_path / "x.tsv"
    table.write_text("task\trule\treason\nlean-cas-dsl-leaves 094 T20001\ttest\t\n", encoding="utf-8")
    with pytest.raises(SystemExit, match="a reason"):
        check_plan.read_exemptions(table)
    table.write_text("task\trule\treason\nlean-cas-dsl-leaves 094 T9\ttest\tthe wire scenario x is its fixed test\n", encoding="utf-8")
    rows = check_plan.read_exemptions(table)
    assert check_plan.order_findings({}, {}, rows) == [
        "test-exemptions.tsv: lean-cas-dsl-leaves 094 T9 needs no exemption of the rule `test`"]


def test_an_exemption_of_an_absent_repository_is_not_judged(plan, tmp_path):
    table = tmp_path / "cas-dsl" / check_plan.EXEMPTIONS
    table.parent.mkdir(parents=True)
    rows = ["lean-cas-dsl-leaves 094 T9", "cas-dsl 002 T9"]
    table.write_text("task\trule\treason\n" + "".join(f"{row}\ttest\ta reason\n" for row in rows), encoding="utf-8")
    text = document("cas-dsl", 2, milestone("v2.1", unit(0, "T004", [], LINKS)))
    needless = [f"test-exemptions.tsv: {row} needs no exemption of the rule `test`" for row in rows]
    assert [line for line in plan(text) if "exemption" in line] == needless[1:]
    leaves = document("lean-cas-dsl-leaves", 94, milestone("v2.1", unit(0, "T20001", [])))
    assert [line for line in plan(text, leaves=leaves) if "exemption" in line] == needless


@pytest.mark.parametrize("role, found", [("leaf", True), ("integration", False)])
def test_only_the_integration_role_changes_a_pin(plan, role, found):
    lines = plan(SEALED, leaves=leaf_document(["dzackgarza/cas-dsl#2:T004"], role, "contract.pin"))
    assert any("it changes contract.pin" in line for line in lines) is found


def test_requirement_ids_are_whole_words():
    assert check_plan.requirement_ids("- **FR-0012**: x (R7), SC-001.") == {"FR-0012", "R7", "SC-001"}


def order_plan(root: Path, *states: str) -> dict[str, Path]:
    """A checkout with one task list whose tasks T004, T005, … have the given boxes."""
    text = document("cas-dsl", 2, milestone("v2.1", *(
        unit(n, f"T{4 + n:03}", [], LINKS).replace("- [ ]", f"- [{state}]") for n, state in enumerate(states))))
    path = root / "cas-dsl/specs/002-version-2/tasks.md"
    path.parent.mkdir(parents=True)
    path.write_text(text, encoding="utf-8")
    subprocess.run(["git", "init", "-q", root / "cas-dsl"], check=True)
    return {"cas-dsl": root / "cas-dsl"}


def test_a_workflow_that_is_not_built_is_a_finding(tmp_path, capsys):
    repos = order_plan(tmp_path, " ")
    (tmp_path / "ai").mkdir()
    assert check_plan.main(["--repo", f"cas-dsl={repos['cas-dsl']}", "--repo", f"ai={tmp_path / 'ai'}"]) == 1
    assert "finding: check of the workflow: it did not run" in capsys.readouterr().out


@pytest.mark.skipif("SPECKIT_FLOW" not in os.environ, reason="SPECKIT_FLOW names no built program of the workflow")
@pytest.mark.parametrize("states, refusal", [
    ("x ", None),
    ("  ", None),
    (" x", "Checked after an unfinished task: cas-dsl/specs/002-version-2/tasks.md:T005"),
])
def test_the_workflow_wants_finished_tasks_first(tmp_path, states, refusal):
    assert check_plan.workflow_refusal(order_plan(tmp_path, *states), Path(os.environ["SPECKIT_FLOW"])) == refusal

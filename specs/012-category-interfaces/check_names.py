#!/usr/bin/env python3
"""Look up every Lean name that the catalogue cites, in one Lean run on a built checkout.

  python3 specs/012-category-interfaces/check_names.py [--project DIR] [--items DIR] [--signatures FILE]

  --project DIR      checkout of lean-categories with built modules; default: this repository
  --items DIR        directory of the item files; default: items/ beside this script
  --signatures FILE  also write one line per name: name, state, full name, kind, module,
                     deprecation, signature, and the items that cite it

The run imports Mathlib and every module of the project that is built. Errors are: a cited name that
is not a declaration (an abbreviated name is reported with the full names that end in it), a
deprecated name, and a cited source file or module that does not exist. A cited line that does not
contain the name is a warning. The exit status is 0 exactly when there are no errors.
The check needs a built checkout, so it is no part of the commit tier.
The Lean part is check_names.lean.
"""
import argparse, collections, pathlib, re, subprocess, sys, tempfile
sys.dont_write_bytecode = True
H = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(H))
from check_catalogue import parse

ROOTS = ('LeanCategories', 'CasCatalogue')
LETTER = r"A-Za-z\u0370-\u03ff\u2100-\u214f\U0001d49c-\U0001d59f"
ID = re.compile(rf"(?<![\w./∈-])([{LETTER}_][{LETTER}\w'!?₀-₉∞ᵒᵈᶠ⁺⁻₊]*(?:\.[{LETTER}\w'!?₀-₉∞ᵒᵈᶠ⁺⁻₊]+)*)(\.\{{[^}}]*\}})?")
FILE = re.compile(r'(?<![\w./])((?:Mathlib|LeanCategories)(?:/\w+)+\.lean)(?::(\d+))?')
MODULE = re.compile(r'(?<![\w./])(Mathlib(?:\.[A-Z]\w*)+)(?![\w/]|\.\w)')


def without_ids(text, slugs):
    """Remove source files and identifiers of items, which are not Lean names."""
    text = re.sub(r'\b[\w/]+\.lean(:\d+)?', ' ', text)
    text = re.sub(r'(?<![\w.])\d{3}(-[a-z0-9-]+)?\.[a-z0-9][a-z0-9-]*', ' ', text)
    text = re.sub(r'(?<![\w.])\.[a-z][\w-]*', ' ', text)
    return re.sub(r'(?<![\w./-])([a-z][a-z0-9-]*)\.[a-z0-9][a-z0-9-]*(?![\w.])',
                  lambda m: ' ' if m[1] in slugs else m[0], text)


def names(formal, slugs):
    """The cited names of a `formal` line, as (name, is a main citation)."""
    text, res, source = without_ids(formal, slugs), {}, None
    def expand(m):
        group = m[2]
        return [m[1] + '.' + x.strip() for x in group[2:-1].split(',')] if group else [m[1]]
    plain = re.sub(r'\([^()]*(?:\([^()]*\)[^()]*)*\)', lambda m: ' ' * len(m[0]), text)
    for seg in re.finditer(r'[^;|]+', plain):
        m = re.match(r'\s*(mathlib|lean-categories|elsewhere|new)\b', seg[0])
        if m: source = m[1]
        rest = seg[0][m.end():] if m else seg[0]
        if source in ('mathlib', 'lean-categories'):
            for part in re.split(r',(?![^{]*\})', rest):
                m = ID.match(part.strip())
                if m and m[1] not in ('new', 'the', 'its', 'and'): res.update((x, True) for x in expand(m))
        whole = text[seg.start():seg.end()]
        if source != 'elsewhere' or 'Lean core' in whole:
            for m in ID.finditer(whole):
                for x in expand(m):
                    if '.' in x or re.search(r'[a-z0-9][A-Z]\w{2}', x): res.setdefault(x, '.' in x)
    return res


def main():
    a = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    a.add_argument('--project', type=pathlib.Path, default=H.parent.parent)
    a.add_argument('--items', type=pathlib.Path, default=H / 'items')
    a.add_argument('--signatures', type=pathlib.Path)
    o = a.parse_args()
    project = o.project.resolve()
    mathlib, build = project / '.lake/packages/mathlib', project / '.lake/build/lib/lean'
    if not (mathlib / 'Mathlib').is_dir():
        sys.exit(f'Mathlib sources not found at {mathlib}: name a checkout with --project')
    files = sorted(o.items.glob('*.md'))
    if not files: sys.exit(f'no item files in {o.items}')
    slugs = {p.stem for p in files}
    cited, err, warn = collections.defaultdict(dict), [], []
    source = {}
    def lines(path):
        if path not in source:
            p = (mathlib if path.startswith('Mathlib') else project) / path
            source[path] = p.read_text().splitlines() if p.is_file() else None
        return source[path]
    for p in files:
        for item, d in parse(p)[1].items():
            formal = d.get('formal', '')
            for x, main_citation in names(formal, slugs).items(): cited[x][item] = main_citation
            for m in FILE.finditer(formal + ' ' + d.get('from', '')):
                s = lines(m[1])
                if s is None: err.append(f'{item}: no source file {m[1]}')
                elif m[2]:
                    line = s[int(m[2]) - 1] if int(m[2]) <= len(s) else ''
                    last = {x.split('.')[-1] for x in names(formal, slugs)}
                    if not last & set(re.findall(r"[^\s.(){}\[\]:,]+", line)) and 'instance' not in line:
                        warn.append(f'{item}: line {m[0]} does not declare a cited name: {line.strip()[:80]}')
            for m in MODULE.finditer(d.get('from', '')):
                base = mathlib / m[1].replace('.', '/')
                if not base.is_dir() and not base.with_suffix('.lean').is_file():
                    err.append(f'{item}: no module {m[1]}')
    modules, unbuilt = ['Mathlib'], []
    for root in ROOTS:
        for p in sorted([*project.glob(root + '.lean'), *(project / root).rglob('*.lean')]):
            rel = p.relative_to(project).with_suffix('')
            (modules if (build / rel).with_suffix('.olean').is_file() else unbuilt).append('.'.join(rel.parts))
    with tempfile.TemporaryDirectory() as t:
        t = pathlib.Path(t)
        (t / 'modules').write_text('\n'.join(modules) + '\n')
        (t / 'names').write_text('\n'.join(sorted(cited)) + '\n')
        r = subprocess.run(['lake', 'env', 'lean', '--run', str(H / 'check_names.lean'),
                            str(t / 'modules'), str(t / 'names'), str(t / 'out')], cwd=project)
        if r.returncode: sys.exit('the Lean run failed; see the message above')
        rows = [l.split('\t') for l in (t / 'out').read_text().splitlines()]
    count = collections.Counter()
    for x, state, full, kind, module, deprecated, signature in rows:
        where = ', '.join(sorted(cited[x])[:4]) + (' ...' if len(cited[x]) > 4 else '')
        count[state] += 1
        if state == 'missing':
            home = [m for m in unbuilt if re.search(
                rf"^\s*(?:@\[.*\]\s*)?(?:\w+ )*(?:def|abbrev|theorem|lemma|structure|class|instance|inductive)\s+(?:\S+\.)?{re.escape(x.split('.')[-1])}(?![\w'])",
                (project / (m.replace('.', '/') + '.lean')).read_text(), re.M)] if x.startswith(ROOTS) else []
            text = f'{where}: {x} is no declaration'
            if home: text += f'; it may be in a module that is not built: lake build {" ".join(home[:3])}'
            elif full: text += f'; near: {full}'
            (err if any(cited[x].values()) else warn).append(text)
        if deprecated: err.append(f'{where}: {x} is deprecated since {deprecated}')
    if o.signatures:
        o.signatures.write_text(''.join('\t'.join(row + [' '.join(sorted(cited[row[0]]))]) + '\n' for row in rows))
    for w in warn: print('warn', w)
    for e in err: print('ERROR', e)
    if unbuilt: print(f'{len(unbuilt)} modules of the project are not built and were not searched')
    print(f'{len(rows)} names in {len(modules)} modules: {count["found"]} found, {count["alias"]} by export, '
          f'{count["missing"]} missing; {len(err)} errors, {len(warn)} warnings')
    return bool(err)


if __name__ == '__main__':
    sys.exit(main())

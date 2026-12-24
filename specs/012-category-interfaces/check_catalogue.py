#!/usr/bin/env python3
"""Check the interface catalogue: format, references, acyclicity, coverage, Mathlib names.

Run from anywhere: python3 specs/012-category-interfaces/check_catalogue.py
  --group G      report coverage for one group of groups.tsv only
  --mathlib DIR  Mathlib checkout; default: the Lake dependency of this repository
  --stats        print the number of items of each category
The last line reports the counts. The exit status is 0 exactly when there are no errors.
The rules are stated in format.md in this directory.
"""
import re, sys, argparse, pathlib, subprocess, collections, tempfile
H=pathlib.Path(__file__).resolve().parent
MATHLIB=H.parent.parent/'.lake'/'packages'/'mathlib'
KIND={'constructor','method','functor','universal','cell','comparison','decision','theorem','map'}
KEYS=['kind','statement','as-functor','why','origin','compute','engines','formal','needs','test','from']
HEAD=['objects','morphisms','kind','paired-with','equality','forgets-to','parallel-routes']
BAD=re.compile(r'\b(TBD|TODO|to be specified|to be decided|decide later|investigate)\b',re.I)
def num(slug): 
    m=re.match(r'(\d{3})-',slug); return m.group(1) if m else slug
def parse(p):
    head,items,cur,key={}, {}, None, None; errs=[]
    for i,l in enumerate(p.read_text().splitlines(),1):
        if l.startswith('### '):
            cur=l[4:].strip(); key=None
            if cur in items: errs.append(f'{p.name}:{i}: duplicate {cur}')
            items[cur]={'_line':i}; continue
        if l.startswith('#') or not l.strip(): 
            if l.startswith('#'): key=None
            continue
        m=re.match(r'([a-z-]+): ?(.*)$',l); d=head if cur is None else items[cur]; ks=HEAD if cur is None else KEYS
        if m and m.group(1) in ks:
            key=m.group(1)
            if key in d: errs.append(f'{p.name}:{i}: key {key} repeated')
            d[key]=m.group(2).strip()
        elif key: d[key]+=' '+l.strip()
        elif cur is not None: errs.append(f'{p.name}:{i}: stray text in {cur}')
    return head,items,errs
def main():
    a=argparse.ArgumentParser(); a.add_argument('--group'); a.add_argument('--mathlib',default=str(MATHLIB)); a.add_argument('--stats',action='store_true'); o=a.parse_args()
    src={}
    for l in (H/'sources.tsv').read_text().splitlines()[1:]:
        s,g,c,t=l.split('\t',3); src[s]=(g,c,t)
    slugs=dict(l.split('\t')[:2] for l in (H/'groups.tsv').read_text().splitlines()[1:])
    err=[]; warn=[]; allit={}; own={}
    for p in sorted((H/'items').glob('*.md')):
        h,it,e=parse(p); err+=e; slug=p.stem
        mine=not o.group or slugs.get(slug,o.group if slug not in slugs else None)==o.group
        for k in HEAD:
            if not h.get(k): err.append(f'{p.name}: header {k} missing')
        for n,d in it.items():
            allit[n]=d; own[n]=slug
            if not n.startswith(num(slug)+'.'): err.append(f'{p.name}:{d["_line"]}: {n} must start with {num(slug)}.')
            for k in KEYS:
                if not d.get(k): err.append(f'{p.name}:{d["_line"]}: {n} lacks {k}')
            if d.get('kind') not in KIND: err.append(f'{p.name}:{d["_line"]}: {n} kind {d.get("kind")}')
            if not re.match(r'(native|derived)\b',d.get('origin','')): err.append(f'{n}: origin')
            if not re.match(r'(mathlib|lean-categories|elsewhere|new)\b',d.get('formal','')): err.append(f'{n}: formal')
            if 'not:' not in d.get('test',''): err.append(f'{n}: test has no `not:` case')
            for k in KEYS:
                if BAD.search(d.get(k,'')): err.append(f'{n}: open wording in {k}: {BAD.search(d[k]).group(0)}')
            if d.get('why','').strip().lower() in('none','none.') and re.search(r'\b(finite(ly)?|countable|PID|principal ideal|Noetherian|decidable|field|Fin)\b',d.get('statement','')): warn.append(f'{n}: hypothesis word in statement but why: none')
    ref=re.compile(r'(?<![\w/.-])((?:\d{3}|[a-z][a-z0-9-]*-[a-z0-9-]+|matrices|graphs)\.[a-z0-9][a-z0-9-]*)(?![\w/])')
    adj={}
    for n,d in allit.items():
        t=[x for x in d.get('needs','').replace(',',' ').split() if x not in('none','none.')]
        adj[n]=[]
        for x in t:
            x=x.strip('.;')
            if x in allit: adj[n].append(x)
            else: (err if not o.group else warn).append(f'{n}: needs unknown {x}')
        m=re.match(r'derived\b(.*)',d.get('origin',''))
        if m:
            ids=[x.strip('.,;()') for x in m.group(1).split() if '.' in x.strip('.,;()')]
            if not ids: err.append(f'{n}: derived without items')
            for x in ids:
                if re.match(r'[\w-]+\.[a-z0-9-]+$',x) and x not in allit: (err if not o.group else warn).append(f'{n}: derived from unknown {x}')
    state={}
    def dfs(n):
        stack=[(n,iter(adj[n]))]; state[n]=1; path=[n]
        while stack:
            v,itr=stack[-1]
            for w in itr:
                if state.get(w)==1: err.append('cycle: '+' -> '.join(path[path.index(w):]+[w])); continue
                if w not in state: state[w]=1; path.append(w); stack.append((w,iter(adj[w]))); break
            else: state[v]=2; stack.pop(); path.pop()
    for n in adj:
        if n not in state: dfs(n)
    cov=collections.defaultdict(set)
    for n,d in allit.items():
        for x in re.split(r'[ ,]+',d.get('from','').split(';')[0]):
            x=x.strip('.')
            if x in src: cov[x].add('item')
            elif re.match(r'(api|leaf|cap|cat|op|con|m):',x): err.append(f'{n}: unknown source {x}')
    for p in (H/'coverage').glob('*.tsv'):
        for i,l in enumerate(p.read_text().splitlines(),1):
            if not l.strip(): continue
            f=l.split('\t')
            if len(f)<3 or f[1] not in('excluded','moved') or not f[2].strip(): err.append(f'{p.name}:{i}: bad line'); continue
            if f[0] not in src: err.append(f'{p.name}:{i}: unknown source {f[0]}'); continue
            if f[1]=='excluded': cov[f[0]].add('excluded')
            elif o.group: cov[f[0]].add('moved')
    miss=[s for s,(g,c,t) in src.items() if (not o.group or g==o.group) and not cov.get(s)]
    for s in miss: err.append(f'uncovered: {s}\t{src[s][2][:110]}')
    if not (pathlib.Path(o.mathlib)/'Mathlib').is_dir():
        warn.append(f'Mathlib sources not found at {o.mathlib}: Mathlib names were not checked')
    else:
        names={}
        for n,d in allit.items():
            if d.get('formal','').startswith('mathlib'):
                for x in re.findall(r'`?([A-Za-z_][\w.\'₀-₉]*)`?',d['formal'][8:].split(' (')[0])[:1]: names[x]=n
        if names:
            with tempfile.NamedTemporaryFile('w',suffix='.txt') as pat:
                pat.write('\n'.join(sorted({re.escape(x.split('.')[-1]) for x in names}))+'\n'); pat.flush()
                r=subprocess.run(['grep','-rhowE','--include=*.lean','-f',pat.name,o.mathlib+'/Mathlib'],capture_output=True,text=True)
            seen=set(r.stdout.split())
            for x,n in names.items():
                if x.split('.')[-1] not in seen: err.append(f'{n}: Mathlib name not found: {x}')
    warn.sort(key=lambda w: not w.startswith('Mathlib sources'))
    for w in warn[:60]: print('warn',w)
    if len(warn)>60: print(f'... {len(warn)-60} more warnings')
    for e in err[:80]: print('ERROR',e)
    print(f'{len(allit)} items in {len(set(own.values()))} categories; sources {len(src)}, uncovered {len(miss)}; {len(err)} errors, {len(warn)} warnings')
    if o.stats:
        for k,v in collections.Counter(own.values()).items(): print(v,k)
    sys.exit(bool(err))
if __name__=='__main__':
    main()

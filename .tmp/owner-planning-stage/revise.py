from pathlib import Path
import subprocess,re
base='ec1ca96e921ab09dd678e451b683c8420451768f'
root=Path('.tmp/owner-planning-stage')
feature='specs/010-public-api-functorial-transport/'
paths=['.specify/memory/constitution.md','AGENTS.md','CONTRIBUTING.md','INTENT.md','FOUNDATIONS.md','README.md','TODO.md',*(feature+x for x in ['spec.md','plan.md','tasks.md','core-obligations.md','api-obligations.md','research.md','downstream-owners.md','declaration-producers.md','declaration-dependencies.dot'])]
p=subprocess.run(['git','cat-file','--batch'],input=''.join(f'{base}:{x}\n' for x in paths).encode(),stdout=subprocess.PIPE,check=True)
import io
s=io.BytesIO(p.stdout)
orig={}
for path in paths:
    header=s.readline().decode().split()
    assert header[1]=='blob', (path,header)
    orig[path]=s.read(int(header[2])).decode()
    assert s.read(1)==b'\n'
d=dict(orig)
def replace(path, old, new, required=True):
    if required and old not in d[path]: print("UNMATCHED",path,repr(old[:120]),flush=True)
    d[path]=d[path].replace(old,new)
def before(path, anchor, insertion):
    assert anchor in d[path],(path,anchor)
    d[path]=d[path].replace(anchor,insertion+anchor,1)
def between(path, start, end, replacement):
    x=d[path]; a=x.index(start); b=x.index(end,a+len(start)); d[path]=x[:a]+replacement+x[b:]
common='[common CAS-DSL constitution v3.14.0](https://github.com/dzackgarza/cas-dsl/blob/1fcf7ddb5dda276e05c6ffe6694240f06f4ae41a/.specify/memory/constitution.md)'
c='.specify/memory/constitution.md'
replace(c,'[kernel constitution v5.0.0](https://github.com/dzackgarza/lean-cas-dsl/blob/main/.specify/memory/constitution.md)',common)
replace(c,'This constitution and the kernel constitution v5.0.0 bind every contributor of this repository.','This constitution and the '+common+' bind every contributor of this repository. References to articles of the archived lean-cas-dsl constitution are historical provenance, not competing authority.')
replace(c,'No kernel, contract, leaf or test may define, extend or certify mathematics.','No kernel, contract, leaf or test may define or extend the mathematical API. Independently verified mathematical propositions may be used as evidence, but the evaluator, native answers and consumer acceptance cannot amend that API.')
before(c,'Sources: `AGENTS.md`, "Role in the programme:', '''- This is a local constitution inheriting the common programme boundaries, not a second
  programme constitution. FOUNDATIONS.md and feature mathematical specifications fix the
  intended mathematics; checked declarations and their proved realization comparisons
  publish it. Research, plans and tasks choose reuse, representation, dependencies and
  implementation at this owner. cas-dsl owns the generic evaluator and protected
  independent end-to-end acceptance, the contract owner projects checked interfaces
  to concrete invocation, and native owners realize the published primitive obligations.
  No downstream artifact is a source of mathematical authority. Preserve every valid
  displaced requirement at its actual owner, with its original acceptance and identity.
- Fix the mathematical question before the formal-library encoding or computation:
  exact domain, codomain, parameters, hypotheses, variance, handedness, defining
  equations/universal property and selected comparisons. Distinguish an abstract
  object, its invariant, its chosen structures, its presentation and its private
  realization. A computational domain is a restriction, not a replacement definition.
  Reuse a library encoding only with the required mathematical correspondence.
  State ordinary realizations and higher/derived semantics with their actual
  universe, truncation and adequacy hypotheses; equivalences retain their data.
  No native terminology, API, test result or protected expectation supplies meaning.

''')
replace(c,'- A richer category must obtain it by composition with a structural functor. An operation row at\n  a richer category is the restriction of the one owner along a stated structural route, with a\n  proof that the two families agree.','''- A richer category obtains an eligible operation by its actual declared structural
  functor and public API; no structural edge alone guarantees every operation or an
  arbitrary lift. An operation row at a richer category is the restriction of its
  owner along a stated applicable route, with the required proof and comparisons.
- Executable definitions take declared public typed inputs, including explicit
  parameters, constants and selected data; any intermediate inputs come from
  guaranteed public operations. Publish the checked dependent expression and full
  family correctness. Actual functors have object and arrow actions and the
  relevant laws; a nonfunctorial choice is not promoted to a functor. No private
  layout, replay, forwarding or extra primitive for a derived operation. A selected
  mathematical model is compared by its actual maps, not by matching representations.''')
replace(c,'- Every operation must be total on its declared domain; no `Option`-valued operation, default or\n  totalizing convention (LC-14).\n- Membership in a domain must be established by the domain\'s own registered evidence procedure;\n  no consumer supplies that proof (LC-18).','''- Every operation is total on its declared mathematical domain. Failure, missing
  admission and a mathematical option object are distinct. No silent default or
  totalizing convention replaces a partial mathematical construction; an independently
  specified totalized function or option-valued mathematical construction retains
  its own exact meaning and comparison (LC-14).
- Establish admission by the domain's own accepted mathematical evidence; do not
  let a consumer assertion or native class supply it (LC-18). An admitted property
  is not a selected point of a noncontractible classifier fibre. Explicit typed
  hypotheses or selected structure can be public inputs; arbitrary native answers
  are not proofs. Domain evidence and executable search/choice are separate.''')
replace(c,'- Two parallel structural routes are identified only by a registered comparison cell, never by\n  precedence or registration order.','''- Two parallel structural routes may be compared only by their actual applicable
  registered comparison cell, never precedence or registration order. Do not
  identify representatives, equal invariants, equal carriers, or equivalences
  of categories. Retain the maps, inverses and coherence at the relevant types.
  A classifier fibre, its propositional truncation and a named selected lift
  have different mathematical roles (FOUNDATIONS.md §§5–6, 44).''')
replace(c,'- A chosen structure (a basis, a generating family, an enumeration, an orientation) is data. It\n  must never be obtained from an existence proof.','''- A chosen structure is data. Existence alone does not determine the choice;
  a separately specified selection may return a witness with its actual data
  and defining laws. Its noncanonical result must be retained for subsequent use.''')
replace(c,'- A missing declaration that a consumer needs is a task of this repository. The workstream of\n  that consumer does the task here, as a formalization author, under this constitution and the\n  review of this repository. While it does that task it states the mathematics at its own\n  generality and never shapes it to a kernel or a leaf. It does not supply the mathematics\n  downstream instead.','''- A missing declaration that a consumer needs is a task of this repository.
  The coordinating workstream commissions a separately assigned formal author
  with only the independently stated mathematical requirement and permitted sources.
  The consuming implementer does not become that author or the protected acceptance
  author; no native research, hidden acceptance inputs, expected answers or
  implementation diagnostics shape the mathematics. Resolve the prerequisite here
  and publish it before the consumer uses it; no downstream substitute.''')
replace(c,'- A consumer workstream enters the single work stream of this repository as follows:','- A separately assigned formal workstream enters this repository as follows:')
replace(c,'in the feature or the repository that owns it and in the role that it names, and\n  then returns (kernel constitution C16, C21).','through the independently assigned producer in the feature or repository that owns it, and\n  then returns to consumption of the published result (common constitution §§I, IV).')
replace(c,'- Nothing that a leaf, a kernel or a test supplies is consulted for meaning or correctness.','''- Nothing that a leaf, a kernel or a test supplies is consulted as authority for
  mathematical meaning or proof of a mathematical law. Consumer acceptance judges
  observed computation; it cannot certify its own implementation or redefine the
  intended question. Prove the formal API and adequacy of its mathematical model
  here. The CAS owner separately proves semantic safety for arbitrary provider
  behaviour and conditional correctness of the actual evaluator, on the declared
  executable fragment with stated grounding/termination hypotheses; upstream
  expression equality alone is not interpreter correctness.''')
# Preserve old citations as historical, rather than presenting them as live authorities.
d[c]=re.sub(r'kernel constitution (C[0-9]+(?:, C[0-9]+)*)',r'archived kernel constitution (historical \1); common CAS-DSL constitution §§II–V',d[c])
d[c]=d[c].replace('kernel constitution,\n"Independent authorship and permitted inputs", C21.','common CAS-DSL constitution §§II, IV and Development Workflow.')
before(c,'**Version**:', '''**Amendment (2026-12-14, M1, M4–M6, M9–M11, M13 and Governance).**
Replace the archived programme authority with the common successor constitution;
separate mathematical specification from realization, property admission from
selected lift, and the coordinating workstream from the independently assigned
formal, implementation and acceptance authors. The former blanket wording about
totalization and consumer authorship could misstate the mathematical domain and
allow downstream design to shape mathematics. Preserve the original proof,
source fidelity, review, definition-first, timing, publication and independent
acceptance obligations. Specific mathematical and release requirements live in
their existing features, not in these durable principles.

''')
replace(c,'**Version**: 5.1.3','**Version**: 6.0.0')
replace(c,'**Last Amended**: 2026-12-12','**Last Amended**: 2026-12-14')
# Governing instructions: exact current sections, no rewriting archived discussion.
a='AGENTS.md'
replace(a,'The governing statement is the lean-cas-dsl constitution, C2 and the policy "Computational\nevidence" ([`.specify/memory/constitution.md`](https://github.com/dzackgarza/lean-cas-dsl/blob/main/.specify/memory/constitution.md)).','The governing statement is the '+common+' §§II–V and the local constitution M1, M9, M13.')
replace(a,'the `lean-cas-dsl` acceptance suite','the `cas-dsl` acceptance suite')
replace(a,'`lean-cas-dsl` acceptance suite','`cas-dsl` acceptance suite')
replace(a,'`lean-cas-dsl` is the sole authority','`cas-dsl` is the sole acceptance owner')
replace(a,'The whole body of evidence is the `lean-cas-dsl` acceptance suite.','Independent end-to-end computational acceptance belongs to `cas-dsl`.')
replace(a,'A consumer\'s workstream that needs a missing declaration does that task here as a formalization\nauthor ([constitution M9](.specify/memory/constitution.md#m9-authorship-permitted-inputs-and-immediate-intake); LC-17).','A consumer workstream commissions a separately assigned formal author here; a consuming implementer never acquires formal or acceptance authorship ([constitution M9](.specify/memory/constitution.md#m9-authorship-permitted-inputs-and-immediate-intake); LC-17).')
replace(a,'[`lean-cas-dsl/specs/architecture.md`](https://github.com/dzackgarza/lean-cas-dsl/blob/main/specs/architecture.md)\nowns the separation of concerns.',common+' owns the programme separation of concerns. The historical architecture discussion is explanatory, not operative authority.')
before(a,'# The evidence model:', '''Read the local [constitution](.specify/memory/constitution.md), the common
CAS-DSL constitution linked there and the actual mathematical specifications.
Source-faithful mathematical requirements and permitted mathematical sources
precede encoding and implementation. An independent formal author receives the
requirement, not native APIs, hidden acceptance expectations or consumer code.
The coordinating workstream orders the existing producer tasks and consumes
their published declarations; it is not itself the consuming implementer's
permission to author the mathematics. Preserve the actual mathematical types,
selected maps and choices, including property versus structure, and independently
proved comparisons of models. Use public typed inputs (including explicit
parameters/constants and selected data) and guaranteed APIs, not private
representations or constructor history. The CAS parent owns actual interpreter
correctness and end-to-end independent acceptance.

''')
# Fix stale live selection instruction at the top; preserve old record migration.
replace(a,'Select the work-unit issue with itree. Use Spec Kit to plan and execute the work.\n> The issue body and comments hold the current plan, tasks, progress and evidence.','Use Spec Kit and the repository-wide definition-first task order in M11 to select and execute work.\n> The issue body and comments supply intake, source and acceptance evidence; the owning feature holds the operative plan and tasks.')
# Historical references in instructions are not current governance.
d[a]=re.sub(r'lean-cas-dsl constitution (C\d+(?:, C\d+)*)',r'common CAS-DSL constitution (archived predecessor: \1)',d[a])
# INTENT: only operative preface; leave historical record intact.
i='INTENT.md'
replace(i,'This paragraph governs the constructor and transport mechanism described in the\nhistorical discussion below. Every constructor input is a typed mathematical\nvalue available as an output of another public API. An executable functor from\nC to D calls only operations guaranteed on every admitted object and morphism\nof C, composes their results, and supplies them to D\'s public object and\nmorphism constructors. Its identity, composition and comparison laws are proved\nat this mathematical owner.','''The common CAS-DSL constitution v3.14.0 and local constitution govern the
historical discussion below. A constructor receives declared typed inputs,
including explicit parameters, constants and selected data; intermediate
inputs are public API results. An executable functor from C to D calls only
operations guaranteed on every admitted object and morphism of C, composes
their results, and supplies them to D's public constructors (or returns an
already typed public value). Its identity, composition and applicable
comparison laws are proved here. Nonfunctorial choices have their own typed
relations and laws. The formal author is independent of consumer/native
implementation and protected acceptance.''')
replace(i,'one-way workflow in which each stage is blind to the later ones.','one-way authority flow and separate authorship, under the current common constitution. Native and protected acceptance inputs do not shape mathematics.')
# Source foundations clarify point vs admission, rank and finite-free.
f='FOUNDATIONS.md'
replace(f,'''means that a point of the homotopy fiber \\((\\mathcal C.A)_x\\) has been supplied.  Thus:

- for a property classifier, it is a proposition;
- for a structure classifier, it includes the chosen structure;
- for a general classifier, it may include higher data.

A mere proof that the fiber is inhabited and a named point of a noncontractible fiber are
not interchangeable.''','''must specify whether it is the property of admission (the propositional
truncation of the homotopy fiber \\((\\mathcal C.A)_x\\)) or a named point
of that fiber, i.e. an actual lift equipped with its comparison to \\(x\\).
For a property classifier (Definition 6.2), the fiber is empty or contractible,
so admission is proposition-valued and has no extra choice up to coherent
equivalence. For a structure classifier or general classifier the fiber may
contain multiple inequivalent choices and higher data. A proof of inhabitation
does not select a point of a noncontractible fiber. Whenever a later construction
uses a chosen lift it must receive and retain that point, its maps and coherence.
This is not a literal equality of representatives.''')
replace(f,'Span dimension is the rank of the\ngenerated submodule. These are cardinal-valued invariants,','For a vector space over a field, dimension is the cardinality of a basis; the generated subspace has that dimension. For a general module use rank of the generated submodule, not an unqualified dimension. These are cardinal-valued invariants,')
replace(f,'The general module definition does not presume a basis.','''The general module definition does not presume a basis. Over an integral
domain with fraction field K require the comparison to dim_K(K ⊗_R M) on
its stated hypotheses, and for a finitely generated PID module the free
rank is the cardinality of its free summand's basis index, not its carrier.
The underlying-set cardinal is a different composite. For instance the
rank of ℤ is 1, whereas its carrier is countably infinite; ℤ/2 has integral
rank 0 but its tensor with 𝔽₂ has dimension 1. The finite-free property is
the existence of a finite basis, not finite rank, finite generation, or
finite projectivity. These distinctions specialize the existing invariant
and presentation definitions, not a replacement of them.''')
# correction to potentially misleading summary line; preserve historical meaning
replace(f,'classifying morphisms; membership is a lift; simultaneous structure is a homotopy limit;', 'classifying morphisms; admission is propositional truncation, and chosen structure is a named lift; simultaneous structure is a homotopy limit;')
# operative contribution guidance: remove actual consumer-authorship rule if present, preserve examples
cc='CONTRIBUTING.md'
d[cc]=d[cc].replace('The workstream of that consumer does the task here','A separately assigned formal author does the task here')
d[cc]=d[cc].replace('kernel constitution v5.0.0','common CAS-DSL constitution v3.14.0')
# write after changes (API and spec changes follow in another script)
for path,x in d.items():
    if x!=orig[path]:
        out=root/'files'/path;out.parent.mkdir(parents=True,exist_ok=True);out.write_text(x)
print('Prepared:',*[p for p in paths if d[p]!=orig[p]],sep='\n')

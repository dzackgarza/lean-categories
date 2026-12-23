from pathlib import Path
import re
root=Path('.tmp/owner-planning-stage/files')
p=root/'specs/010-public-api-functorial-transport/api-obligations.md'
t=p.read_text()
rows=re.split(r'(?=^### \d{3}-[^\n]+-A\d+\s*$)',t,flags=re.M)
# Keep each new normative obligation at its proper row; do not multiply unrelated operations.
rules=[
('013-groups','At independent endpoints Hom(G,H)',{'A12'}),
('030-core-modules-r','Morphism index has domain',{'A05'}),
('062-pointed-sets','A point is x:1→X, not an object',{'A01'}),
('047-ideals-r','The zero ideal is the unit of ideal sum',{'A04'}),
('022-commutative-rings','For commutative R and ideal I, q:R→R/I is the quotient.',{'A03'}),
('056-coord','If e′_M=e_M B_M',{'A02'}),
('048-quotients-modules-r','For the actual linear epi q:M→Q, q(m)=q(m′)',{'A07'}),
]
for j,r in enumerate(rows):
 for prefix,start,keep in rules:
  if not r.startswith('### '+prefix+'-'):continue
  rid=r.splitlines()[0].split('-')[-1]
  if rid not in keep:
   r=re.sub(r' '+re.escape(start)+r'[^\n]*','',r,count=1)
  else:
   if prefix=='013-groups':
    r=r.replace('For fixed G,H the mapping object Hom_Grp(G,H) has identity/composition/evaluation;','For fixed G,H the mapping object Hom_Grp(G,H) has evaluation;')
   elif prefix=='062-pointed-sets':
    r=r.replace('A point is (X,x:1→X)','A pointed object is (X,x:1→X)')
   elif prefix=='047-ideals-r':
    r=r.replace('Identity is zero;','The unit of sum is the zero ideal;')
   elif prefix=='056-coord':
    r=r.replace('determinants/traces/rank are observations of the abstract maps via the specified comparison.','Coordinate determinant and trace are observations of square coordinate matrices; abstract rank, determinant and trace have the separately stated mathematical domains.')
   elif prefix=='048-quotients-modules-r':
    r=r.replace('quotient membership/equality via relation submodule','quotient equality and the actual relation-submodule membership predicate')
 if r.startswith('### 001-sets-A58'):
  r=r.replace('sqrt_ℝ:ℝ⟶ℝ uses Real.sqrt (zero on negative reals);','the explicitly totalized function sqrtTotal_ℝ:ℝ⟶ℝ uses Real.sqrt (zero on negative reals);')
 if r.startswith('### 037-schemes-over-ring-A03'):
  r=r.replace('Affine objects and arrows over Spec R are the opposite of the actual commutative R-algebra objects and maps;','Affine schemes over Spec R are contravariantly equivalent to commutative R-algebras;')
 # Eliminate overly strong iff about determinant lines: this is an admitted domain, not necessary condition on exterior power.
 r=r.replace('det M=∧ⁿM is an invertible module only on the finite locally free constant-rank n locus (or explicitly rank-stratified counterpart);','on the finite locally free constant-rank n locus (or explicitly rank-stratified counterpart), det M=∧ⁿM is an invertible module;')
 r=r.replace('bounded finite-projective/free models only on the actual perfect/finite projective-dimension locus.','bounded finite-projective models require the actual perfect locus; bounded finite-free models require their own stronger existence/admission conditions.')
 r=r.replace('the conormal map I/I²→Ω_{P/R}⊗_P A for P=R[x_s], followed by the quotient to Ω_{A/R}','the conormal map I/I²→Ω_{P/R}⊗_P A for P=R[x_s], whose cokernel is Ω_{A/R}')
 rows[j]=r
p.write_text(''.join(rows))
a=root/'AGENTS.md'; t=a.read_text();t=t.replace('**The whole body of evidence is the `cas-dsl` acceptance suite.** Correctness evidence','**Independent CAS acceptance is distinct from formal proof evidence.** Computational acceptance evidence')
a.write_text(t)
print('refined mathematical statements and AGENTS',flush=True)

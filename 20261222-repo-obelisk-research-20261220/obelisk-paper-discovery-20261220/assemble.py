from works import *
from urllib.parse import quote
from html import escape
import itertools
base=Path.cwd()
v=H/'Downloads/Obelisk-Von-19Dec'
s2=v/'S2-SheetsDisjoint-n11-n12'
ms=read('manuscripts/findings.csv')
co=read('sessions/findings.csv')
arc=read('archives/findings.csv')
br=json.load(open('branch-papers.json'))
gh=json.load(open('remote-evidence.json'))
works=read('works.csv')
more=read('extra.csv')
assert len(ms)==159 and len(br)==13
ms[152].update(title='Six modes: global fermionic magic optimum and the equality orbit',statement='For six complex fermionic modes and either fixed parity, the minimum balanced self-convolution purity is 23/128. The maximum Rényi magic is ln(128/23). The note identifies one optimizing Spin(12) orbit per parity up to phase.',status='Written global argument • certificate arithmetic independently checked',scope='MS146 and CONV-20 describe the earlier slice. The later normal form and equality classification remain written arguments. See Reconciliation.md.',line='5',companion=str(base/'six-mode-check.txt'))
for x in (ms[145],co[19]):x['scope']+=' Historical boundary. MS153 gives the subsequent global six-mode argument for each fixed parity.'
co[20]['scope']+=' See P02 and P03 for the separate n = 11 and 12 evidence.'
for x in arc[12:14]:x['scope']+=' The link is evidence for the reference. Original member unresolved.'
fields='id title statement status scope source line companion collection'.split()
def new(i,t,a,b,c,d,l,e=''):
 return dict(zip(fields,[i,t,a,b,c,str(d),str(l),str(e)]))
rev=[]
for j,(r,num) in enumerate(zip(br,[1,2,2,3,4,7,5,6,7,20,8,9,9]),1):
 parent=ms[num-1]
 typ='Article revision'
 if j==3:typ='Companion note'
 if j==10:typ='Conference edition'
 rev.append(new(f'BR{j:02}',clean(r['title']),clean(r['abstract'],4500),typ+' • proposed on GitHub',f"Related to {parent['id']}. "+('Split from a combined preprint. ' if num in (7,9) else '')+'PR 1 at df21893. Abstract transcribed from the branch. Publication and peer review unverified.',r['url']+'#L'+str(r['line']),r['line'],parent['source']))
p=[]
def add(t,a,b,c,d,l,e=''):p.append(new(f'P{len(p)+1:02}',t,a,b,c,d,l,e))
add('When a discarded subsystem stops being free purification','For a finite channel N and a projective measure-and-prepare side channel F, R(N ⊗ F) = max(0, R(N) − log₂ m). After merging identical outputs, m is the smallest sector dimension among vertices of the output hull. Interior sectors can be smaller.','Written mathematical note','Output-only trace distance and input rank. Allows correlated inputs across uses. The note also gives an exact one-blocklength ceiling formula at zero error.',v/'Side-channels.md',19)
for n,key in [(11,'Eleven'),(12,'Twelve')]:
 f=s2/f'KrylovPBHCert{key}.lean'
 b=f.read_bytes()
 h=hashlib.sha256(b).hexdigest()
 assert h+'  '+f.name in (s2/'SHA256SUMS').read_text()
 loc=b.find(('cone_blind_over_time_eq_zero_'+key.lower()).encode())
 assert loc>0 and ('sheetsDisjoint_'+key.lower()).encode() in b
 add(f'Temporal observability at n = {n}',f'The standalone module supplies SheetsDisjoint {n} and the resulting unconditional zero blind space over time at that size.','Standalone Lean source • historical check reported',f'Companion to CONV-21. Source hash verified, no build here. Separate from the frozen n = 2 through 10 suite. SHA-256 {h}',f,b.count(b'\n',0,loc)+1,s2/'LANDING.md')
add('Do strictly increasing rings and averaged faces suffice?','At n = 2 an exact resultant excludes a shared eigenvalue for a > 1. At n = 3 elimination isolates a candidate near rings (1, 4.368125, 24.217584) with a smallest singular value around 1.2 × 10⁻²⁹⁹.','Exact elimination reported • numerical candidate','The document title overstates the conclusion. Exact rank loss at the algebraic point remains open. This concerns a broader family of geometries.',v/'S2-averaged-faces-n3-counterexample/DRAFT_OPEN_ENTRY.md',8)
def w(n,t,a,c,l=None,st='Written result',peer=''):
 r=works[n-1];assert int(r['id'][1:])==n
 add(t or r['title'],a,st,r['id']+'. '+c,r['source'],l or r['line'],works[peer-1]['source'] if peer else '')
w(12685,'Acquisition from empty windows','Endpoint attenuation and pooled binary empty-window probabilities recover the same parameters as full counting. Exact identification needs n(n+3)/2 settings with loops and n(n+1)/2 without loops in the worst case.','Counts distinct probability settings. Finite sampling is a separate cost.',91)
w(12685,'Recovery with one control direction missing','For strictly positive off-diagonal patterns at unit efficiency, at least n−1 control dimensions are necessary. At dimension n−1 the hyperplane perpendicular to h works exactly when h has full support.','Same source as P05, different access constraint.',229)
w(6057,'Which differences can a future permission set realize?','Differences of two ideals are exactly the order-convex subsets. Every binary difference occurs iff the poset has no three-element chain. In that case an affine encoder needs all m principal bits.','Distinguishes the full difference set from the full state cube, which requires an antichain.',15)
w(6057,'Entropy of random downward closures','For independent fair switches the probability of ideal J is 2^(−m + |J| − |max J|). Its Shannon entropy in bits is the sum over x of 2 raised to minus the number of elements strictly above x.','Same study as P07. The law on preparations matters.',21)
w(10910,'From comparison symmetry to signed rewrite ambiguity','A frame-natural deterministic partial actor has five possible restrictions to ordered positive pairs. One live changing event fixes the turn there. For every multiplicative signed realization in rank r ≥ 4 there is one rewrite family with 2^r signed actions at fixed unsigned endpoint and firing parity.','Nondegenerate binary alternating profile space. The order of quantifiers matters.',7)
w(5660,'Obstruction to periodic eleven-site recovery','Any two cosets of the audited period collide on some balanced cut. An inclusion-minimal certificate uses 123 cuts. Any sharp menu must meet at least 16 cosets.','The unrestricted eleven-site minimum remains open.',3)
w(5660,'When mandatory rows separate nonlinear from affine completion','At five sites, the four specified compulsory rows force an affine minimum of 128 against a nonlinear 64. If the rows are optional, both optima are 64.','A finite separation with an explicit control.',5)
w(6004,'How much change does moving a shared anchor require?','At most two returns preserve the two reference operations up to exchange on ports generated by the three anchors. Keeping their names forces identity. With t substitutions tolerated, moving the shared anchor needs at least 2t+1 observed register differences.','The temporal conclusion requires the stated error model and recovery at each step.',3)
w(6030,'Indispensable handoffs without mixed response','Each link can be necessary for perfect transmission even when the mixed response vanishes. A second example permits perpetual returns.','Counterexamples to forcing a second-order effect from transmission alone.',3,'Negative result')
w(3848,'A five-vertex minimum and a seventeen-vertex symmetry minimum','The stated ThreeWitnesses law admits five vertices. Requiring covariance under all graph automorphisms raises the reported minimum to seventeen.','Stronger result rests on a finite census. See the separate exchange construction.',None,'Written proof and reported census',3862)
w(3862,'The self-recording Paley exchange','A proposed local response and current contact can record the missing distinction in one exchange on the existing seventeen comparison positions.','The triple partition alone does not supply an update law.',None,'Conditional construction',3848)
w(3895,'Success under every grouping','Every bracketing succeeds exactly when all prefix checksums including the empty prefix are distinct. A repeated checksum cuts out a zero-total interval that can be bracketed first.','Uses the specified operation on valid intermediate records.')
w(11423,'Reconstruction from reciprocal binary probes','The specified spectral and reciprocity assumptions give a ball state space, common neutral state, repeatable instruments and affine reversibles.','An operational result under explicit axioms. Consult its countermodels and representation separately.',1,'Conditional characterization',11418)
w(11418,'Capacity obstruction to binary composition','A composite admitting independent preparation, compatible tests and the specified preservation properties has capacity at least rs for component capacities r and s. Two distinguishable binary factors already need four.','Addresses the limits of representing the composite by a single binary ball.',None,'Conditional obstruction',11423)
w(11420,'Realizing the operational ball in exterior algebra','A faithful realization represents the supplied ball and its tests. Positivity of the affine functional on the cone reduces to s ≥ ‖y‖.','Representation of a given structure. No uniqueness of the ambient physical theory is inferred.',1,'Realization',11423)
w(3426,'Adaptive identification of oriented turns','Among 56 turns, three adaptive local input settings suffice. Four fixed settings are necessary and sufficient. With only X or Z allowed at every site, the two parity halves give all optimal fixed menus.','One result in a larger foundations volume.',None,'Written result',5679)
w(5679,'Obelisk • The derivation book','A book-length development following the missing joint coordinate through closed-word signs, simultaneous compilation and memory costs.','A synthesis containing many constituent results. Compare W01697 through W01702.',1,'Synthesis',3426)
for n in range(1697,1703):
 r=works[n-1];w(n,'Foundations • '+r['title'],r['statement'],'One chapter of a six-part project. Text shown is an extract.',None,'Written chapter')
def disk(pat,a,c,l,st='Written result'):
 x=next(y for y in more if y['kind']=='Disk' and pat in y['title'])
 add(x['title'],a,st,c,x['source'],l)
disk('Start with a contrast','Closing retained observables under allowed operations takes at most n−dim V₀ strict enlargements. Equality on the final space is equivalent to agreement on every allowed sequence probability and terminal unnormalized expectation.','The basis includes the constant observable. Normalizing a positive-probability update gives the new state.',56)
disk('Exact geometric shortcuts','For the specified cone K and finite retained normals with nonnegative heights, a redundant target has a certificate k + λvᵢ + μvⱼ using at most two retained normals and nonnegative coefficients.','Includes the truncated reference cone studied in the note.',103)
disk('observer is inside','Every nonzero complete joint record is a signed spanning star. All centers and sign choices occur, giving 1 + n·2^(n−1) records with zero included.','The model imposes simultaneous validity of the sharp pair answers on the same three-qubit sites.',48)
disk('Entropy-binding portfolios','The gain G of a context-dependent binding is positive exactly when no binding is optimal in every positive-mass context. A perfect selector with expected incremental cost s leaves gain G−s.','Requires comparable costs and the specified context distribution.',183)
disk('Shannon binding','Invariance under a fixed radial contraction and a common continuous limit at the apex force a constant binding. A fixed error per step can accumulate.','A conditional selection constraint. The contracting map is an injection into a subdomain.',8,'Conditional result')
disk('Peripheral–Constitutive','The proposed scale measures the expected system-wide effect of rejecting a claim, conditional on a specified belief or practice system.','Context, nuisance dimensions and validation design are central. No universal calibrated sentence score is established.',5,'Measurement proposal')
def remote(i,a,c,st):
 x=gh[i];add(x['title'],a,st,c,x['url'],1)
remote(13,'Independent endpoint gains obscure passive readings. Vectors c in the relevant incidence kernel give log invariants Σ cₑ log pₑ. A controlled response protocol uses J = χ − diag(q) + 2qqᵀ to recover additional information.','Conditional two-arm model with positive readings. Compare the passive and active access assumptions.','Written conditional result')
remote(18,'With paired histories the mean product response measures the squared weight of patterns avoiding a redrawn set. A single k-support among N sites can be located with at most k⌈log₂ N⌉ binary group questions.','Counts ideal group questions. Repeat samples and access to matched histories carry costs. See the companion review.','Instrument design')
p[-1]['companion']=gh[19]['url']
remote(20,'A quarter-turn spacing argument optimized odd orders separately. The observed sum includes cross terms, invalidating the original simultaneous guarantee.','Preserve the correction to claim 4 of Theorem 5 with the axis laws.','Correction')
remote(27,'The full-pair ratio is strictly below η² + 2 in finite instances. The universal additive constant 2 is sharp.','Sharpness is across the family. The source explicitly leaves the fixed-η supremum separate.','Written bound')
p[-1]['companion']=gh[28]['url']
groups={'Manuscripts':ms,'Branch editions':rev,'Further results':p,'Conversation sources':co,'Archive sources':arc}
main=[]
for k,rr in groups.items():
 for x in rr:x['collection']=k;main.append(x)
assert len(set(x['id'] for x in main))==len(main)
save('Papers.csv',([r[f] for f in fields] for r in main),' '.join(fields))
print(len(main),len(p))

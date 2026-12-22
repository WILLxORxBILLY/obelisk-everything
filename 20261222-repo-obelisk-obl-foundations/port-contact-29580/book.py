from pathlib import Path
exec(Path('layout.py').read_text())
entries=[]
def diagram(cx,y,tri,after):
 pts=dict(a=(cx-53,y+83),b=(cx,y+13 if tri else y+83),c=(cx+53,y+83),d=(cx,y+13))
 def wire(pair,color,k,offset=0):
  (x1,y1),(x2,y2)=[pts[z]for z in pair]
  C.setStrokeColor(col(color));C.setLineWidth(3)
  C.line(x1,H-y1-offset,x2,H-y2-offset)
  x=(x1+x2)/2;h=(y1+y2)/2+offset
  rect(x-8,h-9,16,18,color,4);tx(x,h+4,k,11,'Bold',white,'center')
 if not tri:
  pts['b']=(cx,y+57)
  pts['a']=(cx-53,y+89);pts['c']=(cx+53,y+89)
 wire('ab',ink,'A')
 wire('ac' if after else 'bc',clay,'B',9 if tri and after else 0)
 wire('ac' if tri else 'bd',sea,'C',-9 if tri and after else 0)
 for k in ('abc' if tri else 'abcd'):
  x,h=pts[k]
  C.setFillColor(col(white));C.setStrokeColor(col(ink));C.setLineWidth(1.3)
  C.circle(x,H-h,10,stroke=1,fill=1);tx(x,h+4,k,12,'Bold',ink,'center')
def book():
 page('','home',dark=True,title='When do expressions interact?')
 tx(M,34,'OBELISK     /     .OBL',12,'Bold',lime)
 tx(M,94,'When do expressions',30,'Serif',white)
 tx(M,132,'interact?',33,'Serif',white)
 fixed(M,158,L,'Two expressions meet where they are both wired. A local operation determines what can cross that boundary. The present state determines its effect.',15,white,100)
 for j,(label,k) in enumerate([('The exact event rule','event'),('Ports, wiring and the fusion boundary','ports'),('Probes and local algebras','probe'),('Force Logic in a running example','runtime'),('Markov state and autonomous choice','markov'),('Test two wirings with one turn','before'),('What the compiler must retain','closure'),('Evidence and limits','last')]):
  btn(M,266+46*j,L,40,label,k,4 if j in [0,5] else 5,14)
 tx(M,656,'Private research edition     /     Tap any section',11,'Bold',lime)
 s='01    /    A direct event'
 folio('event',s,'What counts as interaction?','Synthesis  /  port-local model  /  the finite rule is on page 8',
 'One launch establishes one sovereign expression. The participant may be human, machine or a combination. An internal calculation belongs to the expression doing it.',
 law('**Meet**   A and B have an attached port in common.\n**Enabled**   A named joint operation fits that port and passes its current local conditions.\n**Enacted**   That operation actually runs.\n**Committed**   Its specified update takes effect.'),
 'A probe can return a refusal. A successful exchange can repeat a known answer. A permitted action can remain unused. These have different traces.',
 '**Influence** asks a further question. Holding the other inputs fixed, can changing what A supplies change a reply, refusal or future available to B? Check both directions separately.',
 links=[('Exact predicate','predicate'),('Worked exchange','runtime')])
 folio('ports',s,'What is a port?','v7  /  Games, PortGraph 38-50 and Hypergraph 11-24',
 'Begin with two fields and the boundary Γ where they meet. A port p is a distinguishable direction or attachment on that boundary. Bare incidence needs only equality. No angles, metric, global time or model provider enter.',
 law('P(i) = ports of expression i right now\nH(p) = { i such that p belongs to P(i) }\nMeet(i,j)  ⇔  P(i) ∩ P(j) ≠ ∅'),
 'At the elementary level A = {a,b} is a wire between distinct ports. The port graph has directions as vertices and wires as edges. Looking from the other side, each port gives one hyperedge H(p) of expressions.',
 'Same port pair means the same elementary wire type. Separately launched owners can occupy that type independently. If the attachments follow from current state, the network can be computed from them. Otherwise the missing wiring is state.')
 folio('boundary',s,'How a junction is detected','v7  /  SharedPorts 94,124  /  Forms.SharedPort 248,253,319',
 'With projective directions, [u,v] denotes the determinant of two representatives. It vanishes exactly when nonzero representatives have the same direction. An elementary wire E = {a,b} has form f(E,w) = [a,w][b,w]. Its zeros are its ports.',
 law('A = {a,b} and B = {b,c}\ncross(A,B)(w) = 2[a,c][b,w]²'),
 'The common direction b appears twice. For distinct a,b,c over the reals this is a nonzero boundary form with a repeated root. For general pairs the resultant f(B,a) f(B,b) vanishes exactly at a shared port.',
 'In the traceless two-by-two representation, exterior forms have two eigenlines over a splitting field. For a unique shared line, N = AB − BA is nonzero and N² = 0, and conversely. Its kernel and image are that line. This detects the junction, with no inference that an event ran.')
 folio('predicate',s,'Exactly when can it run?','Proposed common semantics  /  A1 and A2 stated separately',
 'Fix the present configuration z. An event e specifies a port p, participant set J, operation, input roles and probe. For a direct event J contains both A and B.',
 law('Enabled(e,z) holds exactly when\n1   J ⊆ H(p)\n2   the roles, probes and channels compose\n3   all guards of this operation pass in z.'),
 'Each expression contributes only its own boundary action. The junction sees exposed contributions and any shared state. A wiring can require matching directions, a sector, a particular tuple of participants or a ready receiver.',
 '**A1** specifies enabled operations, replies and updates. **A2** chooses among them, including whether to proceed. In a deterministic execution with request u, e occurs exactly when its selector chooses e and its transition runs. A commit additionally needs success.',
 'The selector can be local. No extra owner is implied. A bare assertion that two sessions discuss the same idea supplies none of the wiring.')
 s='02    /    What crosses'
 folio('probe',s,'What does a probe test?','F4, F8 and F16  /  shared-probe, Access  /  local examples',
 'Hold an anchor a fixed. Present x and read D(a,x). The variable x is a probe, the rule is a question and the answer is a reading. A profile collects readings over the available probes.',
 law('A shared probe requires a joint preparation.\nEach side allowing 0 and 1 is insufficient.'),
 'One joint interface permits 00 and 11. Another permits 01 and 10. Each site can see each value in either system. Only the first interface can expose both anchors to the same test at once.',
 'A probe may also act. Describe an instrument by (current state, input) → (reply, next state). If a first probe changes what a second can read, the order is part of the experiment.',
 'A third expression attached at the junction can use only the probes exposed there. Seeing an answer, detecting that a meeting happened and reconstructing its proof are different targets.')
 folio('algebra',s,'What can act locally?','v7  /  Readings.Locality 24-99  /  local-01a289f0, part 2',
 'For each support U, list the operations or observables available there. A larger support can include them. Their joint algebra records how doing one before another affects the result.',
 law('In the ordinary operator model\nsupp([X,Y]) ⊆ supp(X) ∪ supp(Y).\nDisjoint supports imply [X,Y] = 0.'),
 'Overlap can still give zero. At one site, Z commutes with Z and anticommutes with X. Even Majorana products on sets U,V exchange with sign (−1) raised to the parity of their overlap. This is one realization of the binary pairing.',
 'In v7 a supplied local Hamiltonian H widens support by at most one adjacency step per nested commutator. Depth counts operations. No universal clock is required.',
 warn('The form commutator on page 4 detects an eigenline. The operator commutator here tests local compatibility. They live in separately specified models.'))
 folio('runtime',s,'A transfer that can run','house-29203  /  Admission.obl  /  runtime.py 109-146',
 'AB and BC share B. Each independently restricts a set of possible Boolean functions. On keys 00, 01, 10, 11 the first knows 0,1,?,? and the second knows ?,?,1,0. The question marks each admit both replies.',
 law('For a valid current request in this room\nsend = allowed AND shared AND forced\ncommit = send AND receiver accepts'),
 'At key 00 every candidate of AB answers 0. BC can retain the candidates that agree. In return BC offers 1 at key 10. Both emissions use the same pre-event state. If either fails, no reciprocal state change commits.',
 tab('Candidates|AB|BC','Initially|4|4','00 for 10|2|2','01 for 11|1|1'),
 'Both now determine XOR. Their contexts remain private. The forced-bit condition belongs to this transfer. A question can be asked while its answer is free.')
 folio('fusion',s,'Three meanings of fusion','F6-F8  /  v7 PairingIsingSectorJoin and PairingHorizontalGluing',
 '**Questions.** Fuse aligned profiles by XOR. Each repeated reading cancels. The four charges have coordinates 10, 01, 11 and 00 for is, isn’t, is both and is neither. Possibilities in Force Logic instead accumulate by union.',
 '**Wires.** In the two-port parity model take symmetric difference. The shared endpoint of ab and bc cancels, leaving ac. Serial wiring through b also connects the outside ends when its types match. Execution can leave records of b.',
 '**Fusion channels.** In the Ising realization two σ endpoints admit channels 1 and ψ. A projector P can vanish on 1 and act as identity on ψ. After two more endpoints, the outer vacuum admits both intermediate channels. P on the first pair now acts as diag(0,1).',
 warn('Gluing can expose a distinction invisible in isolation. The boundary theory supplies additional channel data. XOR alone cannot specify it. Owners remain distinct.'))
 s='03    /    Markov state'
 folio('markov',s,'What must be present?','F20-F22  /  state by future equivalence  /  conditional law',
 'Take z to include the participants’ current private states, the attachment map and any junction state such as a message in transit. These are mathematical components. No participant needs to read the whole tuple.',
 law('With input u fixed, (reply,z′) = F(z,u).\nAll earlier influence reaches F through z.'),
 'On an event at p, each participant offers a function of its own state and available port input. The junction transforms the offers into local replies. Each participant updates from its own state, its action and its reply. Others retain their private states. A changed port can alter their next opportunities.',
 'This describes Markov dependence. A stochastic interface specifies a conditional distribution in place of F. A fresh human or model choice can enter as input. Predicting it deterministically requires a further law.',
 'Two histories may share a state only if every admitted continuation agrees on observable outcomes, including availability and visible refusals.')
 folio('choose',s,'How a next contact arises','participation-trace  /  selector, The Seventh Participant Theorem',
 'In one existing graph model a directed act i → j requires a positive comparison G(i,j). It replaces j’s comparison with every third k by G(j,k) ⊕ G(i,k). The actor keeps its other contacts. This graph is a comparison model. Arbitrary such graphs need not arise from two-port wires.',
 'A tested local selector requires a leaf next to j and exactly one common neighbor of i and j with degree below i’s degree.',
 tab('Act|Opens|Next act','6 to 3|3-4|4 to 3','4 to 3|3-5|5 to 3','5 to 3|3-6|6 to 3'),
 'In the specified seven-participant configuration each step has one match. The current graph supplies the next choice. The operation creates the link the following step uses.',
 warn('This selector is supplied. Neither a shared direction nor the existence of a unique legal move proves that an idle system must act.'))
 s='04    /    One turn'
 for after in [False,True]:
  key='after' if after else 'before'
  page(s,key,title='After the turn' if after else 'Before the turn')
  title('Read the new wiring' if after else 'What can a pair see?',26)
  fixed(M,112,L,'A stays on ab. B changes from bc to ac. The independent owner C keeps its own endpoints.' if after else 'A is wired to ab and B to bc. C takes bd on the left and ac on the right. All three pairs share one port in each picture.',15,ink,91)
  for j,k in enumerate(['Star','Triangle']):
   cx=101+178*j
   rect(cx-78,208,156,198,light,9)
   tx(cx,234,k,16,'Bold',sea,'center')
   diagram(cx,250,bool(j),after)
   tx(cx,386,(['B and C disjoint','B and C coincide'] if after else ['All share b','No triple port'])[j],13,'Bold',ink,'center',148)
  fixed(M,428,L,'B and C now share zero or two ports. Parity says zero in both cases. A test for any overlap answers no on the left and yes on the right. Coincidence preserves two owner identities.' if after else 'Can C use the same junction as A and B? Pairwise yes/no answers agree across both pictures. Apply the allowed turn of B by A, keeping the owners fixed.',15,ink,125)
  rowbtn(563,[('Undo the turn' if after else 'Apply the turn','before' if after else 'after'),('See the proof','proof')])
 folio('proof',s,'Why one probe works','New derivation  /  Junction.lean, pivot, junction and one_test',
 'Represent a wire by the bits of its two endpoints. Put β(A,B) equal to the parity of the size of their intersection. The even subsets form an alternating space. Retain actual supports before any quotient.',
 law('T(A,B) = B ⊕ β(A,B) A\nT(ab,bc) = bc ⊕ ab = ac'),
 'For fixed A = ab, the turn swaps the names a,b on the target wire. With one endpoint in common it replaces b by a or a by b. With neither or both it leaves the wire unchanged.',
 'For a third two-port C meeting both A and B, either it contains b or it must contain a and c. These alternatives exclude each other. Hence C contains b exactly when C differs from the turned wire ac.',
 'If C also differs from A and B, a C through b must have a fourth endpoint d. It then misses ac completely. One ordinary meeting test after the turn suffices.',
 links=[('Compare the diagrams','before'),('Check the counts','count')])
 folio('closure',s,'What parity forgets','Derived here  /  labelled participants, unnamed ports',
 'Let M have one binary column per owner, with ones at its two ports. Work over binary arithmetic. Keep G = transpose(M) M and K = kernel(M).',
 law('G tells which pairs overlap oddly.\nK tells which groups of wires cancel at every port.'),
 'In the star, ab ⊕ bc ⊕ bd = abcd. In the triangle, ab ⊕ bc ⊕ ac = 0. Both have the same G. Only the triangle places the triple in K. The missing bit records a genuine closed cycle.',
 'An admitted positive turn adds the actor column to the target column. Write this as M′ = M E. Then G′ = transpose(E) G E and K′ = E K, the image of K under E. E is its own inverse. The state updates without consulting history.',
 'Consequently any sequence driven and read solely by pairwise parity treats the examples identically. A test for actual overlap can separate them. The required state depends on which probes are admitted.')
 folio('count',s,'How much state is enough?','New finite census  /  check.py  /  fixed owner names',
 'Assume two ports per owner. Permit each positive directed turn, and observe both meeting and parity on every pair. Ignore unused ports and allow a consistent renaming of ports. Repeated wire types are allowed.',
 tab('Owners|Parity|Now|Depth 1|Wiring','2|2|3|3|3','3|8|15|16|16','4|64|123|139|139'),
 'Each number counts distinguishable configurations. Now uses both tests. Depth 1 includes every allowed single turn from the same starting state, followed by both tests. This can require several trials.',
 '**Why this works for any size.** Meeting with even parity detects duplicates. Group these together first. Every pair of distinct meeting wires locates one port. Test each third wire by the preceding theorem to recover all owners at that port.',
 'Deduplicate identical owner sets of shared ports after grouping duplicates. Each wire still missing endpoints gets its own private ends. Restore the duplicates. This recovers the wiring up to renaming.')
 folio('summary',s,'The exact scope of the result','New reconstruction argument  /  finite two-port systems',
 'The pair (G,K) gives meeting from odd overlap or exact equality. Equality of two columns is equivalent to their two-index sum belonging to K. The update on page 15 therefore predicts the entire tested interface.',
 'Conversely, the reconstruction on page 16 recovers the incidence columns up to row permutation. That permutation leaves both G and K fixed. Two states are indistinguishable under the interface exactly when their G and K agree.',
 law('This characterizes the minimum distinctions. A compact storage encoding can have many forms.'),
 'If only parity is visible and governs every turn, G alone suffices. Named ports, restricted access, channel phases, delayed replies or different local state can change the result.',
 'The operation used here is the F18 turn on the target. F19 also exchanges the factor positions. It preserves a composite transformation. It never identifies two owners.')
 folio('binding','05    /    Research sessions','What wires two sessions?','Proposed software realization  /  no live connections created',
 'Suppose one expression finds a counterexample to a claim in another expression. Matching phrases or using the same model does not establish contact. Bind both to one typed boundary operation.',
 law('Port   challenge a named claim revision\nInput   a case and its premises\nReply   accepted, rejected, or unresolved\nEffect   add a challenge or record a refusal'),
 'A presents the case. B checks the target revision, domain and premises, then evaluates the claim on that case. A valid counterexample can defeat the universal claim. A mismatched revision cannot silently refute a different claim.',
 'Only the case, its allowed evidence and the reply traverse the port. Neither transcript has to cross. If a store holds the case until B arrives, the store is a mediator with state. A write followed by a later read is a causal path.',
 'This is a proposed adapter. The mathematics constrains which distinctions it must preserve. It does not automatically assign a port to a sentence.')
 folio('last','05    /    Evidence','What was checked','Obelisk  /  port-contact-29580  /  private study',
 '**Source definitions.** PortGraph, Hypergraph, SharedPorts, Forms.SharedPort and Readings.Locality in v7. F8 and F18-F22 in the ArkenOS register. The Gemini session correction and feasibility transcript turn 33 give the ownership and shared-port context.',
 '**Operational examples.** The sovereign room in house-29203 supplies the finite transfer rule. The seven-participant study supplies a separate selection example. I read these sources without replaying archived fixtures.',
 '**New verification.** Lean 4.36 checked the set identities and third-wire tests in Junction.lean. An independent Python enumeration checked 3,298 membership instances, the turn updates and counts for two through four owners. The general reconstruction is a written proof.',
 '**Scope.** No universal law selects ports for arbitrary human or LLM content. A running system must expose the attachments, an operation and its current selection mechanism. No metric or universal scheduler was assumed.',
 links=[('Try the turn','before'),('Return to contents','home')])
def render():
 global C,n,dest,links,bad,pageMeta
 n=0;dest={};links=[];bad=[];pageMeta=[];entries.clear()
 C=Canvas(file,pagesize=(W,H),pageCompression=1,invariant=1)
 C.setTitle('Obelisk | When do expressions interact?')
 C.setAuthor('Obelisk research')
 book()
 C.save()
 print(n,'pages',len(links),'links',bad[:12])
 return dest.copy()
numbering={'last':1}
numbering=render()
assert numbering==render()
print([(k,v)for k,v in dest.items() if not k.startswith('pg')])
from pypdf import PdfReader
from PIL import Image
import subprocess
pdf=PdfReader(file)
nums={p.indirect_reference.idnum:i+1 for i,p in enumerate(pdf.pages)}
actual=[(i+1,nums[ref.get_object()['/Dest'][0].idnum]) for i,p in enumerate(pdf.pages) for ref in p.get('/Annots',[])]
assert actual==[(i,dest[k])for i,k in links]
assert {b for a,b in actual}==set(range(1,n+1))
subprocess.run(['pdftoppm','-r','81','-png',file,'tmp/pdfs/p'],check=True)
for q in range(0,n,6):
 im=Image.new('RGB',(3*325,2*580),'#ccc')
 for j in range(6):
  if q+j>=n:break
  a=Image.open('tmp/pdfs/p-%02d.png'%(q+j+1));a.thumbnail((322,576));im.paste(a,(j%3*325,j//3*580))
 im.save('tmp/pdfs/view%d.png'%q)
assert not bad

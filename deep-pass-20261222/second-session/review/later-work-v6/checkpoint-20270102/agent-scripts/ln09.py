import json,sys
H='a1792604f02d6ee5423b712b854c6e63b25369c9'
R='scratch/lw/files/'+H+'/'
S='new/nonabelian-fusion'
recs=[]
def a(f,start,end,kind,claim,speaker='report of a study'):
    t=open(R+S+'/'+f,encoding='utf-8').read()
    i=t.index(start); j=t.index(end,i)+len(end)
    q=t[i:j]
    recs.append(dict(id='LN-09-%03d'%(len(recs)+1),quote=q,file='later/'+H[:10]+'/'+S+'/'+f,line=t[:i].count('\n')+1,date='not stated in the file',speaker=speaker,claim=claim,study=S,kind=kind))
    print(len(recs),f,len(q),q[:60].replace('\n',' '),'...',q[-50:].replace('\n',' '))
d='DESCENT.md'
a(d,'F1–F8 give items','one cannot lift the rule by decorating each simple with a deterministic Pauli word.','countermodel','Report: F1-F8 binary profiles cannot be assigned distinctly to the unit and tau so as to respect both branches of the Fibonacci rule, nor can any group grading; paper argument.')
a(d,'We add a finite semisimple unitary fusion category','We use no inference from entropy to occurrence.' if False else 'F12 fixes the cases, readings, targets, permitted operations and prices separately.','supplied','The fusion category, fusion space, boundary charges, F and R moves and the complex operational model are added premises; no physical device or native instruction is licensed.')
a(d,'**Theorem D (weakest condition',r'\le D_x,D_y,D_z.$$','result','Theorem D: for three effects on a finite input, one CPTP preparation of the five-dimensional vacuum sector with those charge marginals (all channels in the sector allowed) exists iff one Hermitian T meets the bounds that follow; paper proof.')
a(d,'These effects individually require','The forbidden singletons are exactly where that construction leaves the category.','countermodel','An example built from two F-related projectors passes every scalar and every pairwise test, and even an eight-label POVM, but has no global preparation in the five-slot fusion sector.')
a(d,'**Theorem E (simultaneous split','commute elementwise **between** distinct i.','result','Theorem E: a tensor splitting of finite-dimensional star algebras over a shared R, private in each central sector, exists iff the two conditions listed next hold; paper proof.')
a(d,'**Theorem F.** Fix','for every edge and charge}.$$','result','Theorem F: on a rooted outward tree in a unitary fusion category with only local fusion isometries, a required isometry can be prepared iff each edge capacity is at least the flattening rank (formula follows); paper proof.')
a(d,'Replacing transmission by measured labels destroys coherence.','or allowing only braids are different tasks.','status-or-limit','The tree capacity theorem holds for that task only; measured labels, purification choices and braid-only operations are different tasks.')
a(d,'For **all** compatible local prescriptions','at most one nontrivial private output.','result','Per classical transition, all compatible local prescriptions can be jointly realized iff the Choi rank is at most one or at most one private output is nontrivial; paper proof.')
a(d,'For Theorem D at **every feasible visibility**','Thus a fully dephased output at this same endpoint costs **six** environment dimensions.' if False else 'even at zero visibility.','result','With a single pure preparation and one discarded environment, the least environment dimension in the Theorem D example is two at every feasible visibility; paper proof.')
b='BRAIDS.md'
a(b,'Fix six identical Fibonacci','Interior leakage is allowed.','definition','Model of theorems A-C: six Fibonacci tau labels, total vacuum, two triples, finite signed braids only.')
a(b,'Kachon Ng\'s *Leakage-free','We have not independently verified its conformal-block/Hodge theory.','status-or-limit','The geometric input of Theorem A and B is an external Hexagon preprint (Ng) that the study did not verify.')
a(b,'**Theorem A.** For every B','the complete index is **6**.','result','Theorem A: in the matched three-column model every braid gives a nonzero amplitude on all five labels and complete index 6; paper argument relying on Ng.')
a(b,'**Theorem B.** For every B','modulo projective kernel.','result','Theorem B: a single matrix entry e*Bh vanishes iff the braid preserves the code iff it is local up to a whole-triple exchange; relies on Ng.')
a(b,'If p vanishes, u lies in C.','The change of bases is a mathematical separability test.' if False else '**Ng Theorem 1.1** forbids precisely that leakage-free entangler.','result','Nonvanishing of the amplitude follows because a zero would give a leakage-free entangler, which Ng Theorem 1.1 forbids.')
a(b,'A braid on nine elementary strands that splits upper pairs','No index for arbitrary such braids follows.','status-or-limit','Theorem A gives no index for arbitrary nine-strand braids that split the upper pairs (later treated by Theorem N).')
a(b,'Therefore $B_1 P B_1^*$','by ignoring the inclusion problem.','countermodel','A pair of six-strand braids with the same permutation and residue: for one the cell inclusion fails, so endpoint data do not give the inclusion.')
f='FIELDS.md'
a(f,'**Theorem M.** Put','There are exactly **72** realizable permutations.','result','Theorem M: for the ten-case bank encoded on two six-tau vacuum registers, arbitrary twelve-strand braids with exact return realize exactly 72 permutations.')
a(f,'Of the **120** native charged turns','**100** require changing the chart even before asking for braids.','result','Of 120 charged turns on the fixed table, 20 preserve it, 6 are braid-executable, 100 need a chart change.')
a(f,'The assignment of cases to fusion outcomes','There is no derivation of τ from XOR.','supplied','The case-to-outcome assignment, field addressing, fixed vacuum and exact braids are extra premises; tau is not derived from XOR (disagreement).')
a(f,'They **cannot** realize the signed word multiplication law','these ten readings are not ten anticommuting Majoranas.','supplied','Comparison signs commute and square to identity, so they cannot give the signed word law; a signed extension or oriented reference is extra.')
a(f,'With $x↦T_a','It supplies no gate permuting a fixed bank.','forced','If reads are transported together with cases all 120 turns keep every answer, but this is coordinated relabeling and supplies no gate.')
a(f,'If W realizes $D_a$ up to phase','even with arbitrary intermediate leakage.' if False else 'They span exactly the even words vanishing on 111.','result','Braid-executable comparison signs on a five-case block span only the even words vanishing on 111, giving rank six of eight overall.')
a(f,'In [Fields.obl](Fields.obl) those six rows','would resolve them' if False else 'as would an explicit field bit.','result','The six braid-generated rows distinguish nine of ten classes; only the two 111 cases collide, repaired by one extra comparison or a field bit.')
a(f,'No controlled preparation of these lines','or native supply of the common reference is claimed.','status-or-limit','No preparation, coherent gate, hardware or native supply of the common reference is claimed.')
j='RECTANGLE.md'
a(j,'**Theorem J.** Two arbitrary partitions','Retain the patterns supported by the cells with at least one active cell.','definition','Model of Theorem J: two partitions, Fibonacci cell objects, fixed output tau, all local morphisms, any braid lifts sorting whole cells, nonzero space.')
a(j,'Then **the complete index is 2','and 1 otherwise**.','result','Theorem J: at total tau the complete index is 2 iff both diagonals of some rectangle occur as entire active patterns, else 1; paper proof.')
a(j,'**Theorem K.** Even for arbitrary constituent braids','presented by a sorting braid for the same identified atoms.','result','Theorem K: the conclusion of J holds for arbitrary constituent braids if a common cell algebra actually embeds on both sides.')
a(j,'For the original $2×L$ grid with every lower cell τ, **one**','for every $L≥2$.','result','On the 2xL grid with all lower cells tau, one passive tau at global vacuum restores exact descent.')
e='FREE.md'
a(e,'Then\n$$\n\\dim R','**Whenever the cell inclusion holds, $R=N$ and $I_c=1$.**','result','Theorem I: with all total charges kept, dim of the intersection is at most that of the cell algebra, and equals it (index 1) whenever cell inclusion holds; finite Fibonacci partitions; paper proof.')
a(e,'For two or more active Fibonacci','Allowing an operation to touch the spectators changes the theorem.' if False else 'for a particular smaller family of observations is asserted.','result','Exactly two passive tau (or one object 1+tau) are needed to make the whole active algebra faithful at global vacuum; no claim for smaller observation families.')
a(e,'This is a charge support requirement','a common preparation exists.','status-or-limit','The faithfulness result concerns representation support, not state population or common preparation.')
g='PERFECT.md'
a(g,'**Theorem G.** There is a **fixed**','$$I_c=729^k.$$','result','Theorem G: one fixed unitary modular category with only the unit invertible and a 27-dimensional simple gives free-output overlap index 729^k on a path of 2k+1 cells.')
a(g,'This answers the forest question','It does not assume X tensor-generates that category.','countermodel','The forest conjecture cannot be rescued by assuming no nontrivial invertibles in the ambient category; tensor generation is not assumed.')
a(g,'**Theorem H.** Fix the path','for a self-dual simple with cubic scalar self-exchange.','result','Theorem H: among pure signed words of at most l letters the maximum index is given by the formula, for a self-dual simple with cubic scalar self-exchange.')
a(g,'The hidden operation is the same permutation','therefore does not suffice.','forced','Graph, category, strand label and permutation do not fix the overlap: the routing (which braid) must also be given.')
a(g,'The categorical trace here is an added resource convention','not a probability law derived from primitive comparison.','supplied','The categorical trace (weights) is an added convention, not a probability law derived from primitive comparison.')
r='ROUTING.md'
a(r,'**Theorem L.** In','with identity elsewhere.' if False else r'(j∈S).$$','definition','Theorem L setting: for any subset S of the k odd pairs, a product braid built from G-H.')
a(r,'The endpoints are fixed. In P coordinates','with identity elsewhere.','result','Theorem L: the common algebra is exactly the tensor product of the pair algebras in S, giving a faithful Boolean lattice on one path.')
a(r,'* If only the exponent r can be read','The precise future quotient has $2^k$ states.','result','If only the count r is readable but single toggles may follow, the same full supplementary record is needed and the future quotient has 2^k states.')
a(r,'These operations act on a controller record.','with a categorical exchange.','status-or-limit','The comparison programs act on a controller record; no Obelisk turn is identified with a categorical exchange.')
t='THICKENING.md'
a(t,'**Theorem O.** Let','pure projective monodromy on $X_n$ is faithful.','result','Theorem O: for 6 to 9 Fibonacci labels, finite subgroups of the projective deck group have nonempty contractible fixed loci, so pure projective monodromy is faithful; paper proof on Godfard and Ng inputs.')
a(t,'**Boundary of the proof.**','not a physical preparation mechanism.','status-or-limit','The proof stops at nine labels and concerns the projective representation, not physical preparation.')
n='NINE.md'
a(n,'**Theorem N (all lengths).**','Assume the represented common cell algebra N is contained in both partition algebras.','definition','Model of Theorem N: nine tau at total vacuum, three upper pairs and three singletons, arbitrary signed constituent braids, cell inclusion assumed.')
a(n,'$$\\boxed{I_c=6}.$$','There is **no** such braid giving 11.','correction','Theorem N: the complete index is 6 and 11 never occurs; this settles the 6/11 alternative left open in BRAIDS.md, RECTANGLE.md and HANDOFF.md.')
a(n,'It is a research proof, pending independent expert review.','or new operation in the native language.','status-or-limit','By its own account Theorem N is a research proof pending independent expert review.')
a(n,'The lower bound in [C](BRAIDS.md) remains true','in terms of the original nine-strand word.','status-or-limit','No bound on the induced six-point word length in the original nine-strand length comes from the geometry.')
q='REFERENCE.md'
a(q,'The relation $ττ=1+τ$ kills','by naturality with the two fusion vertices.','forced','The Fibonacci fusion rule kills every multiplicative grading and every monoidal scalar sign on simples.')
a(q,'**Stronger, no exact anticommuting pair','braids exists.**','countermodel','No exact anticommuting pair of three-tau single-qubit braids exists; paper proof.')
a(q,'A supplied signed reference may be coupled','by an external tensor product.','supplied','A signed reference can be coupled only as a supplied external factor.')
a(q,'This dictionary between a selected domain','No primitive denotes τ.','supplied','In the native replay the case domain matching the fusion support is supplied; no primitive of the language denotes tau.')
a(q,'Preparing the case chart, selecting a turn','no assigned native price here.','status-or-limit','Preparation, turn selection and physical reading carry no native price in this replay.')
s='SOURCES.md'
a(s,'Reciprocal symmetry cannot pick an unmarked participant.','are different questions.','open','Source ledger reads the original record: reciprocal symmetry cannot pick an unmarked participant; expression direction, force and physical enactment differ.')
a(s,'No inference that ports, choices or a common prepared state are forced.','are forced.','status-or-limit','The native run tests only admitted cases; ports, choices and a common prepared state are not shown forced.')
a(s,'Results A–C are paper deductions.','are paper proofs in the named models.','status-or-limit','A-F and the reference obstructions are paper proofs, not formalized.')
h='HANDOFF.md'
a(h,'These are paper proofs with independent component tests.','universal energy or speed claim.','status-or-limit','G-M are paper proofs needing a specified category and declared operations; no physical supply or probabilities from comparison alone.')
a(h,'One untouched τ at global vacuum restores','remains a separate requirement.','status-or-limit','The passive-tau repair is a representation statement; a common attainable state or history is a separate requirement.')
a(h,'For nine τ strands under actual inclusion, after aligning','Theorem A applies.','open','HANDOFF.md still lists the nine-strand five-space action as the remaining question; NINE.md in the same folder states it settled.')
a('Components.lean','theorem repairNecessary','tag 3 ≠ tag 4 := by','result','Lean statement: any tag on the five labels stable from the xy record to xz must separate labels 3 and 4; file present, not rerun.','Lean file')
a('Path.lean','theorem toggle (x y sx sy','x = y := by omega','result','Lean statement of the arithmetic behind toggle separation; file present, not rerun.','Lean file')
a('Fields.obl','read braid_only','refute covers(braid_only,field)','result','Program declares that the six braid-generated rows do not cover the field bit and expects the repaired record to cover rows r6, r7; receipt not rerun.','program file')
a('Reference.obl','refute covers(pair_xy,z)','prove compile(support,pair_xy,[turn(A),turn(B)],5)','result','Program judgments: record xy does not cover z, xy plus tag does and is closed under the two turns, and compiling xy gives 5 classes; receipt not rerun.','program file')
open('scratch/lw/cards/LN-09.evidence.jsonl','w').write(''.join(json.dumps(x,ensure_ascii=False)+'\n' for x in recs))

from pathlib import Path
exec(Path('layout.py').read_text())
file='output/pdf/Obelisk-Direction.pdf'
entries=[]
def book():
 page('','home',dark=True,title='Is direction already there?')
 tx(M,30,'OBELISK    /    .OBL',12,'Bold',lime)
 tx(M,80,'Is direction',32,'Serif',white)
 tx(M,119,'already there?',32,'Serif',white)
 fixed(M,146,L,'One pair of expressions. One shared port. One saved state. Four questions give every possible answer about who can send.',16,white,116)
 for j,(s,k) in enumerate([('One state, four answers','room'),('The exact direction test','one'),('Remove the question','many'),('What each side must retain','minimal'),('Strip back to the primitives','bare'),('What the wire fixes','wire'),('Read order from the transformation','order'),('Prove exactly three outcomes','three'),('Keep every possible continuation','future'),('Native results and sources','last')]):
  btn(M,246+j*39,L,34,s,k,4 if j in [0,4] else 5,14)
 tx(M,651,'Research proof    /    Tap a section',11,'Bold',lime)
 folio('room','01    /    The witness','One unchanged starting point','runtime.py 62-139  /  live.py  /  run.json  /  Requests.obl',
 'AB and BC are two separately continuing expressions. They meet at B. Each initially considers all sixteen Boolean functions of two bits. Six observations give these private answers.',
 tab('Key|AB|BC|Can send','00|1|free|AB','01|free|0|BC','10|1|1|either','11|0|1|neither'),
 'I tested a single transfer in each direction at each key. All eight requests began from identical saved files. The request changed. The prior expressions, trace, identities, version, wiring and rules stayed fixed.',
 law('On 00 and 01 the recipient gains an answer. On 10 both can send the same bit. On 11 either transfer would leave the recipient with no compatible case.'),
 'These are actual results of the existing share operation in a private test. Each owner remains separate. No live user session was changed.')
 folio('one','02    /    Derivation','What forces a direction?','F15-F16  /  Admission.obl  /  Probe.lean, Flow.one',
 'Fix a common binary question and a meeting where either request may be tried. Let A and B be the nonempty sets of possible answers on the two sides.',
 law('A can send to B exactly when A has a single value v and B contains v.'),
 'The sender must force its answer. Receiving restricts the other expression to cases with that answer. The restriction succeeds exactly when at least one case survives.',
 'If B also forces v, the reverse works too. If B rules v out, sending fails. The only remaining possibility is that B allows both values. Then B has no forced reply to send back.',
 warn('Therefore A alone can send exactly when A is forced and B is free. This is also exactly when A can give B a new answer.'),
 'This derives a consequence of the existing transfer rule. F16 by itself says what is forced. It supplies no instruction to transmit.')
 folio('many','02    /    Derivation','Remove the question','Probe.lean, Flow.all_keys  /  counts.json  /  NewReading.obl',
 'Let K(A) and K(B) contain the keys on which each expression forces an answer. Across all common keys, A can give B a new answer precisely on K(A) minus K(B). Reverse the names to obtain the other direction.',
 law('Exactly one direction can supply a new answer if and only if one set strictly contains the other. The larger set supplies it.'),
 'A common key with the same forced answer also admits both directions under the existing rule. For uniqueness across all accepted transfers, additionally exclude every such agreement.',
 'In the example, AB alone knows 00 and BC alone knows 01. Even after requiring a new answer, two opposite directions survive. Both are useful. Neither is selected by that requirement.',
 warn('One direction can contain many keys. Fixing the direction alone need not determine the next interaction.'))
 folio('minimal','02    /    Derivation','What must each side retain?','Flow.minimal_new  /  Flow.minimal_admission  /  calc.py',
 'Test a single outgoing transfer against every recipient and question. Merge records exactly when all those answers agree.',
 '**Can I give a new answer?** The set of keys I force suffices. It is also necessary. Try a recipient free on every key. It can learn exactly the answers I force, revealing that set.',
 '**Will my transfer be accepted?** Retain free, forced 0 or forced 1 for each question. A recipient forcing 0 accepts a 0 offer only. A recipient forcing 1 accepts a 1 offer only. Rejection by both identifies free.',
 tab('Four keys|Classes|Bits','New answer|16|4','Acceptance|81|7'),
 'These are fixed-length minima. Asking separately about forced 0 and forced 1 takes eight probes. Packing the four ternary answers into one number from 0 to 80 takes seven bits.',
 warn('This concerns the decision alone. To transmit the answer, its value must also be available.'))
 folio('bare','03    /    Foundations','What bare comparison can do','F2, F5, F8  /  D7  /  Probe.lean, Bare.transport to neither_order',
 'Use the smallest positive pair a, x. Self-comparison is silent. Comparison is reciprocal. On the ordered probes a, x, the four profiles follow.',
 tab('Expression|Answers|F5 name','a|01|is','x|10|isn’t','other(a,x)|11|both','other(a,a)|00|neither'),
 'Exchange the names everywhere. Each original comparison keeps its answer. Extending either argument with **other** preserves agreement by induction. Any **other** or **change** formula on these transported readings also agrees.',
 law('A test that picked one participant without a fixed name or place would have to reverse its answer under this exchange. Every such comparison formula keeps its answer.'),
 'A fixed reference can distinguish the two. The proof strips that reference explicitly. It says nothing against a genuinely asymmetric expression.')
 folio('wire','03    /    Foundations','One port, two readings','PortGraph.lean 38-103  /  dictionary.rs 671-679  /  Wire.obl',
 'Two different two-port agents that meet have exactly one shared port. Two common ports would give the same unordered pair. The shared port remains the same when the agents exchange places.',
 tab('First line|Second line|compose','AB|BC|AC','BC|AB|refused','CB|BA|CA','BA|CB|refused'),
 'An ordered **line** keeps its first and second ends. For **compose**, the second end of the first line must be the first end of the second. Equal outer ends would collapse the result.',
 law('For AB and BC as written, only AB followed by BC fits. No additional choice is needed to recover the fitting order.'),
 'The runtime uses the unordered owner pairs and constructs the matching lines for each requested direction. Its Junctions.obl contains both AB with BC and CB with BA. Reading a unique wire backwards requires changing the ordered lines.')
 folio('order','04    /    Factor order','Order is already readable','F8, F18-F19  /  Probe.lean, Passage.order  /  Order.obl',
 'Take any positive comparison B(a,x) = 1. Write c = a + x, where + means **other**. The **turn** by a sends z to z + B(a,z)a. In the products below, apply the right factor first.',
 tab('Product W|W(a)|W(x)|Test','T(a) T(x)|x|c|1','T(x) T(a)|c|a|0'),
 law('Test = B(W(x), a). The first product sends x to c because its own turn fixes x. Reversing the order sends x to c and then a. The test distinguishes c from a.'),
 'The named pair and the promise that W is one of these two products suffice. This test reads the order already present in W. It has no access to a later request.',
 warn('A single **braid** applied to (a,x) is specified to give (c,a). The next page asks what follows if only preservation of W is required.'))
 folio('three','04    /    Factor order','Hold the whole effect fixed','F19  /  Order.obl  /  Factors.obl  /  Passage.attained',
 'Keep the very same ordered input (a,x) and W = T(a) T(x). Ask for every pair (u,v) whose two turns give W on every probe.',
 tab('Output pair|What survives|braid calls','(a,x)|original pair|0','(c,a)|a on right|1','(x,c)|x on left|2'),
 'F19 gives (c,a). Apply it again. Because B(c,a) = 1, the turn of a by c gives a + c = x. This gives (x,c). A third application returns (a,x). All three products agree on every probe.',
 law('If the pair must change, two results remain. If a must pass to the right unchanged, only (c,a) remains. If x must pass to the left unchanged, only (x,c) remains.'),
 'One and two calls have different traces. They are never two possible results of one fixed **braid** call. The ambiguity concerns what preservation alone requires.')
 folio('proof','04    /    Factor order','Why there is no fourth pair','F4, F8, F18  /  Probe.lean, Passage.only_three',
 'Work with profiles, so equality means agreement on all probes. Consider the difference W(z) + z. Each turn adds either zero or its own profile. Any proposed factorization W = T(u) T(v) therefore puts every difference among 0, u, v and u + v.',
 law('At z = a the difference is x + a = c.\nAt z = x the difference is c + x = a.\nAdding those two differences gives x.'),
 'The four possibilities are closed under addition. They must therefore include 0, a, x and c, all distinct by F5. Hence u and v are distinct members of a, x, c. This works even in a larger space.',
 'There are six orders. The three on the previous page work. Reversing each gives the inverse product because each turn undoes itself. The inverse sends x to a, while W sends x to c. All three reversals fail.',
 warn('The result counts profiles. Many derivations can realize one profile. No claim of three possible traces follows.'))
 folio('future','05    /    Complete state','Keep every future reply','F12-F16, F20-F22  /  Probe.lean, Flow.complete and minimum',
 'Grant the entire present, including both private states, the trace, every rule and the reply to every permitted finite request sequence. Write Q(h,t) for the result after extending trace h by t.',
 law('F15 asks whether equal records always give equal targets. F16 also requires an occupied case. Here the target is the sender of a successful single transfer.'),
 'For a fixed prior state, every possible next request starts with the same Q(h,·). When two successful requests have different senders, a function of the prior would have to return two values on one argument. No further calculation on that prior repairs the collision.',
 'If the expression already includes the next call, its argument order is part of the record. A closed selection rule can also determine the call. The two branches of the test differ on that input.',
 warn('The counterexample concerns what the prior forces. It gives no instance of two results under identical full calls.'))
 folio('native','06    /    Native checks','What the algorithm found','Requests.obl  /  Local.obl  /  live.py  /  calc.py  /  counts.json',
 'The evaluator certified both the fixed-key test and its failures. **covers** fails even with the prior, key 10 and transmitted value 1. For new answers in the example, **derive** succeeds once the key is retained.',
 tab('Across all keys|Any share|New answer','Neither way|81|625','AB only|544|1,776','BC only|544|1,776','Both ways|5,392|2,384'),
 'Each of four keys can be free, forced 0 or forced 1. The evaluator generated all 81 private possibilities. I paired them in all 6,561 orders and checked the restrictions across 26,244 pair-and-key cases. These counts describe this model only.',
 'Obelisk Core and the local compiler agreed on three two-case collisions. In each, a separating binary probe suffices and a constant fails. This measures recovery cost. It never selects a winner.',
 links=[('One saved state','room'),('Provenance','last')])
 folio('last','06    /    Provenance','What was supplied','Study  /  obl-direction-29580  /  sources.tsv  /  proof.log',
 '**Author.** Elemental foundations transcript, lines 239-247, gives the query grammar and separates execution and selection. The ArkenOS register supplies F2, F5, F8 and F12-F22. One launch per expression follows your correction in this session.',
 '**Vocabulary.** Dictionary operations such as **turn**, **braid**, **force** and **covers** come from the executable. Names such as share refer to the runtime. Other mathematics, test names and explanatory English are adjacent language.',
 '**Evidence.** Lean 4.36 checked 19 new theorems and printed their axiom dependencies. Only propext, Classical.choice and Quot.sound occur. Six new programs ran twice, with 29 accepted judgments. The experiment used a fresh test room and six chosen observations.',
 '**Scope.** The proof concerns the stated algebra and transfer conditions. The actual requests were checked separately. The work assumes no universal correspondence between the runtime and the proofs.',
 links=[('Native checks','native'),('Exact proof','proof')])
def render():
 global C,n,dest,links,bad,pageMeta
 n=0;dest={};links=[];bad=[];pageMeta=[];entries.clear()
 C=Canvas(file,pagesize=(W,H),pageCompression=1,invariant=1)
 C.setTitle('Obelisk | Is direction already there?')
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

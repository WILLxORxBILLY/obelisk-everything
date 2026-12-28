from pathlib import Path
exec(Path('layout.py').read_text())
file='output/pdf/Obelisk-Force.pdf'
entries=[]
def book():
 page('','home',dark=True,title='What does the present force?')
 tx(M,30,'OBELISK    /    .OBL',12,'Bold',lime)
 tx(M,82,'What does the',31,'Serif',white)
 tx(M,121,'present force?',31,'Serif',white)
 fixed(M,148,L,'Each specified turn gives one result. For a positive comparison, either direction gives the same turned profile. Which participant changes can still alter the next comparison.',15,white,131)
 for j,(s,k) in enumerate([('The exact test and vocabulary','test'),('Proof for every query','q'),('Two directions, one profile','one'),('Two directions, two successors','path'),('The actual Force Logic results','force'),('When direction can be erased','class'),('What forces every later step?','reuse'),('The seven-participant result','cycle'),('Provenance and verification','authority')]):
  btn(M,270+j*40,L,35,s,k,4 if j in [0,3] else 5,14)
 tx(M,653,'Private research edition    /    Tap a section',11,'Bold',lime)
 s='01    /    Exact claim'
 folio('test',s,'One result requires two facts','F12, F15, F16  /  Recovery.lean 7  /  Probe.lean 191',
 '**Vocabulary.** Executable words appear in bold or in program excerpts. Record, profile, trace, state, interaction, actor, target and selection come from D4, D7 and F12-F22. Other explanatory language and mathematical notation are adjacent. Names in programs are local identifiers.',
 'Fix admissible cases X, record R and target q. Let X include every admitted continuation under test. Neither the record nor the target is required to select an action.',
 law('For each required r\n1   Some case has R = r.\n2   R(x) = R(y) implies q(x) = q(y).'),
 'These conditions are necessary and sufficient. Existence supplies a case. Preservation makes its answer independent of the case chosen. Conversely a unique answer requires a case and precludes any disagreement.',
 'F15 alone suffices on attained records. At an unattained record F16 returns infeasible. An empty collection of continuations proves no next act.')
 folio('q',s,'Every formula has one value','D7  /  ForceDictionary.lean 356-372,427-444  /  Probe.lean 111,156',
 'D7 supplies input, **other** and paid **change**. The implemented Formula also has **bit** for an explicit constant and **read** for an input. A constant can only be used where supplied.',
 law('Fix the reads actually used.\nA bit has its given value.\nA read has its supplied value.\nother gives XOR.\nchange gives AND.'),
 'Induction on the formula proves that every finite formula has exactly one value. The Lean proof allows every unused read to vary.',
 '**force** examines the cases with the specified record. Before scanning, no value has appeared. Each matching case adds its bit. A nonmatching case leaves the result unchanged. Induction proves that a bit is present in the final result exactly when a matching case supplies it.',
 'Thus the four outcomes are exhaustive and exclusive. The answer “free” is itself determined. It certifies two possible bits.')
 folio('one','02    /    The positive result','What either turn forces','F8, F18  /  Fundamental.lean 105,143  /  Probe.lean 78,86',
 'Take a symmetric comparison with B(a,x) = 1. Require one turn. Use the profile returned by that turn as the target.',
 law('turn(a,x) = x ⊕ a\nturn(x,a) = a ⊕ x'),
 'At every probe these two readings coincide, since XOR commutes. This holds for any positive pair, without choosing the actor.',
 tab('Actor|Target|Turned profile','IS|ISN’T|IS BOTH','ISN’T|IS|IS BOTH'),
 'Profiles.obl returned [1,1] for each. Now retain the two participants separately. Under a turn of x by a, probing the resulting x against the original x gives 1. Under a turn of a by x, x remains unchanged and self-comparison gives 0.',
 warn('The turned profile is forced. Assigning it to one of the participants requires a direction. This test uses the turn, without the extra position exchange of F19.'))
 folio('path','03    /    The counterexample','Both turns are active','Both.obl  /  rust/src/engine.rs 1341-1378  /  Probe.lean 97',
 'Take four ports in the implementation’s graph form of **turn**. Supply exactly three positive comparisons, AB, BC and CD. All six initial pair readings are identical in the two cases. Both cases act on BC.',
 tab('Comparison|Before|B to C|C to B','AB|1|1|1','AC|0|1|0','AD|0|0|0','BC|1|1|1','BD|0|0|1','CD|1|1|1'),
 'For B acting on C, the reading at AC becomes 0 XOR 1. For C acting on B, neither A nor C is the recipient. AC stays 0. The second turn adds BD. Neither case waits.',
 'The same comparison table occurs for the four two-port attachments 01, 12, 23, 34 under overlap parity. F18 replaces 23 by 13 in the first case and 12 by 13 in the second. This is the preceding study’s realization, checked independently.',
 links=[('Run results','force'),('Exact condition','class')])
 folio('force','03    /    The counterexample','What the algorithm returned','Direction.obl  /  path.core.out.json  /  path.local.out.json',
 'The two rows come from the actual turns in Both.obl. Row 0 uses B to C. Row 1 uses C to B. The identifier r12 is the original BC comparison. ac and bd are the new AC and BD readings.',
 law('prove force(r12,1,ac,"free")\nrefute force(r12,1,ac)\nprove force(r12,1,other(ac,bd),1)\nprove force(r12,1,change(ac,bd),0)'),
 'All four judgments passed. AC has a false witness at 1 and a true witness at 0. Exactly one of AC and BD becomes positive.',
 'Retaining every initial pair still gives a **covers** collision at cases 0 and 1. With direction added, **covers** and **derive** succeed. The proposed direction is simply the order of the two arguments, encoded 0 or 1.',
 'Obelisk Core and the local compiler each found a minimum of one additional bit for the complete next graph here. A fixed direction in the program needs no additional input.')
 folio('class','04    /    General result','When order can be erased','Reconstruction.lean 1-26  /  Probe.lean 10-75  /  verify.log',
 'Take a symmetric comparison graph with silent diagonal. Use the graph turn on a positive contact i,j. For each third k, the turn i to j changes the jk reading by XOR with ik. The reverse turn leaves jk alone.',
 law('The two successor graphs agree exactly when neither endpoint has any other positive contact.'),
 'Necessity follows by comparing jk in the two results, then ik. Both old readings must be zero for every third k. Conversely all the terms that could change a reading then vanish.',
 'If every positive ordered contact is allowed, the graph alone determines the next graph exactly when each port has at most one neighbor. At least one positive contact is needed for an actual turn. Every such graph stays unchanged under these turns.',
 'On four ports the evaluator checked all 192 positive unordered contacts across the 63 nonempty graphs, in both directions. Twelve pairs of results agreed. The other 180 differed.')
 folio('reuse','05    /    Trace and state','All finite continuations','D4  /  F20-F22  /  Fundamental.lean 230-252  /  Probe.lean 120',
 'Take the supplied action and record from **reuse**. Equal records and equal action labels must give equal permissions and equal next records. Keep any required reply in the target too.',
 law('The empty trace preserves equality.\nOne extension preserves it by reuse.\nInduction gives equality at every finite length.'),
 'The proof also allows two different action lists whose labels agree throughout. It applies to the observation promised by the record. A deterministic next record need not identify the entire action trace.',
 'For autonomous continuation, either the present record determines the action label, or all the admitted alternatives must agree on the target. Existence must also hold wherever continuation is claimed.',
 'If two continuations disagree on a required reading, they cannot be identified under F21. This gives a test of the proposed state. It does not grant a first act or a next act.')
 folio('cycle','05    /    Trace and state','A forced next interaction','participation-trace/selector/Probe.lean 154-244  /  Seven.obl',
 'The earlier seven-participant construction supplies a specific selection rule. Require a positive comparison, a neighbor of the recipient with exactly one contact, and exactly one common neighbor with fewer contacts than the actor.',
 tab('Graph|Only match|Next graph','0|6 to 3|1','1|4 to 3|2','2|5 to 3|0'),
 'Seven.obl checks all 147 ordered cases on these three graphs. The Lean proof verifies the unique match and the next graph for every finite step. Starting from any of these graphs, executing that rule requires no additional direction bit.',
 'The archived reverse rule uses the very same three graphs. On graph 0 it selects 5 to 3 and reaches graph 2. These are different supplied rules. They do not give two answers under one fixed rule.',
 warn('The reverse example tests omission of the rule. One bit distinguishes these two entire continuations. This construction does not establish that either rule is inevitable.'))
 folio('authority','06    /    Provenance','What was actually supplied','Elemental foundations transcript 239-272  /  D7 27-40  /  F20-F22',
 '**Your statement in ArkenOS, line 239**',
 law('“Execution still requires an actual law specifying what can happen. Autonomous execution additionally requires a selection mechanism. Neither has earned the status of a consequence of static comparison alone.”'),
 'The following turn by Optimus gives the labels A1 and A2. D7 records proposed requirements on the execution and selection rules. A fixed rule for equal alternatives and a recorded seed are proposals there. Neither is used to force a direction in this proof.',
 'F20 supplies an ordered trace. F22 gives the update after an action by appending that action. The question of whether a generated comparison necessarily enacts itself is explicitly open in F22.',
 'The counterexample grants one positive turn. It needs no extra waiting case, scheduler, random choice or third authority. It tests exactly what the two permitted orders force together.',
 links=[('Verification','last'),('Exact test','test')])
 folio('last','06    /    Evidence','What was verified','Private study  /  obl-forced-29580  /  checked inputs in sources.tsv',
 '**Language.** ArkenOS spec D4, D7, F8, F12 and F15-F22. The 32 executable tokens are from the evaluator’s dict output. The three-argument graph turn is implemented in engine.rs. The dictionary’s profile signature has two arguments.',
 '**Native checks.** Four principal .obl programs, 23 accepted judgments. Repeated runs matched. The graph census uses 63 further models. Obelisk Core and the local compiler checked the two repairs. All 19 selector controls matched in parsed results and receipts.',
 '**Proofs.** Lean 4.36 checked 15 new results, the original dictionary sources and the earlier selector proof. The axiom reports use only propext, Classical.choice and Quot.sound. The original checks and the new calculations are distinct.',
 '**Scope.** The case generator and the connection to the Rust executable were checked on examples. No universal verification of the parser, runtime, external observations or automatic selection is claimed.',
 links=[('The exact test','test'),('See the two cases','path')])
def render():
 global C,n,dest,links,bad,pageMeta
 n=0;dest={};links=[];bad=[];pageMeta=[];entries.clear()
 C=Canvas(file,pagesize=(W,H),pageCompression=1,invariant=1)
 C.setTitle('Obelisk | What does the present force?')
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

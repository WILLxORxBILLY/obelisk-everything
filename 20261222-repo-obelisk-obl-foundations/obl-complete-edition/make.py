from pathlib import Path as P
import re,hashlib,json,itertools,os
base=P('../obl-implementation-edition')
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
for s in (base/'SHA256SUMS').read_text().splitlines():
 h,f=s.split(maxsplit=1);assert sha(base/f)==h
src=next((P.home()/'.codex/sessions/2026/12/20').glob('*01a29580-eb43-7032-baef-a5c4079e66b5.jsonl'))
m=json.loads(next(itertools.islice(src.open(),962,None)))['payload']
assert m['role']=='assistant' and m['phase']=='final_answer'
prior=m['content'][0]['text'].split('<oai-mem')[0].strip()
assert len(re.findall(r'(?m)^## \d+\. ',prior))==29
terms=P('notes.txt').read_text().splitlines();assert len(terms)==29
root=P('../fundamental-9d56c052')
tokens=re.findall(r'"([a-z_]+)" => Self::', (root/'rust/src/ast.rs').read_text())[:32]
def relocated(s):
 def link(m):
  name=m[1]
  if name.startswith(('../','http','#','/','codex:','<')):return m[0]
  return ']('+str(base/name)+')'
 return re.sub(r'\]\(([^)\n]+)\)',link,s)
def render_math(s):
 for a,b in [(r'\qquad','   '),(r'\exists','∃ '),(r'\varnothing','∅'),(r'\rightarrow',' → '),(r'\longmapsto',' ↦ '),(r'\times',' × '),(r'\oplus',' ⊕ '),(r'\implies',' ⇒ '),(r'\vdash',' ⊢ '),(r'\iff',' ⇔ '),(r'\ldots','…'),(r'\forall','∀ '),(r'\sim',' ~ '),(r'\!',''),(r'\ ',' '),(r'\mathcal ',''),(r'\{','{'),(r'\}','}'),('T_{T_a(x)}','T[turn(a,x)]'),("Q_{h'}","Q[h′]"),('Q_{ha}','Q[ha]'),('Q_h','Q[h]'),('T_a','T[a]'),('T_x','T[x]'),('F_r','F[r]'),('q_a','q[a]'),('^2','²'),('_1','₁'),('_2','₂'),('_3','₃'),('_n','ₙ')]:s=s.replace(a,b)
 s=re.sub(r'\\(?:operatorname|text|mathrm)\{([^{}]+)\}',r'\1',s)
 if s.strip().startswith(r'\boxed{'):s=s.strip()[7:-1]
 return ' '.join(s.split()).replace('q[a]', 'qₐ').replace('T[a]', 'Tₐ').replace('Q[h]', 'Qₕ').replace('[p,q](x)','other(p,q)(x)').replace('F[r]', 'Fᵣ').replace('Q[h′](t)','Qₕ′(t)').replace('Q[ha](t)','Qₕₐ(t)')
def clean(s):
 s=s.replace('The appropriate general rule is:', 'The proposed rule works backward from the obligation.').replace('Take four slots with only 1–2 positive.', 'Take four slots with only 1–2 positive.').replace('My current disposition is:', 'Each row names a different kind of commitment.').replace('The latest synthesis led to a particularly important correction here.','').replace('In '+chr(96)+'.obl'+chr(96)+':','Use this expression in '+chr(96)+'.obl'+chr(96)+'.').replace('The fixed participant is the','The fixed participant is the')

 s=re.sub(r'\\\[(.*?)\\\]',lambda m:'**'+render_math(m[1])+'**',s,flags=re.S)
 s=re.sub(r'\\\((.*?)\\\)',lambda m:render_math(m[1]),s,flags=re.S)
 s=s.replace('**Plain English:**','**In plain English**  \n').replace('**Plain English:**','').replace('your original language','the founder’s words')
 s=s.replace('### ','#### ').replace('## ','### ').replace('##### ','#### ')
 s=s.replace('./obl-implementation-edition/','../obl-implementation-edition/')
 s=s.replace('---\n\n### ','### ').replace('\n---\n','\n')
 s=s.replace('There they are.','').replace('This is where the subsequent work on A1, A2 and F22 becomes crucial.','A rule for comparing two things leaves three questions open. How can they change? Which available interaction should be chosen? What makes it happen?')
 s=s.replace('I consider this the single most important equation in Obelisk.','The same test governs compression, inference and the preservation of a future capability.').replace('One kind of computational expression. A query.','The core has one kind of computational expression, a query.')
 s=s.replace('This is arguably one of the most beautiful reductions in the architecture.','').replace("That's the core.",'').replace('There is also a beautiful geometric realization.','There is a geometric realization under a control assumption.')
 s=s.replace('That is where I would ground the entire Obelisk architecture.','').replace('If I were to compress the entire theoretical architecture onto one page, I would write it this way.','Read the following as a construction with explicit extra premises at each change of capability. The product, the authority to act and the demand to progress have different origins.')
 s=s.replace('**The deepest unification, in my view, is that','**The common idea is that').replace('Where:\n','The symbols have the following meanings.\n').replace('A1 answers:\n','A1 asks a mechanical question.\n').replace('A2 answers:\n','A2 asks a question about choice.\n')
 s=s.replace('## The architecture of an actual formulation','## The architecture of an actual formulation')
 s=s.replace('The neutral element emerges through self-comparison.','The zero profile follows by taking the disagreement of a query with itself.').replace('The underlying mathematics supplies their meanings.','Meaning is supplied by the typed relations, their mathematical interpretation and the recorded evidence.')
 return s.strip().replace('The founding intuition, in the founder’s words, is','Two phrases record the original intuition,').replace('One particular executable interaction profile uses the guarded crossing.', 'One executable interaction profile uses a guarded crossing. The following is pseudocode.').replace('The turn has powerful invariant properties.', 'Two identities explain why the turn matters.').replace('The last qualification matters enormously.', 'There is an important limit on that claim.').replace('The same object fills two positions.', 'The same object fills two positions.')
names=['Where the assumptions begin','How the four distinctions arise','The minimal language and its limits','What information must survive','How a calculation becomes an action','Time, state, memory and identity','What exactly are we asking?','The ontology of research','The software that realizes it','The 18 invariants','A working handoff','What is irreducible?']
roots=[]
for n,block in enumerate(prior.split('\n# ')[1:],1):
 s=clean(block.split('\n',1)[1])
 bits=re.split(r'(?m)(?=^### \d+\. )',s)
 for j in range(1,len(bits)):
  k=int(re.match(r'### (\d+)',bits[j])[1]);tag,detail=terms[k-1].split('|')
  bits[j]=bits[j].strip()+'\n\n> **'+tag+'**  \n> '+detail+'\n\n'
 s=''.join(bits).strip()
 roots.append('## '+names[n-1]+'\n\n'+s)
assert len(roots)==12
roots[0]=roots[0].replace('Two phrases record the original intuition,','''**Begin with a question.** If I keep only the answer I just obtained, what could I still answer tomorrow? That is the link between a bit, a proof, a memory, and a continuing expression.

Choose a pair a and b. A comparison tells us whether they register a difference. Holding one of them fixed gives a question. Asking whether two answers differ gives another question. From there we can build programs, prove what information they require, and ask what part of their history a successor must keep.

### Four kinds of statement

* **Supplied.** A premise, an actual reading or an available operation. Identify where it came from.
* **Derived.** A conclusion follows under named premises. Ask what would fail if one premise were removed.
* **Chosen.** An execution rule, cost, interpretation or commitment that the equations alone leave open.
* **Demonstrated.** A particular construction has been run or checked within a recorded scope. Check whether that scope includes the intended use.

Two phrases record the original intuition,''')
roots[1]+='''

### What is being identified?

Take linear combinations of the original rows. Two different recipes may agree on every available probe. Their difference is then invisible to all those probes. The collection of such invisible differences is called the radical. Identifying recipes that differ only by a member of the radical gives the separated comparison space.

This explains the word *nondegenerate*. Every nonzero class now has some probe that detects it. It also explains *alternating*. Each vector has zero pairing with itself. This step depends on how comparison is extended and on which probes are admitted. It does not equip the space with a distance, a preferred direction of time or an automatic rule for motion.'''
roots[2]=roots[2].replace('All zero-preserving Boolean functions of those observations, with the exact qualification concerning attained zero','Every function of the observations that is zero at the all-zero reading if that reading occurs')
roots[3]+='''

### Distinguish inability from expense

If the same retained value needs two different answers, access is insufficient. If every retained value has a unique answer but no zero-cost term realizes it, the problem is the budget. If both answers and costs work but release reveals too much, the problem is the audience. These are three different diagnoses. The same example below exhibits all three.'''
roots[4]+='''

### The choice test in plain English

Label the situations in which we can already answer and still keep every promise with rank zero. Label a situation rank one when a single lawful request can put **every** possible reply at rank zero. Continue outward. A successful policy moves toward smaller ranks. Searching only three steps cannot rule out a four-step plan. A cost limit, grant or disclosure deadline must travel with the situation. An environment that never services the request breaks the premise of the guarantee.'''
roots[6]+='''

### Four questions to ask before replacing an expression

Does the replacement compute the same values? Can the observer tell how those values were produced? Can the next participant still do everything promised? Did the owner consent to paying the changed cost? A valid answer to the first question leaves the other three open.'''
roots[7]+='''

### From a conversation to a durable claim

Keep the exact source occurrence where permitted, with speaker, version, branch and span. Attach each interpretation separately. Attach a formulation to that reading, then make the program, its proof request, the resulting proposition, and the checker verdict addressable. Connect the final decision to the authority and scope that made it. If somebody retracts an interpretation, follow the reverse dependency links and mark affected assertions for review. The old proof continues to describe the old question.

Similarity helps locate possible connections. A mathematical dependency must state what one claim uses from the other. A transfer to a new domain must say how the cases, outputs and assumptions correspond. A new observation may split a previously adequate class. Historical parentage always points backward, even when the mechanism being studied contains a feedback loop.'''
roots[8]+='''

### What determinism buys

Fix the edition, inputs, permitted operations, order where relevant, grant snapshot, budget, selector and replies from outside the evaluator. A conforming finite evaluator must produce the same result or typed failure, witness, visible trace and successor under the declared equality. A second call to a person, model or instrument is a new observation. Recording an answer makes replay possible. It does not make the source predictable.

### The current boundary

The Rust reader, checked finite corpus, graph database and concrete successor are inspectable artifacts. A general proof that all accepted source is translated correctly, secure migration between independent owners, and a production service that enforces all permissions remain engineering work. A mathematical expression can be nested in a term. A live expression has its own continuing private context. File syntax cannot turn one into the other.'''
roots[10]+='''

### Read a single row

For initial table 726, request 2 then 1. The public replies are 11 and the answer is one. In the raw-reply edition the private schedule 3233210 produces 0111111. Retain replies five and seven, both one. The three stored bits are 111. In the correct edition they decode to checkpoint 404. A fresh request 1 now returns one and leaves table 116. The physical device after diagnostics was at 423. A successor promised the earlier checkpoint must restore 404.

The same bits 111 in the other order-21 decoder restore 412. Reading the wrong edition silently changes the future. A compatibility test must bind the decoder and record together. This is why three data bits and a complete, trustworthy handoff have different costs.'''
roots[11]+='''

### What the diagram leaves implicit

Comparison, recursion and recovery can be studied before anyone acts. The nonlinear resource is required for a wider class of functions. Order and an execution law enter when an interaction actually happens. A duty and authority enter when a participant must choose. The ledger records how such a choice acquired its standing. These dependencies prevent a picture of the system from quietly asserting that all of it follows from existence alone.'''


# A full dictionary with examples and plain-language explanations.
units=re.split(r'(?m)^## \d+ ',P('../substrate-29078/Words.md').read_text())[1:]
fields=[a.split('|')for a in P('lexicon.txt').read_text().splitlines()]
assert [a[0]for a in fields]==tokens and len(units)==32
family={1:'Declare a world',6:'Read and construct',12:'Transform and compose',19:'Ask what survives',27:'Test cost and computation',31:'State what should hold'}
guide=['''## All 32 words in working order

The small grammar describes what queries mean. The compatibility dictionary gives people a larger vocabulary to declare a model, write a calculation, ask a question, search for a construction and check a claim. The dictionary itself is versioned. Some words have several forms.

**How to read an entry.** The first sentence says why you would use the word. Each excerpt comes from an actual example in the historical reader. It needs its surrounding declarations. The implementation annotation counts intrinsic change cost in that dictionary. Zero in this field leaves the host work, memory, measurements and search costs untouched. Chapter 5 lists the full surface grammar. The implementation audit records differences between the backends.

**Two names to translate.** In the theory, `input` denotes a supplied leaf, which a file can bind with `read` or express through an anchor. The judgment `recover(R,q)` is tested on finite tables with `covers(R,q)`. Neither `input` nor `recover` is an extra reserved word in this reader.
''']
for i,((token,question,explanation),body) in enumerate(zip(fields,units),1):
 assert body.split()[0]==token
 ex=body.strip().splitlines()[-1].strip();line=re.search(r'Executed syntax\]\((.*?)\)',body)[1]
 cost=re.search(r'Intrinsic change cost (\d+)',body)[1]
 
 p,num=line.split('#L');origin=P('../substrate-29078')/p
 assert origin.exists()
 actual=origin.read_text().splitlines()[int(num)-1].strip()
 if ex!=actual:print('source anchor difference',token,actual[:80]);ex=actual
 if i in family:guide.append('### '+family[i])
 guide.append(f'''#### {i:02} · `{token}`

**{question}** {explanation}

~~~obl
{ex}
~~~

[Example line {num}]({os.path.normpath(str(origin))}#L{num}) · Intrinsic change cost {cost}''')
lex='\n\n'.join(guide)
worked=P('Worked.md').read_text().replace('{{SOURCE}}','~~~obl\n'+P('Adder.obl').read_text()+'~~~')
rootmap='''## Principles translated into tests

Every invariant in the preceding list needs a failure case. Here is what to try when deciding whether the implementation earns the claim. The list mixes mathematical implications and engineering obligations. A failed operational test cannot reverse a theorem whose premises held.

| Invariant | Test that could fail |
|---|---|
| 01 · Domain | Change one admissible case. Reusing the previous result without rechecking its scope must fail. |
| 02 · Grounding | Supply a computed column as if it were measured. Demand its derivation or mark it as an external input. |
| 03 · Availability | Ask for two readings available only on incompatible preparations. Require a lawful joint acquisition or reject the calculation. |
| 04 · Closure | Feed a constructed pure query into another query. Reject a proof verdict masquerading as a bit. |
| 05 · Preservation | Retain only the sum bit in the adder. Return the separating inputs 000 and 011 for carry. |
| 06 · Equality | Accept the cheaper adder for output equality. Refuse to certify the original operation trace as unchanged. |
| 07 · Cost | Share one product across two outputs, then commission it twice. Apply the declared sharing rule and keep both source occurrences. |
| 08 · Determinacy | Construct two distinct collisions. Require every conforming evaluator to report the same canonical pair. |
| 09 · Witness | Remove the decoder or collision. Mark the receipt incomplete even if the displayed answer is unchanged. |
| 10 · Admission | Revoke the right to observe a bit. The stored mathematical possibility cannot renew that right. |
| 11 · Viability | In task 85 cap private requests at seven and require the left checkpoint. A two-request public service must decline. |
| 12 · Causality | Exchange the order of two events that spend the same grant. Do not approve a commutation proof using results alone. |
| 13 · Identity | Give two owners the same source and outputs. Revoke one grant and keep the other owner separate. |
| 14 · History | Withdraw an interpretation after a proof. Preserve the earlier event and review affected uses. |
| 15 · Disclosure | Give a parity-only reader the carry as well. The pair 000 and 011 exposes the extra distinction. |
| 16 · Continuation | Resume the three-bit code under the wrong decoder. Require an edition mismatch before any use. |
| 17 · Proof fidelity | Change a negative claim into a positive claim, or alter one parameter. The earlier theorem cannot clear the new request. |
| 18 · Uncertainty | Separate impossible input, undetermined answer, missing permission, budget exhaustion and actual refutation. |
'''
front=roots[:3]+[lex,worked]+roots[3:10]+[rootmap]+roots[10:]
assert len(front)==15
P('Foundations.md').write_text('# Obelisk · From a distinction to a continuing expression\n\n'+'\n\n'.join(front)+'\n')
P('guide.json').write_text(json.dumps(front,ensure_ascii=False))
for n in ['Blueprint','Decisions','Implementation','Coverage']:
 s=relocated((base/(n+'.md')).read_text())
 for k in ['Blueprint.md','Decisions.md','Implementation.md','Coverage.md','index.html']:s=s.replace('](../obl-implementation-edition/'+k+')',']('+k+')')
 if n=='Coverage':s=s.replace('## Main thread and cutoff','''## Scope of the complete edition

The opening guide integrates all twelve parts of the subsequent foundational explanation, including the 29 numbered concepts and 18 invariants. It adds a source example for each of the 32 compatibility words and a new adder calculation. The historical reader, database and 50-file manifest remain intact in the sibling implementation edition. Its previous search cutoff and verification scope are preserved below. The companion adder graph records new evidence separately. The search history is unchanged.

The 32 token spellings were compared to the Rust parser and the snippets to their saved example lines. The adder is the only new native program run for this edition. The [Lean log](lean.log) covers the two statements about arithmetic and the XOR lower bound. The graph and test script record the other checks. No production deployment or authority change occurred.

## Main thread and cutoff''')
 if n=='Coverage':s=s.replace('## Reproducibility and privacy','## Reproducibility of the earlier implementation edition\n\nThe following commands and file names describe the sibling implementation edition. See the complete edition README for this guide, the new adder and the revised PDF.').replace('## Main thread and cutoff','## Main thread and cutoff in the earlier edition')
 P(n+'.md').write_text(s)
P('Complete.md').write_text(P('Foundations.md').read_text()+'\n\n'+('\n\n'.join(P(n+'.md').read_text() for n in ['Blueprint','Decisions','Implementation','Coverage'])))
print('fundamental words',len(P('Foundations.md').read_text().split()),'all words',len(P('Complete.md').read_text().split()))


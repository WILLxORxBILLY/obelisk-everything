import re
S='/tmp/claude-0/s/717049487620/scratchpad/audit14/src/'; R='/home/user/obelisk-everything/'; P=R+'1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/'
Q=[(P+'F2/text.md',"These are the assumptions of the comparison model; anything below must account for further assumptions."),
(P+'F13/text.md',"In the pure fragment no observable distinguishes `a` from `[[a,b],b]` except cost and trace. The distinction becomes operational only once 𝒜 includes interactions that consume, disclose or alter permissions (A1)."),
(P+'F21/text.md','"∀t" ranges over *admitted* continuations. Until A1 states which interactions are admitted, `~` is defined relative to the free monoid of F20.'),
(P+'D7/text.md',"it judges programs and is not itself a query, so it cannot appear inside `q`"),
(P+'D7/text.md',"what interactions can happen"),(P+'D7/text.md',"which permitted interaction is enacted"),
(P+'D7/text.md',"The law must be a function of (record/trace, interaction) with no unspecified choice."),
(P+'D7/text.md',"Selection must be a total function of the agent's record with a fixed, specified tie-break."),
(P+'F1/text.md',"`U` is the collection of available items."),
(S+'WHY-A-STEP.md',"It gives at least one step, and with symmetry every positive comparison, as a set. It says nothing about order, repetition, or a next step after now. Continuation stays open."),
(S+'WHY-A-STEP.md',"at least one comparison with outcome 1 was actually performed"),
(S+'WHY-A-STEP.md',"Read as performed (some comparison with outcome 1 was actually carried out), it fails in the frozen world and only there, and one performed comparison is enough. Checked, N = 4 and 16."),
(S+'WHY-A-STEP.md',"In a fixed finite space this forces a finite set of performances, and then nothing more."),
(S+'CHAIN.md',"With decision 1, any rule on the four counts that fires at the start (0, 1, 1, 0) is allowed."),
(S+'CHAIN.md',"P2, or decision 1 read for every pair and not only at the start"),
(S+'CHAIN.md',"But it looks at a third item, so it breaks P2."),
(S+'CHAIN.md',"it reads the pair's own derivations and no third item, so P2's words (\"no anchor beyond the pair\") do not exclude it"),
(S+'CHAIN.md',"a pair acts only if neither item holds a firing"),
(S+'CHAIN.md',"the two arguments must not be mixed in one, since their premises on what the law sees are opposite"),
(S+'CHAIN.md',"That is a look beyond comparison, and under it the four counts above are readable."),
(S+'CHAIN.md',"A query yields one bit and copies answer every query alike (D1, D7; `Copies.lean`), so a count is something a formulation adds"),
(S+'BEAL-NEW-RESULTS.md',"The law decides each pair from that pair alone. A law that looks at the whole state would need a binder, which D3 excludes."),
(S+'BEAL-NEW-RESULTS.md',"the law uses no anchor beyond the pair it decides. In `PairLaw.lean` this is the type `Law` with its four leaves."),
(S+'BEAL-NEW-RESULTS.md',"the law of what is performed reads the meanings (profiles) of the present state, not derivations"),
(S+'BEAL-NEW-RESULTS.md',"dropping either one allows a stop that still meets F2 read as witnessed"),
(S+'BEAL-NEW-RESULTS.md',"Asked whether selection reads only the present state or may also read history"),
(S+'SYMMETRY-PREMISE.md',"we read that as P1 (meanings, with multiplicities, not derivations)"),
(S+'SYMMETRY-PREMISE.md',"The only state available to a policy is the current graph."),
(S+'PREMISE-LEDGER.md',"Symmetries act on meanings with multiplicities (a reading of decision 4)"),
(S+'FORMULATIONS.md',"decision 4 also allows laws that read item counts, and those are outside this theorem"),
(S+'SEQUENTIAL-TRACES.md',"nothing in the bare frame makes it move"),
(S+'CHAIN.md',"F2 is \"the assumptions of the comparison model\", not a fact about one start"),
(S+'OBL-TIEBREAK.md',"some are left in 1,052 of the 1,094 starts (80 steps)"),
(R+'3-studies/otherness/Otherness-Actuality/Multiplicity/README.md',"Without a reason to exclude projection onto represented charges, the algebra admits a repetition-insensitive model."),
(R+'3-studies/otherness/earlier/Obeliskal-Theory/notes/steering.md',"SO HOW DO WE DERIVE THE MINIMUM SUFFICIENT MARKOV STATE FOR OBELISK FROM THE PERMITTED FUTURE INTERACTIONS"),
]
import subprocess
ex={'OOI':('origin/claude/modest-ramanujan-xt1cwm:deep-pass-20261222/open-questions/OBELISK-ON-ITSELF.md',"A priority can admit nothing from some starts (a basis start with the priority \"both other to w\"). This is how a formulation can break decision 1."),
'AUD':('origin/claude/obelisk-framework-walkthrough:framework-20261223/checks/pending/AUDIT.md',"Writing the law as w(i,j) already assumes that it does not read what else is present."),
'LIF':('origin/claude/obelisk-framework-walkthrough:framework-20261223/checks/LookIsFire.lean',"compare a pair, unless it has been read that the two are other and that a third item is other to both"),
'LIF2':('origin/claude/obelisk-framework-walkthrough:framework-20261223/checks/LookIsFire.lean',"One positive comparison performed in one world (decision 1) forces every positive comparison to be performed in every world."),
'LR':('origin/claude/obelisk-framework-walkthrough:framework-20261223/checks/LawReads.lean',"If the law ever performs anything, anywhere, it performs exactly the positive comparisons, in every company of every size."),
'B81':('origin/claude/obelisk-framework-walkthrough:framework-20261223/checks/Break81.lean',"an added item never stops a pair from firing"),
'L141':('origin/claude/modest-ramanujan-xt1cwm:deep-pass-20261222/audit-20261226/L1.jsonl',"Equating the two is the session's relabel. The present state under reading I holds items with multiplicities"),
'AUD2':('origin/claude/obelisk-framework-walkthrough:framework-20261223/checks/pending/AUDIT.md',"P2 is not covered as the project defines it."),
'K':('origin/claude/modest-ramanujan-xt1cwm:deep-pass-20261222/audit-20261226/README.md',"Decision 4 concerns selection.")}
n=lambda s:re.sub(r'\s+',' ',s.replace('> ',''))
def loc(t,q):
    # line number of first words
    L=t.split('\n'); 
    for k in range(len(L)):
        if n(q)[:200] in n(' '.join(L[k:k+4])) and n(q)[:25] in n(' '.join(L[k:k+2])) and not (n(q)[:200] in n(' '.join(L[k+1:k+5]))): return k+1
for f,q in Q:
    t=open(f).read(); print('OK ' if n(q) in n(t) else 'NO ', f.split('/')[-2]+'/'+f.split('/')[-1],loc(t,q),q[:70])
for k,(f,q) in ex.items():
    t=subprocess.run(['git','-C',R,'show',f],capture_output=True,text=True).stdout; print('OK ' if n(q) in n(t) else 'NO ', f.split('/')[-1],loc(t,q),q[:70])
for f in ('start/START.md','own/OWN.md'):
    t=open('/tmp/claude-0/s/717049487620/scratchpad/'+f).read().split('\n')
    for i,l in enumerate(t,1): 
        if len(l)>2: print(f,i,l[:90])

from pathlib import Path
import csv,re
def edit(name,*changes):
 p=Path(name);s=p.read_text()
 for a,b in changes:
  if a in s:s=s.replace(a,b)
 p.write_text(s)
edit('Evidence.md',('The reader contains **4,922 document and review entries plus 4,024 session excerpts**.', 'The reader now contains **10,225 records**. The first two passes contributed 4,922 document and review records and 4,024 session excerpts. The [historical recovery](Heritage.md) added 1,279, including [the original conjecture statements](Origins.md), [the v3 index](Third.md) and [priority comparisons](Priority.md). See [Acquisition](Acquisition.md) for the later certificate check.'),('639 distinct current source and companion files across the 8,946 entries, with 530 file hashes','1,119 distinct source and companion paths across the 10,225 entries, with 1,010 file hashes'))
edit('Coverage.md',('There are **2,268 additional records**, bringing the [combined CSV](register.csv) to 8,946 entries','The second pass added **2,268 records**, bringing the subtotal to 8,946 entries'),('partition those records.', 'partition that subtotal. The [historical recovery](Heritage.md) brings the [combined CSV](register.csv) to **10,225**. The [fourth table](heritage.csv) contains 1,279 earlier entries and review records. Its extraction requires the mounted Mini-Dump backup and the retained studies index. The merged reader only requires the retained CSVs.'),('covers 639 existing cited paths. It records 530 file hashes','covers 1,119 existing cited paths. It records 1,010 file hashes'),('only where explicitly discussed in [Evidence](Evidence.md)','where explicitly discussed in [Evidence](Evidence.md) and the [priority comparison](Priority.md)'))
edit('reader.py',("s[1]+=' · [The 28-parent argument]", "s[1]+=' · [Publication guide](Guide.md) · [The 28-parent argument]"))
edit('template.html',('<a href="Results.md">Reading edition</a>', '<a href="Guide.md">Publication guide</a><a href="Results.md">Reading edition</a>'),('Search 10,225 records for original statements','Search 10,225 records for original statements'),('Early work & audits\'];',"Early work & audits','Review shortlist'];"),("i>=8946][mode]","i>=8946,shortlist.has(i)][mode]"))
r=list(csv.reader(open('register.csv',encoding='utf-8-sig')))[1:]
top={x[1]:i for i,x in enumerate(r[:151])}
top.update({x[1]:i for i,x in enumerate(r) if i>=8946})
rows=[
('Noisy parity','M08 RX33 RX34','The common information of n signs has an interior transition for n ≥ 3. For a separate transitive finite support the largest contained product box fixes the common cost.','Keep the noisy distribution and the exact-support formula separate. Explain why full joint resolution can coexist with different resource costs.'),
('Pauli realization','M01 D35 D36','A family requires dimensions 64ᵏ versus 128ᵏ in the two realization classes. Explicit small systems isolate the cost of an extra product.','State precisely which commutators are central and which products are enforced.'),
('Six quadratic readings','D18','The six readings determine four real contrasts up to global sign. The sharp squared-distance constants are 3 and 6.','Both quartic identities and equality examples were independently checked. Preserve the score weights.'),
('Acquisition at the transition','V3-091 V3-082 V3-060 V3-059 V3-066 V3-081','The two Fisher overheads split above 2√2. Their first excess coefficients are 1/384 and 1/784. At diameter 3 the full-pair three- and four-mode maxima agree.','The first two statements concern arbitrary finite dimension. The equality at diameter 3 compares two dimensions.'),
('Recovering missing operators','RX14 RX15 RX17 RX19 RX20','Seven sign readings determine a coherent calibration. Nine parents are necessary for reusable exact production. Eleven factors suffice and are necessary for a fixed word with the rule hidden.','Distinct tasks. State the information available in each. See the independent finite checks in Return.'),
('Cost of delay','D50 D51 D52','The first anticommuting translate after n−1 commuting lags forces a unital matrix algebra of size 2ⁿ.','Use a shared system and a single reversible translation. The noisy and odd-period versions have extra hypotheses.'),
('Adaptive noisy diagnosis','D63 D64','A redundant XOR question gives no whole-state advantage through five reads in the three-bit model. At six the exact minimax gain is p(1−2p)(1−p)⁴.','Specify symmetric independent flips, the query policy and whole-state loss.'),
('Classical state cost','D39 D56','The sharp six-state threshold in five dimensions is 3−4√3/3. At full contrast the n+1 case is equivalent to a Hadamard matrix of that order. Nine dualities need eleven states.','Separate the finite converse from the formal construction. Preserve exceptions and unresolved general thresholds.'),
('Parity switching','D01 D02 D03','For a large label-disagreement square, the last switching scale has distinct even and odd logarithmic constants. Rectangles and the score-59 classification supply related finite questions.','Keep the large-size hypotheses and the finite orbit problem visible.'),
('Exact predictive closure','C-090 S7 S8 I4 I8 F1','Rich observation fibers force a common affine slope. Distinct group paces cost a sum of ranks. The interface adds depth bounds and a fixed-time approximation can cost less.','Separate rigidity and equality cases from established observability and Poisson uniformization arguments.'),
('Reversible prediction and execution','D08 D09 D11 D15','One irreversible copy can collapse the reversible readout. A guarded execution language can demand quadratically many bits. A finite example regenerates its permission.','These are different machines. State the continuation tests and the legality convention for each.'),
('Constrained sensing','D27 D29 D30','An equal-half fold has a rigidity theorem. A calibrated intervention gives pair-versus-triple separation Θ(ca/K). Eight noisy measurements have a minimax error floor for the stated packet class.','These three results use separate observation protocols. The sensing floor depends on the preparation class.'),
('GHZ communication and reuse','RX01 RX04 RX05','Minimum raw-setting communication uses n−2 links arranged as two inward stars. Readout preservation limits later success in the six-qubit experiment.','Keep the one-round raw-message restriction and distinguish expectation preservation from exact reuse.'),
('Return and orientation','RX09 RX10 RX12 RX13','In split binary dimension 2m the unanimous singular outputs number at most 2(2ᵐ−1). Full return constrains the planes and compatible local orders.','Read the finite incidence evidence with the general equality hypotheses.'),
('Angular readout','V3-072 V3-077 V3-087 V3-122','Half-circle measurements determine weighted odd harmonics. Adaptive cuts can locate a persistent point exponentially faster. Time-separated readings can expose a sign invisible at equilibrium.','A moving field, a persistent point and a joint Gaussian sample are different experiments.'),
('Sharp limits and repairs','M03 X01 M04 X02 X03','The nine-mode entropy certificate fails a corrected exponent check. Four-cycle parity uses at most fourteen ANDs. The oriented-triangle recovery horizon is eighteen writes.','The certificate failure leaves the unrestricted conjecture open. The circuit result leaves a gap between nine and fourteen.')]
ids=[]
lines=['# Obelisk publication guide','', '[Open the searchable reader](index.html) · [151 selected entries](Results.md) · [Earlier research](Heritage.md) · [Recorded novelty searches](Priority.md) · [Evidence](Evidence.md)','', 'I grouped the most developed claims by the question a reader could evaluate. Some rows could support a single paper. Others compare results that should be stated in separate models. The links go to the local evidence for each statement. The last row records limits that would change a submission.','','For an existing manuscript, start with M08 or M01. For a short self-contained mathematical note, start with D18. For a longer argument, read [the acquisition bounds](Acquisition.md) or [the return and loss results](Return.md). For the earliest premises and unsolved questions, see [the original statements](Origins.md) and [the v3 index](Third.md).','']
for i,(t,keys,claim,limit) in enumerate(rows,1):
 links=[]
 for key in keys.split():
  j=top[key];ids.append(j);x=r[j]
  links.append('['+key+']('+Path(x[6]).as_uri()+'#L'+x[7]+')')
 lines+=['## '+str(i)+' · '+t,'',claim,'',limit,'',' · '.join(links),'']
assert len(ids)==len(set(ids))
Path('Guide.md').write_text('\n'.join(lines)+'\n')
p=Path('template.html');s=p.read_text()
s=re.sub(r'const shortlist=new Set\(.*?\);\n','',s)
p.write_text(s.replace('const data=DATA_HERE;',f'const shortlist=new Set({ids});\nconst data=DATA_HERE;'))
edit('verify.cjs',('[11,1279],[7,4024]',f'[11,1279],[12,{len(ids)}],[7,4024]'))
print('review entries',len(ids))

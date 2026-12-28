from build import *
exec((C/'edition.py').read_text().split("v=read('Selections.csv')")[0])
def card(x):
 z=[label(x['id']+'   /   '+x['evidence']),title(x['title']),block(x['statement']),note(x['scope'])]
 if x['decision']:z.append(block(x['decision'],'Body',11.8,TEAL))
 if x['details'] and x['section'] in ['New results','Archive audit']:z.append(note(x['details'].split('\n')[0]))
 z.append(block(x['tags']+'    '+loc(x),'Body',10,MUTE))
 return z
opening=[('Why the next question matters',[
'Three costs already diverge in the two-cell experiment. The current answer takes two bits. A record that can answer after every later addition takes fifteen. A reversible device may cost more again, even when its output is a single bit.',
'The two-cell problem has fifteen available additions. I reconstructed their Pauli products and the negative dependencies from scratch. A second calculation grouped selections by current cost and then by the classes reached after each possible addition. The last distinctions appear at depth five. This gives 23,713 records. The device-dimension classification remains a premise.',
'In J17 the original table understates the label count by a factor of four. Its 84-bit conclusion survives. The hidden-reset example asks a different question. Both menus have 32 future classes. Contact and rotation can run forever in 32 reversible states. Clearing an orientation forces the reversible state count to grow to 838 at horizon nine. See J09–J11 for the proofs and finite checks.',
'For publication I would pair the two-cell census with the free-addition theorem. The latter has a short formal proof. The census supplies a sharp experiment. The reset example belongs with program 11 as a second resource comparison. The new programs F01–F08 and U1–U6 are included in the revised ranking.']),
('What the audit established',[
'The 415-folder and 107-entry lists are fixed by the prior coverage edition. This pass assigned one row to each of the 522 items. It screened 10,978 file paths and 10,373 log paths. It did not read every line or verify every proof.',
'There were 7,078 different file digests. In traversal order, 78 folders contributed no new digest. Of those, 57 matched another entire set of digests. This test ignores filenames and repeated copies inside one folder. It cannot identify equivalent arguments in differently written manuscripts.',
'Three independent distinctions matter. Matching bytes establish provenance. A successful formal check establishes a statement under its hypotheses. A literature comparison asks whether that statement was already known. None substitutes for either of the others.',
'The 107 assessments include 12 proofs of stated cores or subclaims, 31 direct comparisons still needed and 22 conditional readings. Other entries include source editions, models, experiments, countermodels and corrections. MS158 is bibliographic only. The register preserves all 107 IDs.',
'Seven former links to style.tex and one blueprint wrapper now point to the body texts. The reader has separate tabs for the 415 source screens, 107 decisions, 17 new reading entries, the earlier 284 and the revised 64 programs. Scores are source judgments. Earlier publication plans and the 50-program ranking are historical.']),
('Priority and corrections',[
'Five real entropy readings are enough to reconstruct the vector up to sign. The proof in J03 is a direct instance of the real phase retrieval complement property. The conversion from the particular entropy measurement is where a model contribution could lie.',
'Likewise the shared identity quotient has a classical common-information antecedent. The four-bit moving-parity construction makes the temporal qualification concrete. The signed decoder criterion has a new Lean check here, with no claim to a new factorization principle.',
'P35 has a material restriction. The pinned discovery note sets aside its two-time reading. Retain the group-query bound as an oracle result only. The construction of the one-moment oracle must be checked separately.',
'HC₄ remains at nine to fourteen ANDs in these records. Filtered profiles do not prove a stronger circuit lower bound. The seven-mode manuscript MS157 predates the amendment in MS060. The nine-mode certificate remains withdrawn.',
'The literature file links named comparisons. These are targeted checks. A claim without a priority finding remains unclassified. Counterexamples, empirical studies and alternate editions are preserved as such.'])]
front=[(h,[[block(p,'Bold' if j==0 else 'Body',13,TEAL if j==0 else INK)]for j,p in enumerate(ps)])for h,ps in opening]
front.extend([('Representation and identity',[card(x)for x in deltas[:5]]),('Composition and memory',[card(x)for x in deltas[5:11]]),('Witnesses, gates and corrections',[card(x)for x in deltas[11:]])])
score=[]
for g in ranges(matrix,16):
 z=[[note('In order, the first line rates novelty, difficulty, importance to the field and to Obelisk. The second rates scoop risk, supersession risk and the value of waiting.')]]
 for x in g:
  vals=[x[k]for k in 'Novelty Hardness Domain Obelisk Scoop Supersession Wait'.split()]
  assert all(vals)
  z.append([label('Rank '+x['rank']+'    /    '+x['code']+'    /    '+x['readiness']),block(x['title'],'Bold',13),block('N    %s     H    %s     Field    %s     Obelisk    %s'%tuple(vals[:4]),'Body',12,TEAL,3),note('Scoop   %s     Supersession   %s     Wait   %s'%tuple(vals[4:])),note(x['action'])])
 score.append(('Publication ranks '+g[0]['rank']+'–'+g[-1]['rank'],z))
sel=read(C/'Selections.csv');assert len(sel)==284
base=[(name,[item(x) for x in g])for name,g in groupby(sel[:73],lambda x:x['collection'])]
base+=[(name,[item(x)for x in sel[73+l:73+r]]) for name,l,r in sections[1:]]
book('Obelisk','Integrated research',front+score+base,'301 reading entries and 64 revised assessments. Start with J01–J17. The 73 previous recoveries and the earlier 211 entries follow. Tap a chapter to read.')
book('Archive','107 archive decisions',[(g[0]['id']+' – '+g[-1]['id'],[card(x)for x in g]) for g in ranges(archive,10)],'Every unresolved archive ID from the earlier edition. A proof of a core statement covers only the assertion explained on that card. Priority remains open unless explicitly addressed.')
def foldercard(x):
 t=x['statement']
 if len(t)>400:t=t[:390].rsplit(' ',1)[0]+'…'
 return [label(x['id']+'   /   '+x['evidence']),block(x['tags'],'Bold',14),block(x['title'],'Body',11,TEAL,5),block(t,'Body',11.7),note(x['scope']),block(loc(x),'Body',10,MUTE)]
book('Folders','415 folder reviews',[(g[0]['id']+' – '+g[-1]['id'],[foldercard(x)for x in g])for g in ranges(folders,25)],'One entry per folder. The text is a selected source excerpt or finding, with a locator and file comparisons. Declaration and log counts do not certify correctness. The file ledger gives individual digests.')
book('Evidence','Checks and sources',front+[(g[0]['id']+' – '+g[-1]['id'],[card(x)for x in g]) for g in ranges([x for x in archive if x['evidence']=='Proved core'],6)],'The main findings, their assumptions and the twelve archive arguments checked in this edition. Use the archive and folder volumes for the remaining items.')
def assessment(z):
 x=matrix[int(z['tags'].split()[1])-1]
 return [label('RANK '+x['rank']+'  /  '+z['id']+'  /  '+z['evidence']), title(z['title']),block(z['review'],'Bold',12,TEAL),block(z['statement'],'Body',12),note(z['scope']),block(z['decision'],'Bold',12,CLAY)]+[note(key.split(' reason')[0]+' · '+x[key])for key in x if key.endswith(' reason')]+[block(x['comparisons'],'Body',10,MUTE)]
book('Assessments','64 publication decisions',[(g[0]['tags'].split(' · ')[0]+' to '+g[-1]['tags'].split(' · ')[0],[assessment(z)for z in g])for g in ranges(programs,4)],'Revised program matrix from the main thread. Scores are research judgments. Publication priority and proof verification require separate evidence. The reader links to the comparisons.')

from pathlib import Path as P
import json,csv
p=P('tmp/Leads.json')
rows=list(csv.DictReader(open('../obelisk-audit522/Findings.csv',encoding='utf-8-sig')))
old=json.loads(p.read_text());r=old[:16]+[dict(rows[-1],wave='3')]
rec=[
'Use as the counterexample to inferring physical existence from closure under addition.',
'Pair with F01. Keep the allowed descriptions and their prices explicit.',
'Keep the conversion as an example. Seek stability under noisy entropy readings before a separate paper.',
'Use in the architecture paper. Separate feedback into the experiment from passive prediction.',
'Include the minimal history example in the implementation argument alongside U5.',
'Keep the admission assumptions explicit. Repeatability alone cannot choose an implementation.',
'Compare the dimension increase with 02 at fixed incidence and generator count.',
'Test the phase calibration hypotheses against the acquisition model of 11.',
'Prove the minimal quotient before giving the finite census in J10.',
'Use as a finite witness conditional on the source cost classifier. The census alone does not prove that classifier.',
'Pair with F02 and U5. Separate observable distinctions from the reversible capacity consumed by reset.',
'State both gaps in the identification chapter. Check uniformity over the entire input class.',
'Prioritize an independent reconstruction of the four hypotheses, the lower bound and uniqueness before promoting this classification.',
'Keep as a lower-bound target until the written circuit reductions and the separate 24-gate construction agree on the model.',
'Use alongside U5. A restoration requirement alone cannot force a write destination.',
'Retire the earlier filter. Carry forward only the corrected circuit argument.',
'Include in F07 with F02. Compare 84 against 67 for timing alone. Pooling changes the observations.']
for a,b,c in zip(r,rows,rec):
 a['decision']=c;a['prior']=b['details']
p.write_text(json.dumps(r,ensure_ascii=False))
for file in ['integrate.py','master.py']:
 p=P(file);s=p.read_text().replace('39,922','39,923').replace('J01–J16','J01–J17').replace('16 findings','17 findings')
 p.write_text(s)
p=P('make.cjs');s=p.read_text().replace("['Claim',r.statement],['Scope',r.scope],['Evidence',r.evidence]","['Claim',r.statement],['Scope',r.scope],['Comparison',r.prior],['Evidence',r.evidence]").replace('284 reading entries, follow-up findings','301 reading entries including 17 new findings,')
p.write_text(s)

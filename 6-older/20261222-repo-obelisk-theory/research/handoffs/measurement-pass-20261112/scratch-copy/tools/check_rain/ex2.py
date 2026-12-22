import csv, sys
from collections import Counter, defaultdict
rows=list(csv.reader(open(sys.argv[1],encoding='utf-8-sig')))
d=[r for r in rows[1:] if any(c.strip() for c in r)]
raw=defaultdict(set); 
for r in d: raw[(r[0].strip(),r[2].strip(),r[3],r[4],r[5])].add(r[0])
print("stripped keys with >1 raw site spelling:", [(k,v) for k,v in raw.items() if len(v)>1])
def show(k,lab):
    rr=[r for r in d if (r[0].strip(),r[2].strip(),r[3],r[4],r[5])==k and r[6].strip()==lab]
    print(k,lab, [(r[7],r[8],r[9],r[10]) for r in rr])
for k,lab in [(('ER2','3','2013','7','31'),'WET'),(('ER2','7','2013','8','1'),'WET'),(('K2','2','2013','6','18'),'WET'),(('Ab','2','2004','8','11'),'DRY'),(('EM','3','2002','7','2'),'WET'),(('Wi','1','2006','6','27'),'DRY')]:
    show(k,lab)
# runs per experiment count, and order of rows: are runs contiguous in file? (could same key hold two distinct sequences of DRY?)
seq=defaultdict(list)
for i,r in enumerate(d):
    k=(r[0].strip(),r[2].strip(),r[3],r[4],r[5],r[6].strip())
    if not seq[k] or seq[k][-1][1]!=i-1: seq[k].append([i,i])
    else: seq[k][-1][1]=i
print("runs appearing in >1 contiguous block:", [(k,v) for k,v in seq.items() if len(v)>1][:20])
# multiple Time==0 within a run (possible merged runs)
z=defaultdict(int)
for r in d:
    if r[7].strip() in('0','0.0'): z[(r[0].strip(),r[2].strip(),r[3],r[4],r[5],r[6].strip())]+=1
print("runs with >1 time-zero row:", [(k,c) for k,c in z.items() if c>1])

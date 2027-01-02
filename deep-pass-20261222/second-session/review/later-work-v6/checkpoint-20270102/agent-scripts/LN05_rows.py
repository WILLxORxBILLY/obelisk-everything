import re,json,sys
P=sys.argv[1]
M=None;res={}
for line in open(P):
    m=re.match(r'model (\w+) .*compare = (\[\[.*\]\])',line)
    if m: M=m.group(1);rows=json.loads(m.group(2));res[M]={'rows':rows,'p':{}}
    m=re.search(r'other\(ans(\w)1_(\d+)_(\d+),(\[[^\]]*\])\),0\)',line)
    if m: res[m[1]]['p'][(int(m[2]),int(m[3]))]=json.loads(m[4])
for M,d in res.items():
    for k in sorted({a for a,b in d['p']}):
        same=sum(d['p'][(k,1<<i)]==d['rows'][i] for i in range(8))
        print(M,'commutator 1,',k,'expected rows equal to original rows:',same,'of 8')

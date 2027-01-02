import re
import os
src=open('run_obl.py' if os.path.exists('run_obl.py') else '../56-dfs/run_obl.py').read().split('t=open(sys.argv[1])')[0]
ns={};exec(src,ns);run=ns['run']
import sys; t=open(sys.argv[1] if len(sys.argv)>1 else 'Common_10_Names.obl').read()
base=run(t);n=len(base);hit=[0]*n
for blk in re.split(r'(?=^model )',t,flags=re.M)[1:]:
    m=re.match(r'model (\w+) \{ case \[(.*)\] \}',blk);model=m[1];k=len(m[2].split(','))
    for r in re.findall(r'^read (\w+)',blk,re.M):
        if r=='one':continue
        for i in range(k):
            R=run(t,flip=(model,r,i))
            for j in range(n):
                if R[j][3]!=base[j][3]: hit[j]+=1
un=[base[j][1] for j in range(n) if hit[j]==0]
print('judgments:',n,'broken by some single flip:',n-len(un),'never broken:',len(un))
for u in un: print('  unbroken:',u)

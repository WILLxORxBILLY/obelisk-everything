import sys,importlib.util,re
spec=importlib.util.spec_from_file_location('r','../56-dfs/run_obl.py')
src=open('../56-dfs/run_obl.py').read().split('t=open(sys.argv[1])')[0]
ns={};exec(src,ns);run=ns['run']
t=open('Common_4_Repair.obl').read()
base=run(t);n=len(base)
reads=re.findall(r'^read (\w+)',t,re.M)
hit=[0]*n
for r in reads:
    if r=='one':continue
    for i in range(32):
        R=run(t,flip=('Repair',r,i))
        for j in range(n):
            if R[j][3]!=base[j][3]: hit[j]+=1
print('judgments:',n,'each broken by at least one single flip:',all(h>0 for h in hit),hit)

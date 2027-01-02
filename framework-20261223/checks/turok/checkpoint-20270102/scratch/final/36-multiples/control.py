"""Controls: spoil one entry of one column at a time."""
import re,sys,io
sys.argv=['x','Explain_1_Stage2.obl']; o=sys.stdout; sys.stdout=io.StringIO(); exec(open('run_obl.py').read()); sys.stdout=o
t=open('Explain_1_Stage2.obl').read(); by={}
for m in re.finditer(r'read (\w+)\s*= \[([\d,]+)\]',t):
    if m[1]=='one': continue
    v=m[2].split(',')
    for i in range(len(v)):
        w=v[:]; w[i]=str(1-int(w[i])); u=t[:m.start(2)]+','.join(w)+t[m.end(2):]; by.setdefault(m[1],[]).append(not all(r[3] for r in run(u)))
print('one wrong entry caught:',sum(map(sum,by.values())),'of',sum(map(len,by.values())),{k:'%d/%d'%(sum(v),len(v)) for k,v in by.items()})

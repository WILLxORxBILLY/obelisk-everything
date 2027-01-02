"""Controls for the two Size24 files: spoil the turn; spoil one entry of one column at a time."""
import re,sys,io
sys.argv=['x','Size24_1_Keep.obl']; o=sys.stdout; sys.stdout=io.StringIO(); exec(open('run_obl.py').read()); sys.stdout=o
t=open('Size24_1_Keep.obl').read(); h=t.replace('change(b,other(hi,one))','change(b,hi)'); ok=not all(r[3] for r in run(h)) and h!=t; print('drop the "- 2 overlap" from the turn: caught',ok); assert ok
t=open('Size24_2_Nine.obl').read(); by={}
for m in re.finditer(r'read (\w+)\s*= \[([\d,]+)\]',t):
    if m[1]=='one': continue
    v=m[2].split(',')
    for i in range(9):
        w=v[:]; w[i]=str(1-int(w[i])); u=t[:m.start(2)]+','.join(w)+t[m.end(2):]; by.setdefault(m[1],[]).append(not all(r[3] for r in run(u)))
print('one wrong entry caught:',sum(map(sum,by.values())),'of',sum(map(len,by.values())),{k:'%d/9'%sum(v) for k,v in by.items()})

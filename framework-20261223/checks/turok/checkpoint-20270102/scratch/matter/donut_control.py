"""Controls for Donut.obl: spoil one formula at a time (first change -> other, or drop one constant) and see if the judgment fails."""
import re
src=open('run_obl.py').read(); ns={'__name__':'x'}; import sys; sys.argv=['x','Donut.obl']; import io,contextlib
with contextlib.redirect_stdout(io.StringIO()): exec(src,ns)
t=open('Donut.obl').read().split('\n'); n=c=0; miss=[]
for i,l in enumerate(t):
    if not l.startswith(('prove','refute')): continue
    for kind,new in (('change to other',l.replace('change(','other(',1)),('constant dropped',re.sub(r'other\((\w+),one\)',r'\1',l,count=1))):
        if new==l: continue
        try: R=ns['run']('\n'.join(t[:i]+[new]+t[i+1:]))
        except Exception: continue
        n+=1; bad=not all(r[3] for r in R); c+=bad
        if not bad: miss.append((kind,l[:90]))
print('spoiled formulas caught: %d of %d'%(c,n)); [print('  not caught (still a true statement):',m) for m in miss]

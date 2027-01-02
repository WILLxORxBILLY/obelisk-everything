"""Controls: break the rule in each judgment's formulas, one change at a time, and check that some judgment then fails."""
import sys,io,re
sys.argv=['x','Hide_1_Signs.obl']; o=sys.stdout; sys.stdout=io.StringIO(); exec(open('run_obl.py').read()); sys.stdout=o
t=open('Hide_1_Signs.obl').read(); tot=hit=0
for a,b in (('other(b1,b2)','change(b1,b2)'),('other(b1,b3)','b3'),('other(b2,b3)','other(b2,b2)'),('other(s,b1)','s'),('other(s,b2)','b2'),('force(one,1,','force(b1,1,')):
    if a in t:
        u='\n'.join(l.replace(a,b) if l.startswith(('prove','refute')) else l for l in t.split('\n'))   # change only the judgment lines
        if u==t: continue
        tot+=1; R=run(u)
        if not all(r[3] for r in R): hit+=1
        else: print('   not caught:',a,'->',b)
print('spoiled formulas caught: %d of %d'%(hit,tot))

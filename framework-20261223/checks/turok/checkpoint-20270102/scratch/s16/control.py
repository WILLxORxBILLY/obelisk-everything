"""Controls: spoil the switching rule in each judgment that uses it."""
import sys,io
sys.argv=['x','Size16_1_Switch.obl']; o=sys.stdout; sys.stdout=io.StringIO(); exec(open('run_obl.py').read()); sys.stdout=o
t=open('Size16_1_Switch.obl').read(); a='other(other(one,g2),other(other(one,g3),change(real,other(one,g4))))'; assert t.count(a)>=6
for nm,b in (('no tie at 4','other(other(one,g2),other(one,g3))'),('no tie at 2','other(other(one,g3),change(real,other(one,g4)))'),('tie at 4 for bits too','other(other(one,g2),other(other(one,g3),other(one,g4)))'),('start from d16 at the top','other(one,%s)'%a)):
    R=run(t.replace(a,b)); bad=[r for r in R if not r[3]]; print('%-26s judgments that fail: %d of %d'%(nm,len(bad),len(R))); assert bad

from synthesis import *
def emit(b,H):
 # Core supplies the attained history bank. All online decisions in this program use X,W only.
 def bit(v):return vec(int(y) for y in v)
 L=head+['case shadow = '+vec(turns(h,'p6') for h in H),'case goal = '+vec(turns(h,'p7') for h in H),'read unit = '+vec([1]*len(H))]+readQ('shadow')
 for c,a in list(V.items())[:4]:
  L+=['read hot'+c+' = compare('+expr(a)+',goal)']
  val='compare('+expr(100^a)+',goal)'
  if B(128,100^a):val='other(unit,'+val+')'
  L+=['read used'+c+' = '+val,'read offer'+c+' = change(hot'+c+',other(unit,other(mark,used'+c+')))']
 L+=['read both = change(offerA,offerC)','read forked = change(mark,both)',
     'read tie = compare('+expr(100)+',shadow)','read toC = '+('tie' if b else 'other(unit,tie)'),
     'read outA = other(offerA,change(forked,toC))','read outC = other(offerC,change(forked,other(unit,toC)))',
     'read last = change(change(usedA,usedB),change(usedC,usedD))','read outE = change(last,other(unit,mark))',
     'read zero = other(unit,unit)']
 # Gate only sees actor sensors. Falsification compares independent target columns.
 d=json.load(open(out/'policy.json'))['Minus' if b else 'Plus']
 for c in 'ABCDE':
  v=('out' if c in 'ACE' else 'offer')+c
  L+=['read required'+c+' = '+bit(c in m for m in d['menus']),'read gap'+c+' = other('+v+',required'+c+')','prove force(zero,0,gap'+c+',0)']
 call('Gate'+('Minus' if b else 'Plus'),L)
def run():
 d=json.load(open(out/'policy.json'))
 for i,k in enumerate(('Plus','Minus')):emit(i,d[k]['prefixes'])
 L=d['terminal']['words']
 call('ReadBack',head+['case shadow = '+vec(turns(h,'p6') for h in L),'read readback = compare(p6,shadow)','read wanted = '+vec(1-inv(h) for h in L),'read z = other(wanted,wanted)','read gap = other(wanted,readback)','prove force(z,0,gap,0)','prove covers(readback,wanted)','refute covers(z,wanted)'])
 print('native menus across both 51-prefix domains and sign readback passed')
if __name__=='__main__':run()

import json
s=open('Paid.lean').read()
s=s[:s.index('theorem polar')]+s[s.index('def rank'):s.index('theorem lower')]+s[s.index('def run'):s.index('theorem shortest')]
s+="""
def ok (x : V) : List V → Bool
 | [] => x == 6
 | a::as => ((a == 6 || q a) && hot a x && ok (turn a x) as)
def certified (x : V) (p : List V) : Bool := ok x p && (rank x == p.length)
"""
for tag in ('','Wide'):
 paths=json.load(open('data/arms'+tag+'.json'))['paths']
 for i in range(1,256,8):
  def term(p):return 'certified '+str(p[0])+' '+str([a^b for a,b in zip(p,p[1:])])
  s+='theorem path'+tag+str(i)+' : ('+' && '.join(term(p) for p in paths[i:i+8])+') = true := by decide\n'
 s+='#print axioms path'+tag+'249\n'
open('Paths.lean','w').write(s+'end Paid\n')

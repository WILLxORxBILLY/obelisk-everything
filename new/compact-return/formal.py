from pathlib import Path
import json
s=Path('Routes.lean').read_text().split('abbrev State')[0].replace('namespace Custody','namespace Record')
d=json.load(open('data/charge.json'))
s+="""
abbrev Ticket := BitVec 14
def probe (l r : V) : Ticket :=
 """
s+=' ^^^\n '.join('(if (hot %d l ^^ hot %d r) then %d else 0)'%(m//256,m%256,1<<j)for j,m in enumerate(d['rows']))
s+='''
def code (l r : V) := probe l r ^^^ (if q l then 584 else 0)
def event (l r : V) := probe l r ^^^ (if l == 6 then 584 else 0)

theorem charge_response (x y : V) (before after : Ticket)
    (toggle : Bool) (h : q y = (q x ^^ toggle)) :
    (before ^^^ (if q x then 584 else 0)) ^^^
    (after ^^^ (if q y then 584 else 0)) =
    (before ^^^ after ^^^ (if toggle then 584 else 0)) := by
  rw [h]
  have exchange : (584#14) ^^^ (after ^^^ 584#14) = after := by
    rw [← BitVec.xor_assoc, BitVec.xor_comm (584#14) after, BitVec.xor_assoc]
    simp
  cases q x <;> cases toggle <;> simp [BitVec.xor_assoc]
  · rw [exchange]
  · rw [BitVec.xor_comm (584#14) after]

theorem cancel_step (pre post e : Ticket) (h : pre ^^^ post = e) :
   post = pre ^^^ e := by
  rw [← h]
  simp [← BitVec.xor_assoc]

def verifies (f : V → V → Ticket) (l r : V) (t : Ticket) := (f l r == t)
'''
for tag,rows in [('code',[(w,*z)for z,w,*_ in d['cuts']]),('event',[(int(w),*z)for w,z in d['event'].items()])]:
 rows.sort()
 assert all(a[0]<b[0] for a,b in zip(rows,rows[1:]))
 # Print explicit increasing values. Each judgment compares the encoder to its independent table.
 for i in range(0,len(rows),5):
  bl=rows[i:i+5]
  ts=['verifies %s %d %d %d'%(tag,l,r,w)for w,l,r in bl]
  ts+=['decide (%d < %d)'%(rows[j-1][0],rows[j][0]) for j in range(max(i,1),i+len(bl))]
  s+='theorem '+tag+str(i)+' : ('+' && '.join(ts)+') = true := by decide\n'
 s+='#print axioms '+tag+str(i)+'\n'
s+='#print axioms charge_response\n#print axioms cancel_step\nend Record\n'
Path('Record.lean').write_text(s)

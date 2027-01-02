from core import *
def arr(row):return '#['+','.join('abc'[x] for x in row)+']'
def ls(vals):return '['+', '.join(vals)+']'
def movesL(p):return ls('('+str(i)+','+str(j)+')' for i,j in p)
def emit():
    base=Path('Kernel.lean.src').read_text()
    data='\ndef order : List (Nat × Nat) := '+movesL(p10)+'\n'
    data+='def bank : Array (Array C) := #[\n '+',\n '.join(arr(ten[x]) for x in H)+']\n'
    data+='def phase : List (Nat × Nat) := '+ls('('+str(i)+','+str(H.index(shift(x)))+')'for i,x in enumerate(H))+'\n'
    data+='def original : List (Array C) := '+ls(arr(x)for x in old)+'\n'
    data+='def hull : List (Array C) := '+ls(arr(x)for x in H)+'\n'
    pairs=[next((i,j) for i,u in enumerate(old)for j,v in enumerate(old)if turn(u,v)==x)for x in H]
    data+='def seeds : List (Nat × Nat) := '+ls('('+str(i)+','+str(j)+')' for i,j in pairs)+'\n'
    Path('Descent.lean').write_text(base.replace('-- INSERT CHECKPOINT',data))
if __name__=='__main__':emit()

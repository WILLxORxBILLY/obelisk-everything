"""Emit finite native controls. Obligation issuance is external and explicit."""
from closure import tree,saturation,B, Q, T
from pathlib import Path
import os,sys,json,subprocess
root=Path(__file__).resolve().parent
def vec(v):
    return '['+','.join(map(str,v))+']'

def header(title):
    S=[1,2,5,8,4]
    basis=[x+16*(1-Q(x)) for x in S]+[32]
    names=['v'+str(x) for x in S]+['lens']
    return ['model '+title+' {',' port '+vec(names),
            ' compare = '+vec(vec(B(x,y) for y in basis) for x in basis),'}'],names

def closure():
    rows,names=header('Complement')
    stages=saturation(tree(4))
    have={1,2,5,8,4}
    pairs=[]
    for i,S in enumerate(stages):
        delta=sorted(S-(stages[i-1] if i else set()))
        assert all(x in have and y in have for x,y in delta)
        for x,y in delta:
            assert B(x,y)
            rows.append(f'j{x}v{y} = produce(v{x},v{y})')
            pairs.append((x,y))
        for x,y in delta:
            z=x^y
            if z not in have:
                have.add(z)
                rows.append(f'v{z} = j{x}v{y}')
    assert len(have)==15 and len(pairs)==120
    rows+=['read empty = '+vec([0]*8),'read one = '+vec([1]*8)]
    for x in range(1,16):
        rows.append(f'case bank{x} = '+vec(f'j{a}v{b}' for a,b in pairs if a==x))
        rows.append(f'prove force(empty,0,other(compare(v{x},bank{x}),one),0)')
    rows+=['case made = '+vec(f'j{x}v{y}' for x,y in pairs),
           'read nil = '+vec([0]*120)]
    for p in names:
        expected=[(1-Q(x^y) if p=='lens' else B(int(p[1:]),x^y)) for x,y in pairs]
        rows.append(f'prove force(nil,0,other(compare({p},made),{vec(expected)}),0)')
    return '\n'.join(rows)+'\n'

def control():
    rows,names=header('Erasure')
    rows+=['z = produce(v1,v2)','same = produce(v1,v2)','opposite = produce(v2,v1)',
           'write = turn(v1,v2)','carry = turn(v1,write)','moved = turn(v1,lens)',
           'restore = turn(v1,carry)','reader = turn(v1,moved)','undo = turn(v1,restore)',
           'case images = [z,same,opposite,write,carry,restore,undo,lens,moved,reader]',
           'case expect = [z,z,z,z,v2,z,v2,lens,moved,lens]',
           'read nil = '+vec([0]*10),'read plain = compare(lens,images)',
           'read paired = compare(moved,images)','read orderless = compare(z,images)']
    for p in names:
        rows.append(f'prove force(nil,0,other(compare({p},images),compare({p},expect)),0)')
    # Conjugation by the lifted sum interchanges the two fresh makers.
    rows+=['case swap = [turn(z,v1),turn(z,v2),turn(z,lens)]',
           'case goal = [v2,v1,lens]','read none = [0,0,0]']
    for p in names:
        rows.append(f'prove force(none,0,other(compare({p},swap),compare({p},goal)),0)')
    rows+=['case erasure = [v2,undo]','read before = compare(lens,erasure)',
           'read similar = [0,0]','prove force(similar,0,before,1)',
           'case paid = [write,carry]','read raw = compare(lens,paid)',
           'refute force(similar,0,raw,0)','read mobile = compare(moved,paid)',
           'prove force(raw,1,mobile,0)']
    return '\n'.join(rows)+'\n'

def test(filename,data):
    path=root/filename
    if sys.argv[1:]==['--write']:
        path.write_text(data)
    assert path.read_text()==data
    out=json.loads(subprocess.check_output([os.environ['B'],'run',str(path)]))['payload']['result']
    assert out['all_satisfied']
    return out['values']

if __name__=='__main__':
    test("Complement.obl",closure())
    v=test("Erasure.obl",control())
    assert v['plain'][:7]==[0,0,0,0,1,0,1] and v['mobile']==[1,0]
    assert v['raw']==[0,1] and v['before']==[1,1]
    print('Four issued seeds to 120 directed positive profile calls. Six probe rows verified.')
    print('Fixed reference for first, repeat, reverse order, write, carry, return, undo',v['plain'][:7])
    print('Before vs exact undo',v['before'],'| fixed vs moved on write and carry',v['raw'],v['mobile'])

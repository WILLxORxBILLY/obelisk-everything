from pathlib import Path
import tempfile,runpy,itertools
assert __debug__
check=runpy.run_path('../frames/native.py')['check']
A=list(itertools.product([1,0],repeat=5))
def fmt(v):return '['+','.join(map(str,v))+']'
s=['# The five supplied match bits and the choice of first three are external.',
'model Majority { case '+fmt('s'+str(i) for i in range(32))+' }']
for k,name in enumerate('abcde'):s.append('read '+name+' = '+fmt(v[k] for v in A))
for name,x in [('live',2),('heavy',3)]:s.append('read '+name+' = '+fmt(int(sum(v[:3])>=x) for v in A))
s.append('read yes = '+fmt([1]*32))
s.extend("""read ab = other(a,b)
read ac = other(a,c)
read both = change(ab,ac)
read selected = other(a,both)
read parity = other(ab,c)
read large = change(selected,parity)
read loss = other(selected,live)
read errorRead = other(large,heavy)
prove force(yes,1,loss,0)
prove force(yes,1,errorRead,0)
prove force(large,1,selected,1)
prove force(selected,1,large,"free")
prove covers([a,b,c],[selected,large])
refute covers([a,b,d,e],selected)
refute covers([a,c,d,e],selected)
refute covers([b,c,d,e],selected)
refute covers([ab,ac],selected)
refute covers(selected,large)
refute covers(large,selected)""".splitlines())
text='\n'.join(s)+'\n'
if __name__=='__main__':
    import sys
    if 'write' in sys.argv:Path('Majority.obl').write_text(text)
    assert Path('Majority.obl').read_text()==text
    with tempfile.TemporaryDirectory() as f:
        v=check(Path('Majority.obl'),Path(f))
    for key,x in [('selected',2),('large',3)]:
        assert v[key]==[int(sum(u[:3])>=x) for u in A]
        # Exact period group by exhausted shifts.
        assert [i for i in range(32) if all(v[key][j]==v[key][j^i] for j in range(32))]==[0,1,2,3]
    assert sum(49*s+72*b for s,b in zip(v['selected'],v['large']))==1072
    print('5 match bits, 3 necessary linear observations, 2 changes, 16 selected, 4 heavy, denominator 1072')

    for j in range(3):
        p,q=next((i,k) for i in range(32) for k in range(i+1,32) if i^k==16>>j and v['selected'][i]!=v['selected'][k])
        print('Omit','abc'[j],'least selected collision',p,q,'joint collision',0,16>>j)

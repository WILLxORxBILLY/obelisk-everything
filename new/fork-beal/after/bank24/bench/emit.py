"""Independent complete bank of S4 and HC4 answers on literal one-hot words."""
import json,sys
from pathlib import Path
root=Path(__file__).resolve().parent
R=json.loads((root/'../../dynamic23/contacts.json').read_bytes())
A=json.loads((root/'data.json').read_bytes())
def spelling(w):
    return ''.join(str(int(a==b))for a in w for b in 'ABCDE')
word={spelling(w):R['walks'][w][0]['read']for w in R['macros']}
assert sorted(word.values())==[0,1]
def charge(kind):return 14 if kind=='0' else 63
def length(kind):return 12 if kind=='0' else 32
def dot(x,y):return (x&y).bit_count()&1
def local(kind,v):
    if kind=='0':
        for i,(a,b)in enumerate(A['hc4']['gates']):
            v|=(dot(v,a)&dot(v,b))<<(12+i)
        return dot(v,A['hc4']['out'])
    fail=1
    for m in A['s4']['violated']:
        i,j,k,l=[t for t in range(32)if m>>t&1]
        a,b,c,d=[1^(v>>t&1)for t in [i,j,k,l]]
        term=1^((a&b)&(c&d))
        if m==A['s4']['violated'][0]:fail=term
        else:fail&=term
    return 1^fail
def encode(kinds,values):
    assert len(kinds)>0 and len(kinds)==len(values)
    tape='1'*len(kinds)+'0'+kinds
    words={v:s for s,v in word.items()}
    return tape+''.join(words[v>>i&1]for k,v in zip(kinds,values)for i in range(length(k)))
def emit(tape):
    m=tape.find('0')
    if m<1 or len(tape)<1+2*m or set(tape)-set('01'):
        yield '0';return
    kinds=tape[m+1:2*m+1]
    at=1+2*m
    if len(tape)!=at+45*sum(map(length,kinds)):
        yield '0';return
    flags=[]
    for k in kinds:
        v=0
        for i in range(length(k)):
            h=word.get(tape[at:at+45])
            if h is None:yield '0';return
            v|=h<<i;at+=45
        flags.append(local(k,v))
    # Highest bit outermost. Full binary recursion with 2^m-1 nonempty nodes.
    # Iterative stack, no depth-dependent recursion limit.
    yield '1'
    stack=[(m-1,None)]
    while stack:
        j,t=stack.pop()
        if j<0:
            if t is not None:yield str(t)
            continue
        stack.append((j-1,flags[j]if t is None else t&flags[j]))
        stack.append((j-1,t))
def test():
    h=A['hc4']['cycles'][0]
    for kinds in ['0','1','10','01','010','1010','11001']:
        m=len(kinds)
        for bits in range(1<<m):
            vals=[(h if bits>>i&1 else 0)if k=='0'else (0 if bits>>i&1 else (1<<32)-1)
                  for i,k in enumerate(kinds)]
            tape=encode(kinds,vals)
            out=''.join(emit(tape))
            assert out==''.join(str(int(not(mask&~bits)))for mask in range(1<<m))
        print('Bank',kinds,'input bits',len(tape),'output with status',len(out),'products',sum(map(charge,kinds))+len(out)-1-m)
    for t in ['', '0','11',tape[1:],tape[:-1],tape+'0',tape[:-45]+'0'*45,tape[:-1]+'a']:
        assert ''.join(emit(t))=='0'
    assert all(local('0',x)==(sum(x&c==c for c in A['hc4']['cycles'])&1)for x in range(4096))
    assert all(local('1',x)==int(any(not(x&c)for c in A['s4']['violated']))for x in [0,(1<<32)-1,*A['s4']['violated'],*[(1<<32)-1-c for c in A['s4']['violated']]])
    print('PASS malformed frames, 4096 HC4 and 34 S4 row checks')
if __name__=='__main__':
    if sys.argv[1:]==['test']:test()
    elif sys.argv[1:2]==['encode']:print(encode(sys.argv[2],[int(v,0)for v in sys.argv[3:]]))
    else:
        for b in emit(sys.stdin.read().strip()):sys.stdout.write(b)
        print()

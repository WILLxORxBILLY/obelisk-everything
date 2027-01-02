"""Lower the generated response oracle to current F18 profiles with clean reciprocal output."""
from load import *
sys.path.insert(0,str(here/'turns'))
import live
def read(name):return json.loads((a.out/('generated/'+name+'.json')).read_text())
def oracle():
    z=read('Controller')
    word=live.reciprocal(z['n'],z['gates'],z['outputs'])
    n=live.size(13,word)
    assert n==2+13+77+len(z['gates'])
    return n,word
def machine():
    n,word=oracle()
    # Write the partner and XOR the reply into disjoint caller outputs.
    # Repeat the compute block, writing only R(R(x)) into the original x.
    m=9*len(read('Controller')['gates'])
    def swap(r):
        if 2<=r<15:return r+77
        if 79<=r<92:return r-77
        return r
    sub=word[:m]+word[-m-13*11:-m]+word[-m:]
    assert [j for j in range(79,92)]==sorted({v for op in sub[m:-m] for v in op if 79<=v<92})
    full=word+[(swap(x),swap(t)) for x,t in sub]
    for j in range(2,15):
        for u,v in [(j,j+77),(j+77,j),(j,j+77)]:full+=live.reciprocal_gate(v,u)
    return n,full
def bare(tag,n,word,x,checkpoints):
    head=a.model(tag)
    wires=['p0','p1']+['p'+str(b) for b in a.bits(x,13)]+['p0']*(n-15)
    lines=head+[f's{i} = {wire}' for i,wire in enumerate(wires[2:],2)]
    wires[2:]=[f's{i}' for i in range(2,n)]
    count=0;watches=[]
    for batch,rows in enumerate(checkpoints):
        for u,v in live.unfold(tag,word if not batch else reversed(word)):
            name=f'f{count}'
            lines.append(f'{name} = turn({wires[u] if u>=0 else "p"+str(-1-u)},{wires[v]})')
            wires[v]=name;count+=1
        lines+=[f'case state{batch} = '+a.arr(wires[2:]),
                f'read low{batch} = compare(p0,state{batch})',f'read high{batch} = compare(p1,state{batch})']
        watches.append((rows,wires[2:].copy()))
    # No correct output bits are supplied. Assert only the two-rail code condition.
    lines+=['read pair = other(low0,high0)','prove covers(other(pair,pair),pair)']
    return '\n'.join(lines),watches,count
def native(tag,kind='clean',x=67*8+5):
    Y,L,I,R=data((here/'raw.bin').read_bytes())
    n,w=machine() if kind=='clean' else oracle()
    init=a.bits(x,13)+[0]*(n-15)
    final=a.bits(R[x] if kind=='clean' else x,13)+a.bits(Y[x],64)+a.bits(0 if kind=='clean' else R[x],13)+[0]*(n-92)
    text,watch,count=bare(tag,n,w,x,[final,init])
    name='Closed'+tag
    print(name,x,'forward + backward turns',count,'bytes',len(text)+1,flush=True)
    obj=a.lang(name,text)
    for j,(expected,labels) in enumerate(watch):
        assert obj['low'+str(j)]==expected
        assert obj['high'+str(j)]==[1-z for z in expected]
        for name,v in zip(labels,expected):
            if name.startswith('f'):
                assert obj[name]["answers"]==[live.pair(live.chart_roots(tag)[v],t) for t in live.chart_roots(tag)]
    print(tag,'reply',hex(Y[x]),'R',R[x],'all slots restored',n-2,flush=True)
def main():
    for tag in 'EU':native(tag)
    a.save('evidence/deploy.json',a.native)
if __name__=='__main__':main()

def export():
    import struct
    n,w=machine()
    print('Resident slots including 2 constants',n)
    for tag in 'EU':
        seq=list(live.unfold(tag,w))
        print(tag,'turns',len(seq),'fixed roots',sum(x<2 for x,_ in seq),'live actors',sum(x>=2 for x,_ in seq))
        a.out.joinpath('generated/word'+tag+'.bin').write_bytes(struct.pack('<I',n)+b''.join(struct.pack('<hH',x,v) for x,v in seq))

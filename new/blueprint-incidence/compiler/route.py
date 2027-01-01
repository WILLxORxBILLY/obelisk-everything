"""A paid output contract over repaired local signs. No matrix input or incidence constants."""
from path import *
from discover import circuit,xors

def route(edges,pad=0):
    """Uniform graph-to-program compiler. Emits an adjacent-switch word and a cut tape."""
    if any(a==b for a,b in edges) or pad<0:raise ValueError('remove graph loops first')
    m=len(edges)+pad
    if m==0:raise ValueError('use the empty graph identity')
    dest=[(u,2*i+j) for i,e in enumerate(edges) for j,u in enumerate(e)]
    extra=1+max((v for v,_ in dest),default=-1)
    for i in range(pad):
        for j in (0,1):dest.append((extra,2*(len(edges)+i)+j))
    # Stable insertion sort. The receiving machine sees no endpoint labels.
    ops=[]
    for i in range(1,len(dest)):
        j=i
        while j>0 and dest[j-1][0]>dest[j][0]:
            dest[j-1],dest[j]=dest[j],dest[j-1];ops.append(j-1);j-=1
    cuts=[int(u!=v) for (u,_),(v,_) in zip(dest,dest[1:])]
    return encode(m,ops,cuts)
def encode(m,ops,cuts):
    w=(2*m-1).bit_length()
    return '1'*m+'0'+'1'*len(ops)+'0'+''.join(format(i,f'0{w}b') for i in ops)+''.join(map(str,cuts))
def parse(s):
    m=s.find('0');n=s.find('0',m+1)-m-1
    if m<=0 or n<0 or set(s)-set('01'):raise ValueError('syntax')
    w=(2*m-1).bit_length();k=m+n+2
    if len(s)!=k+n*w+2*m-1:raise ValueError('length')
    ops=[int(s[j:j+w],2) for j in range(k,k+n*w,w)]
    if any(i>=2*m-1 for i in ops):raise ValueError('invalid adjacent swap')
    return m,ops,list(map(int,s[k+n*w:]))+[1]
def trace(path,casebits=None,bank='E',triangle=False):
    """Only the switch program and attained words are inputs. Run finite differences in parallel."""
    m,ops,cuts=parse(path)
    good=[next(w for w in words if w['q']==b) for b in (0,1)]
    if casebits is None:casebits=[0]+[1<<i for i in range(m)]
    src,a=circuit(bank)
    def add(expr):
        name='r'+str(len(src));src.append('read '+name+' = '+expr);return name
    # Genuine grade taps on each selected spelling. Distinct invocations are
    # distinct labelled positions of the panel even if the expression is the same.
    zero=add(arr(0 for b in casebits));unit=add(arr(1 for b in casebits))
    values=[]
    for i in range(m):
        actual=[good[b>>i&1]['word'] for b in casebits]
        start={w:'p7' for w in set(actual)}
        taps=[]
        for t in range(1,10):
            for w in sorted(start):
                z='p'+str(len(src))
                src.append(f'{z} = turn({a[w[t-1]]},{start[w]})')
                start[w]=z
            for col in local['chosen']:
                k,h=local['taps'][col]
                if t!=k:continue
                grade='case'+str(len(src))
                src.append('case '+grade+' = '+arr(start[w] for w in actual))
                taps.append(add('compare('+xors(a[j] for j in h)+','+grade+')'))
        # Lower the actual derive expression, substituting its input and constant reads.
        expr=re.sub(r'read\((\d+)\)',lambda v:taps[int(v[1])],local['decoder'])
        q=add(expr.replace('bit(0)',zero).replace('bit(1)',unit))
        values.append(q)
    total=add(xors(values))
    rails=[x for x in values for _ in range(2)]
    for i in ops:
        x,y=rails[i:i+2]
        p=add(f'other({x},{y})')
        r=add(f'other({y},{p})')
        l=add(f'other({p},{r})')
        rails[i:i+2]=l,r
    temp=[];groups=[]
    for z,cut in zip(rails,cuts):
        temp.append(z)
        if cut:
            groups.append(add(xors(temp)));temp=[]
    src.append(f'prove force({zero},0,{add(xors(groups))},0)')
    if triangle:
        src.extend([f'refute covers({arr(groups)},{values[0]})',
                    f'prove covers({arr(groups+[total])},{values[0]})',
                    f'prove derive({arr(groups+[total])},{values[0]})'])
    return '\n'.join(src)+'\n',values,groups+[total],casebits
def discover_outputs(key,s,bank='E',cube=False,triangle=False):
    m,ops,cuts=parse(s)
    src,inputs,outputs,bits=trace(s,list(range(1<<m)) if cube else None,bank,triangle)
    val=lang(key,src)
    assert all(val[v]==[x>>i&1 for x in bits] for i,v in enumerate(inputs))
    columns=[packed(val[v][j]^val[v][0] for v in outputs) for j in [bits.index(1<<i) for i in range(m)]]
    observed=[packed(t) for t in zip(*(val[v] for v in outputs))]
    assert observed[0]==0
    for x,z in zip(bits,observed):
        assert z==X(t for i,t in enumerate(columns) if x>>i&1)
    if cube:
        f=core(key,records=classes(observed),targets=list(range(len(bits))),probes=[val[v] for v in inputs])
        # An equal terminal and equal folds can still hide the whole vector.
        if 'collision' in f['current']:
            i,j=f['current']['collision'];assert i!=j and observed[i]==observed[j]
        else:assert len(set(observed))==len(bits)
        assert len(f['repair']['probes'])==m-(len(set(observed)).bit_length()-1)
    return dict(program=s,columns=columns,outputs=len(outputs),swaps=len(ops),lanes=len(bits),
                trace_bytes=len(src.encode()),other=src.count('other('),change=src.count('change('),
                turns=src.count('turn('),comparisons=src.count('compare('))
if __name__=='__main__':
    import sys
    print(trace(sys.argv[1])[0],end='')

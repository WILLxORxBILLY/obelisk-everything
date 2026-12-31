"""Closed recognition grammar for Query.obl. Does not authenticate hardware."""
import json

def inspect(src,b,installed,request):
    # For a fixed private mount and public query, independently derive the
    # legal Port names, comparison matrix, return aliases and instruction list.
    m=len(installed)
    if m<2 or m%2 or any(type(f)!=int or not (0<f<1<<b.n) or not f.bit_count()%2
                         for f in installed):
        raise ValueError('need even count of odd resident profiles')
    for i in range(b.n):
        w=0
        for f in installed:
            if f>>i&1:w^=f
        if w!=1<<i:raise ValueError('aggregate mismatch')
    x,y,z=request
    V=['v'+str(i) for i in range(m)]
    ports=V+['idle','a','b','d','reader']
    rows=list(installed)+[0,b.inverse[x],b.inverse[y],x,b.inverse[z]]
    table=[[(p&b.L(q)).bit_count()%2 for q in rows] for p in rows]
    spec=['model Query {',' port ['+','.join(ports)+']',
          ' compare = '+json.dumps(table,separators=(',',':')),'}']
    spec+=['w'+str(i)+' = '+f for i,f in enumerate(V)]
    seq=[]
    def add(op,L,R):
        addr='z'+str(len(seq))
        seq.append(f'{addr} = {op}({L},{R})')
        return addr
    kept=[];undos=[]
    for i,f in enumerate(V):
        v='b'
        for actor in (f,'a','w'+str(i)):
            v=add('turn',actor,v)
        kept.append(add('other',v,'b'))
        for actor in ('w'+str(i),'a',f):
            v=add('turn',actor,v)
        undos.append(add('other',v,'b'))
    t=kept[0]
    for d in kept[1:]:t=add('other',t,d)
    for c in ('a','d',add('other','a','d')):
        t=add('other',t,add('other',add('turn',c,'b'),'b'))
    spec+=seq+[f'scalar = compare(reader,{t})','case restored = ['+','.join(undos)+']']
    spec+=[f'b{i} = compare({f},restored)' for i,f in enumerate(V)]
    if src!=('\n'.join(spec)+'\n').encode():raise ValueError('source differs from fixed grammar')
    return m

def certify_network(program,r):
    """Binary straight-line dataflow, output is XOR of disjoint-leg monomials.
    Values of learned linear maps may be private. This checks their connection types."""
    wire={}
    for name,op,*inputs in program:
        if name in wire:raise ValueError('redefinition')
        if op=='input':
            leg,i=inputs
            if type(i)!=int or not 0<=i<r or leg not in ('x','y','z'):raise ValueError('input')
            wire[name]=frozenset([leg])
            continue
        if op=='release':
            if len(set(inputs))!=len(inputs) or any(wire.get(a)!=frozenset('xyz') for a in inputs):
                raise ValueError('output')
            if name!=program[-1][0] or (name,op,*inputs)!=tuple(program[-1]):
                raise ValueError('side output')
            if len([u for u in program if u[0]==name])!=1:raise ValueError('duplicate output')
            return len(inputs)
        if op not in ('xor','product') or len(inputs)!=2:raise ValueError('operation')
        a,b=[wire.get(x) for x in inputs]
        if not a or not b:raise ValueError('parent')
        if op=='xor' and (a!=b or len(a)!=1):raise ValueError('requires a linear leg')
        if op=='product' and (a&b):raise ValueError('overlap')
        wire[name]=a|b
    raise ValueError('no output')

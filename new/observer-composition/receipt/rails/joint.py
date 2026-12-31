"""Wire native installed rail expressions directly through an anonymous junction and both undos."""
from reuse import *
from three import WORDS
from lower import target
WORDS['B']='x35x5x3'
def splice(n,order,export=None):
    D=len(coords(n))-1
    L,w,N,H=gates(n);cut=N+H
    decode=w[:cut];F=w[cut:-cut];assert w[-cut:]==inv(decode)
    guard=D+2*n
    ins=[D,L];undo=[L+n,L+2*n]
    J=L+3*n;flags=[guard,J+1,J+2,J+3];size=J+4
    def call(actor,f):
        def tr(i):
            if D<=i<D+n:return actor+i-D
            if i==guard:return f
            return i
        for a,*x,k in F:
            yield (tr(a) if a>=0 else ~tr(~a),*map(tr,x),k)
    ops=decode.copy();indices={}
    def checkpoint(s):indices[len(ops)]=s
    ops+=call(ins[0],flags[0]);ops.append((J,D+n,'B'));checkpoint('middle')
    ops+=call(ins[1],flags[1]);checkpoint('outer')
    release=len(ops)
    # Recover both removed commands, newest first, solely from the live mark.
    for j in range(2):
        ops.extend([(undo[j],J,'B' if j else 'N'),(undo[j]+2,J,'N' if j else 'B')])
        ops+=call(undo[j],flags[j+2]);checkpoint('undo'+str(j))
    ops.append((~J,undo[1],'B'));ops+=inv(decode)
    assert all(all(not any(p<=i<p+n for p in ins) for i in (target(t),*c)) for t,*c,_ in ops[release:])
    costs=ledger(size,ops)
    text=(here/f'Sense{n}.obl').read_text().split('refute force(z,')[0]
    rows=json.loads((here/'sense.json').read_text())[str(n)]['outcomes'][0]['rows']
    R=['p1']*size;R[:D]=[f'g{i}v3' if rows[i][3] else f'pad{i}' for i in range(D)]
    body=[text,'p2 = tagtwo']
    assert all(r[3] for r in rows[:D])
    for start,x in zip([*ins,D+n],[*order,10]):
        for j in range(n):
            if x>>j&1:R[start+j]='p2'
    t=0
    def observe(s,cells):
        body.append(f"case {s} = ["+','.join(R[i] for i in cells)+"]")
        body.append(f'read bit{s} = compare(p1,{s})')
    for i,op in enumerate(ops,1):
        idx=target(op[0])
        for letter in spell(op):
            actor=R[op[1]] if letter=='x' else R[op[2]] if letter=='y' else 'p'+letter
            t+=1
            body.append(f'v{t} = turn({actor},{R[idx]})');R[idx]=f'v{t}'
        if i in indices:observe(indices[i],[*range(D+n,D+2*n),J])
    assert t==costs['turns']
    observe('final',range(size))
    for c in ['p3','p5','p8']+['d'+str(i) for i in range(n)]:body.append(f'read all{c} = compare({c},final)')
    buf=('\n'.join(body)+'\n').encode()
    if export:
        Path(export).write_bytes(buf)
        return
    with tempfile.TemporaryDirectory() as tmp:
        path=Path(tmp)/'Whole.obl';path.write_bytes(buf)
        payload=json.loads(subprocess.check_output([os.environ['B'],'run',str(path)]))['payload']
    assert payload['input']['source_sha256']==hashlib.sha256(buf).hexdigest()
    values=payload['result']['values'];bits=values['bitfinal']
    assert all(values['allp3']) and values['allp5']==bits and not any(values['allp8'])
    assert all(not any(values['alld'+str(i)]) for i in range(n))
    result=sum(z<<i for i,z in enumerate(bits))
    address=data[str(n)]['samples']['standard']['code']
    expect=address+(10<<(D+n))+sum(1<<i for i in flags)+sum(a<<p for p,a in zip(ins+undo,order+order[::-1]))
    assert result==expect
    snapshots=[]
    for name in indices.values():
        v=values['bit'+name]
        snapshots.append([name,sum(b<<i for i,b in enumerate(v[:n])),v[n]])
    assert [v for _,v,_ in snapshots]==[10^order[0],15,10^order[0],10]
    assert all(b==int(order[0]==1) for _,_,b in snapshots)
    print(n,order,snapshots,t,flush=True)
    return dict(n=n,order=order,address=address,snapshots=snapshots,returned=order[::-1],
      costs=costs,decodeTurns=sum(len(spell(op)) for op in decode),
      setup=1,setupOther=2*((1<<n)-1)-n,acquire=6*len(rows)+len(rows)-D,readback=size*(4+n),source=payload['input']['source_sha256'])
if __name__=='__main__':
    if len(sys.argv)>1:
        _,n,first,file=sys.argv
        a=int(first);assert int(n) in (4,6) and a in (1,4)
        splice(int(n),[a,5-a],file)
    else:
        rec=[splice(n,seq) for n in [4,6] for seq in [[1,4],[4,1]]]
        (here/'joint.json').write_text(json.dumps(rec,indent=2)+'\n')

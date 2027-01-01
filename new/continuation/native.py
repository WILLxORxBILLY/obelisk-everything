"""Native discovery. The learner sees a single compare bit at the end of each assay."""
from relation import *
import subprocess,tempfile,os,hashlib
from functools import reduce
from pathlib import Path
sha=lambda a:hashlib.sha256(a).hexdigest()
def model(title,M):
    return ['model '+title+' {',' port ['+','.join('p'+str(i) for i in range(len(M)))+']',
            ' compare = '+str([[bit(M,i,j) for j in range(len(M))] for i in range(len(M))]),'}']
def expr(v):
    return reduce(lambda x,y:f'other({x},{y})',[f'p{i}'for i in range(v.bit_length())if v>>i&1]) if v else 'other(p0,p0)'
def save(name,L):
    file=Path('native/'+name+'.obl')
    file.write_text('\n'.join(L)+'\n')
    return file
def execute(raw,bad=False):
    tmp.write_bytes(raw)
    p=subprocess.run([os.environ['B'],'run',str(tmp)],capture_output=True)
    assert p.returncode==(2 if bad else 0),(p.returncode,p.stderr[:540],p.stdout[:440])
    a=json.loads(p.stdout)['payload']
    assert a['input']['source_sha256']==sha(raw) and a['result']['all_satisfied']==(not bad)
    return a['result']
def verify(file):
    raw=file.read_bytes();lines=raw.splitlines(keepends=True)
    idx=[i for i,x in enumerate(lines) if x.startswith((b'prove ',b'refute '))]
    v=execute(raw)
    assert len(v['judgments'])==len(idx)>0
    for j,k in enumerate(idx):
        x=lines.copy()
        x[k]=(b'refute ' if x[k].startswith(b'prove ')else b'prove ')+x[k].split(b' ',1)[1]
        t=execute(b''.join(x),True)
        assert t['values']==v['values'] and [a['index']for a in t['judgments'] if not a['satisfied']]==[j]
    cert[file.stem]=dict(source=sha(raw),values=sha(json.dumps(v['values'],sort_keys=True).encode()),reversed=len(idx),judgments=v['judgments'])
    return v

def compileBank(key,V):
    n=len(V);M=FORMS[n]
    atoms=[expr(v) for v in V];L=model('Compile'+key,M)
    L+=['case bank = ['+','.join(map(expr,range(1<<n)))+']']
    menu='['+','.join('turn('+e+')' for e in atoms)+']'
    L+=['read tap = compare(p4,bank)','read exact = '+str(list(range(1<<n))),
        f'refute reuse(bank,tap,{menu})', f'prove compile(bank,tap,{menu},{1<<n})',
        f'prove reversible(bank,exact,tap,{menu})']
    z=verify(save('Compile'+key,L))
    ix=z['judgments'][1]['evidence']['class_of']
    assert len(set(ix))==1<<n
    assert z['values']['tap']==[B(M,16,j)for j in range(1<<n)]
    # Exact fixed-actor distance filtration by row reachability.
    rows=gram(M,V);assert V[4]==16
    d=reach(rows,4);assert len(d)==n
    pred=[2**sum(w<=j for w in d.values()) for j in range(max(d.values())+1)]
    states=np.arange(1<<n);C=states*0+z['values']['tap'];counts=[2]
    while len(set(C))<1<<n:
        labels=[C]+[C[[j^(v if B(M,v,j) else 0)for j in states.tolist()]]for v in V]
        _,C=np.unique(np.array(labels).T,axis=0,return_inverse=True);C=C.reshape(-1);counts.append(len(set(C)))
        assert counts[-1]>counts[-2]
    assert pred==counts
    print(key,'compile from one reader',counts)
    return counts

def runControlled(key,V,permutation):
    n=len(V);F=FORMS[n];start=tuple(V[i]for i in permutation)
    pos=gram(F,start)
    L=model('Active'+key,F)+[f'h{i} = {expr(v)}' for i,v in enumerate(start)]
    current=[f'h{i}'for i in range(n)]
    G=model('Graph'+key,pos);last='compare'
    w=[];receipts=[];expected=[];bits=[]
    def turn(i,j):
        nonlocal last
        k=len(w);w.append((i,j))
        L.append(f'z{k} = turn({current[i]},{current[j]})')
        current[j]='z'+str(k)
        G.append(f'g{k} = turn(p{i},p{j},{last})');last='g'+str(k)
    def read(why):
        k=len(receipts);L.append(f'v{k} = compare({current[0]},{current[1]})')
        s=('\n'.join(L)+'\n').encode()
        # This harness executes accumulated value expressions anew.
        # Only the next scalar is returned to the learner.
        v=execute(s)['values'][f'v{k}']
        assert v in [0,1]
        receipts.append(dict(step=len(w),source=sha(s),bit=v,label=why));bits.append(v)
        return v
    out=acquire(n,turn,read)
    assert out==pos==visible(pos)
    base=json.loads(Path('data/banks.json').read_text())[key]
    assert [(a['step'],a['bit'])for a in receipts]==[(a['step'],a['bit'])for a in base['trace']]
    assert [list(p) for p in w]==base['word']
    def batch(L,keys,vals):
        L.extend(['read results = ['+','.join(keys)+']',f'prove force({[0]*len(vals)},0,other(results,{vals}),0)'])
    finish=[f'compare({h},p{j})'for h in current for j in range(n)]
    final=[B(F,v,1<<j)for v in start for j in range(n)]
    batch(L,[f'v{i}'for i in range(len(bits))]+finish,bits+final)
    L+=['endrow = ['+','.join(current)+']']
    v=verify(save('Active'+key,L))['values']
    # In the graph signature the model already supplies the ordered entry table.
    # Check its whole transition tape separately from profile acquisition.
    G+=['read entry = [compare(p0,p1)]','prove force(entry,1,entry,1)']
    g=verify(save('Graph'+key,G))['values']
    M=pos;A=list(start)
    for t,(i,j) in enumerate(w):
        if B(F,A[i],A[j]):A[j]^=A[i]
        assert v[f'z{t}']['answers']==[B(F,A[j],1<<l) for l in range(n)]
        M=move(M,i,j)
        assert gram(F,A)==tuple(g[f'g{t}']['adjacency'])==M
    assert M==pos and list(start)==A
    print(key,'actual feedback launches',len(bits),'logical turns',len(w),'recomputed prefix turns',sum(a['step'] for a in receipts))
    return receipts

def plane():
    L=model('Phase',(2,1))+['c = produce(p0,p1)','v = [p0,p1]','s = braid(v,[0])','t = braid(s,[0])',
        'case three = [v,s,t]','read internal = [compare(p0,p1),compare(c,p0),compare(p1,c)]',
        'read against = [compare(p0,p0),compare(p0,c),compare(p0,p1)]',
        'prove compile(three,internal,[braid([0])],1)',
        'prove reversible(three,internal,internal,[braid([0])])',
        'refute covers(internal,against)','prove force(internal,1,against,"free")',
        'prove compile(three,against,[braid([0])],3)']
    verify(save('Phase',L))
    L=model('Weak',(2,1,8,4))+['case all = ['+','.join(expr(i)for i in range(16))+']',
        'read tap = compare(p0,all)','read opposite = compare(p1,all)','read outside = compare(p2,all)',
        'read both = '+str([i%4 for i in range(16)]),'read truth = '+str([B((2,1,8,4),1,i)^B((2,1,8,4),2,i)for i in range(16)])]
    acts='[turn(p0),turn(p1),turn(p2),turn(p3)]'
    L+=[f'prove compile(all,tap,{acts},4)',f'prove reversible(all,both,tap,{acts})',
        'refute covers(both,outside)','prove force(both,0,outside,"free")','refute derive([tap],opposite)','prove derive([tap,opposite],truth)']
    assert verify(save('Weak',L))['judgments'][0]['evidence']['class_of']==[i%4 for i in range(16)]
    # Alias test with two distinct role IDs sharing all comparison answers.
    L=model('PortAlias',(4,4,3))+['h = line(p0,p1)','read equalrows = [compare(p0,p2),compare(p1,p2)]','prove force(equalrows,1,equalrows,1)']
    verify(save('PortAlias',L))
    raw='\n'.join(L).replace('line(p0,p1)','line(p0,p0)').encode()+b'\n'
    tmp.write_bytes(raw)
    p=subprocess.run([os.environ['B'],'run',str(tmp)],capture_output=True)
    assert p.returncode!=0 and b'line' in (p.stderr+p.stdout).lower(),(p.stderr,p.stdout[:200])
    print('alias denied exit',p.returncode,(p.stderr or p.stdout).decode()[:120].strip())

def small():
    total=0
    for n in range(2,5):
        for m in range(1<<math.comb(n,2)):
            M=masked(n,m);L=model('Exhaustive',M)
            for i,j in permutations(range(n),2):
                L.append(f'g{i}x{j} = turn(p{i},p{j},compare)')
                L.append(f'z{i}x{j} = turn(p{i},p{j})')
            out=execute(('\n'.join(L)+'\n').encode())['values']
            for i,j in permutations(range(n),2):
                T=move(M,i,j)
                assert list(T)==out[f'g{i}x{j}']['adjacency']
                a=(1<<j)^((1<<i)*bit(M,i,j))
                assert out[f'z{i}x{j}']['answers']==[B(M,a,1<<h)for h in range(n)]
                total+=1
    print('exhaustive graph/profile directed steps at n=2,3,4',total)
def tail():
    for n in (3,4,5,6,7,8):
        w=[(i,1)for i in range(2,n-1)]+[(1,0),(n-1,0)]
        for m in [n,n-1]:
            M=chain(n,list(range(m)));L=model('Tail',M);cur=['p'+str(i)for i in range(n)]
            for k,(i,j) in enumerate(w):
                L.append(f't{k} = turn({cur[i]},{cur[j]})');cur[j]=f't{k}'
            L+=['read seen = [compare('+cur[0]+','+cur[1]+')]','prove force([0],0,seen,'+str(int(m!=n))+')']
            if n in (3,8):verify(save('Tail'+str(n)+('Full'if m==n else 'Cut'),L))
            else:execute(('\n'.join(L)+'\n').encode())
    print('tail depth 2..7 reached')
if __name__=='__main__':
    import numpy as np
    cert={}
    with tempfile.TemporaryDirectory() as td:
        tmp=Path(td)/'Test.obl'
        plane();small();tail()
        test=verify(save('Lineage',Path('Lineage.obl').read_text().splitlines()))['values']
        assert test['incoming']==test['local']==test['once']==[1,1] and test['twice']==[1,0]
        assert test['odd']==test['even']
        M=chain(3,[0,1,2]);N=chain(3,[1,0,2])
        assert all(tap(move(M,i,j))==tap(move(N,i,j)) for i,j in permutations(range(3),2))
        assert [tap(cross(m,[(1,0),(2,0)])) for m in [N,M]]==test['twice']
        print('Lineage equal returns and all one-turn answers agree, two-turn answer splits')
        main=json.loads(Path('data/banks.json').read_text())
        fixed={k:compileBank(k,V)for k,V in BANKS.items()}
        launches={k:runControlled(k,V,main[k]['order']) for k,V in BANKS.items()}
    write('native',dict(cert=cert,fixed=fixed,launches=launches))
    print('native files',len(cert),'judgments individually reversed',sum(x['reversed']for x in cert.values()))

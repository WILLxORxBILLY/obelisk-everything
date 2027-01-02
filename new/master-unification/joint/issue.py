"""Derive occurrence and audit panels on native comparison banks."""
from pathlib import Path
exec(Path('../reset/native.py').read_text().split('pin8=')[0])
def read(p):return json.loads(Path('../selection/data/'+p+'.json').read_text())
def col(n,L):return f'read {n} = '+line(map(int,L))+'\n'
def sx(xs):return functools.reduce(lambda a,b:f'other({a},{b})',xs)
def times(xs):return functools.reduce(lambda a,b:f'change({a},{b})',xs)
def span(xs):
    r=[0]
    for g in xs:r += [a^g for a in r]
    return r
def basis(xs):
    out=[]
    for g in xs:
        if g not in span(out):out.append(g)
    return out
def recode(rows):return sum(np.array(u,dtype=int)<<i for i,u in enumerate(rows))
def actor(g):return ('h' if g.bit_count()>1 else 'p')+str(g)
charts={}
for k in 'EU':
    stock=test('Original'+k,Path('../selection/data/Closure'+k+'.obl').read_text())
    o=read('stock'+k);A=np.arange(256)
    B=((A[:,None]>>np.arange(8))&1)@np.array(o['rows'])%2
    S=[g for g in range(1,256) if 'm'+str(g) in stock]
    assert S==o['charged'] and all(np.array_equal(stock['m'+str(g)],B[g]) for g in S)
    reissue=test('Loop'+k,Path('../selection/data/Loop'+k+'.obl').read_text())
    assert reissue['endbit']==[0,1]*4
    old=test('Previous'+k,Path('../selection/data/Cells'+k+'.obl').read_text())
    q=np.array(old['q'])
    assert np.flatnonzero(q).tolist()==S
    assert np.array_equal(q[np.bitwise_xor.outer(A,A)],q[:,None]^q^B)
    E=span(read('privacy')['E']['axes'])
    V=span(read('privacy')[k]['axes'])
    phi=[V[E.index(i)] for i in range(256)]
    assert np.array_equal(q[phi],read('privacy')['E']['q'])
    u0,probe=phi[102],phi[255]
    path=[phi[i] for i in [53,162,83,196,39]]
    assert all(i in S for i in path)
    base=Path('../selection/data/Cells'+k+'.obl').read_text().split('prove force(u0')[0]
    src=base;cur=f'p{u0}';steps=[]
    for h in range(1,6):
        for i,g in enumerate(path):
            n=f'j{h}p{i}';src+=f'{n} = turn({actor(g)},{cur})\n';cur=n
        steps.append(cur)
    for j in range(2):
        src+=f'extra{j} = turn({actor(path[-1])},'+(steps[0] if j==0 else 'extra0')+')\n'
    src+='case trips = ['+','.join([steps[0],steps[2],steps[4],'extra1'])+']\n'
    src+=f'read actual = compare(p{probe},trips)\n'+col('triple',[0,1,0,0])+col('single',[1,0,0,0])
    src+='prove covers(actual,triple)\nprove covers(actual,single)\nprove force(actual,0,single,"free")\nprove derive([actual],triple)\n'
    src+='case offered = ['+steps[0]+','+steps[2]+']\n'+col('truth',[0,1])
    src+=f'read marker = compare(p{probe},offered)\nprove derive([marker],truth)\n'
    z,t=panel('Packet'+k,src)
    packet=[z[n]['coord'] for n in steps]
    assert packet==[phi[i] for i in [65,241,214,102,65]] and z['extra1']['coord']==packet[0]
    assert z['marker']==[0,1] and t[1]['evidence']['collision']==[0,2]
    print(k,'packet',path,'input',u0,'probe',probe,'grades',packet,'extra pair',z['extra1']['coord'])
    frames=json.loads(Path('../matching/data/spread.json').read_text())['panels'][k]
    src=base+col('one',[1]*256);names=[]
    for j,F in enumerate(frames):
        bs=basis(F)
        assert sorted(span(bs))==[0]+sorted(F)
        fs=[f'd{j}x{i}' for i in range(4)]
        for g,c in zip(bs,fs):src+=f'read {c} = compare(p{g},bank)\n'
        src+=f'read null{j} = '+times(f'other(one,{a})' for a in fs)+'\n'
        names.append('null'+str(j))
    for j in range(9):src+='prove covers('+line(names[:j]+names[j+1:])+',q)\n'
    src+='prove covers('+line(names)+',q)\nprove derive('+line(names)+',q)\n'
    src+='read missed = '+times(f'other(one,{a})' for a in names)+'\n'
    src+='prove force(missed,1,q,1)\nprove force(missed,0,q,0)\n'
    z,t=panel('Null'+k,src)
    assert [j['satisfied'] for j in t]==[False]*9+[True]*4
    twins=[j['evidence']['collision'] for j in t[:9]]
    assert np.array_equal(z['missed'],q)
    null=np.array([z[n] for n in names])
    for j,F in enumerate(frames):assert np.flatnonzero(null[j]).tolist()==[0]+sorted(F)
    print(k,'all nine first twins',twins)
    U,V=read('privacy')[k]['axes'][4:],read('privacy')[k]['axes'][:4]
    C=[x^y for x,y in zip(U,V)]
    pr=base+col('one',[1]*256)
    for i,c in enumerate(C):
        pr+=f'read c{i} = compare({actor(c)},bank)\nread x{i} = other(c{i},one)\n'
    assert all(g in S for g in C)
    pr+='read recomputed = '+sx(f'change(x{i},v{i})' for i in range(4))+'\n'
    pr+='read difference = other(q,recomputed)\nprove force(one,1,difference,0)\n'
    menu=[]
    for mask in range(8):
        names=[]
        for i in range(3):
            s=[f'v{i+1}']+[g for h,g in enumerate([f'x{i}',f'v{i}',f'change(x{i},v{i})']) if mask>>h&1]
            n=f'r{mask}p{i}';names.append(n);pr+='read '+n+' = '+sx(s)+'\n'
        pr+='prove covers('+line(names)+',q)\n'
        menu.append(names)
    z,t=panel('Rules'+k,pr)
    assert z['q']==z['recomputed'] and all(not i['satisfied'] for i in t[1:])
    bank=[recode(z[l] for l in a) for a in menu]
    hist=[[np.bincount(w[q==j],minlength=8).tolist() for j in range(2)] for w in bank]
    good=[i for i,(a,b) in enumerate(hist) if a==[17]*8 and b==[15]*8]
    assert good==[5,6,7]
    rule=good[0];W=bank[rule]
    print(k,'conditional counts',good,'control',hist[0][0], 'first pass',hist[rule][0])
    src=pr.split('prove force(one')[0]
    for i in range(3):src+=f'read holdout{i} = other(v{i+1},other(x{i},change(x{i},v{i})))\n'
    src+='read holdout = '+sx(['holdout0','holdout1','holdout2'])+'\n'
    pivots=['x0','x1','x2','v0','v1','v2','v3']
    for i in range(7):src+='prove covers('+line(pivots[:i]+pivots[i+1:])+',holdout)\n'
    src+='prove covers('+line(pivots)+',holdout)\n'
    space=span(C[:3]+V)
    charged=basis([g for g in S if g in space])
    assert len(charged)==7
    for j,g in enumerate(charged):src+=f'read lin{j} = compare({actor(g)},bank)\n'
    for j in range(3):src+='prove covers('+line('lin'+str(h) for h in range(7))+f',holdout{j})\n'
    pre=recode(z['x'+str(i)] for i in range(3));commands=[]
    for i in range(3):
        names=[]
        for b in (0,1):
            a=V[i+1]^(b*V[i])
            p=next(j for j,c in enumerate(C[:3]) if not B[a,c])
            g=a^C[p]
            assert g in S and q[a]==0
            commands.append([g,p])
            name=f'r{i}b{b}';names.append(name)
            src+=f'read query{i}b{b} = compare({actor(g)},bank)\nread {name} = other(query{i}b{b},c{p})\n'
        src+=f'read choose{i} = other({names[0]},change(x{i},other({names[0]},{names[1]})))\n'
        src+=f'read ans{i} = other(choose{i},x{i})\nread err{i} = other(ans{i},holdout{i})\n'
        src+=f'prove force(one,1,err{i},0)\n'
    src+='prove covers([ans0,ans1,ans2],holdout)\nprove derive([ans0,ans1,ans2],holdout)\n'
    z,t=panel('Acquire'+k,src)
    assert [j['satisfied'] for j in t]==[False]*7+[True]*9
    assert np.array_equal(recode(z['ans'+str(i)] for i in range(3)),W)
    assert sorted(Counter(zip(pre,W)).values())==[4]*64
    assert sorted(Counter(zip(recode(z['lin'+str(i)] for i in range(7)),W)).values())==[2]*128
    print(k,'first three charged',C[:3],'adaptive recipe',commands,'fixed',charged,'least deletions',[u['evidence']['collision'] for u in t[:7]])
    charts[k]=dict(packet=[u0,path,probe,packet],nullTwins=twins,axes=U+V,C=C[:3],adaptive=commands,fixed=charged,hist=hist,W=W.tolist(),q=q.tolist(),pre=pre.tolist())
I=np.arange(32);T=I%2;J=(I//2)%4;X=I//8
src='model Match { case 32 }\n'+col('occurs',T)+col('j0',J%2)+col('j1',J//2)+col('x0',X%2)+col('x1',X//2)
src+='''read retained = change(j0,j1)
read fault = change(x0,x1)
read coupled = other(occurs,retained)
read independent = other(occurs,fault)
prove covers(coupled,occurs)
prove covers(retained,occurs)
prove covers([independent,retained],occurs)
prove covers([coupled,retained],occurs)
prove derive([coupled,retained],occurs)
prove force([coupled,retained],3,occurs,1)
prove force([independent,retained],3,occurs,"free")
'''
z,t=panel('Match',src)
assert [j['satisfied'] for j in t]==[False]*3+[True]*4
print('missing-joint collisions',[j['evidence']['collision'] for j in t[:3]])
print('native judgments including reissues',sum(v[0] for n,v in receipts.items() if not n.endswith('-opposite')))
save('charts',charts)
save('receipts',receipts)

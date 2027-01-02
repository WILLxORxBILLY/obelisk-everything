G='/tmp/claude-0/s/503938981348/scratchpad/work/ground/'; K=G+'keep350/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:90]); return s.replace(a,b)
# ---- step 354
d=open(G+'p354/draw.py').read(); b=d[d.index("s=4; pts="):].replace("print('seed',seed,'; part","out.append(('part")
b=d[d.index('s=4; pts='):]; b=b[:b.index("S=1<<19")]; c=d[d.index("S=1<<19"):]
c=r(c,"print('seed',seed,'; part of the things of depth 3 that are a link between two things that each mean one point; then the same among the parts of depth 3 of things of depth 4, 5, 6, 8, 12:',[(a,float('%.3g'%b)) for a,b in rows],round(time.time()-t0,1),flush=True)","res=[[b for _,b in rows]]")
i=c.index("    print('  depth',n,"); c=c[:i]+"    res.append([n,pe,pf,np.abs(g[:,~E_]).mean(),pred[~E_].mean(),np.abs(g[:,E_]).mean(),pred[E_].mean(),g.sum()/max(np.abs(g).sum(),1)])\nreturn res\n"
ind=lambda t:''.join('    '+x+'\n' if x.strip() else '' for x in t.split('\n'))
open(K+'RoundLinkScan.py','w').write('''"""A start with room where rings go round links (CHAIN step 354). Alone. Agent-written, Jan 1, 2027.
The start: the points of Ellis's net of cut cubes (each cube cut in five cells), closed, side 4, 64 points. Two are other if they are next to each other. A point with an even sum has 18 neighbours, one with an odd sum 6. A link along an edge has four places round it, a link across a face six.
1. Made things that mean one point, exactly, to depth 2; the number of things of each depth; and the rings at a link by depth from the law of step 330, with links of depth 3.
2. That law takes all things of one depth to be held alike. Is a link between two things that each mean one point held as often as others? Its part among all things of depth 3, and among the parts of depth 3 of things of depth 4 to 12 by lot.
3. Whole pasts by lot: 600 things for each depth from 9 to 12, links of depth 1. How often a start link is held, how often a link has a ring with one twin on every link, and the same worked out from the first: one twin alone with 2 p (1 - p). Things are drawn evenly: depth 3 from the full list of depth 0 to 2, then both makers from the depth just before. Fixed seeds."""
import sys, math, numpy as np
from multiprocessing import Pool
def start():
'''+ind(b)+'''    return locals()
def lot(seed):
    globals().update(start()); rng=np.random.default_rng(seed); globals().update(rng=rng)
'''+ind(c).replace("    def draw(ma,ar,need):","    def draw(ma,ar,need):")+'''def exact():
    g=start(); m,M1,M2,A0,n1,V,one,oth,ev=[g[k] for k in ('mean','M1','M2','A0','n1','V','one','oth','ev')]; single=[int((m[V:]==one<<np.uint64(p)).sum()) for p in range(V)]; u,cu=np.unique(m,return_counts=True); new=np.zeros(len(u)); w=np.searchsorted(u,m[n1:]); np.add.at(new,w,1.); al=cu.astype(float); ar=g['around'](u); tot=0.
    for i in range(0,len(u),1000): o=oth(ar[i:i+1000,None],u[None,:]); tot+=float(al[i:i+1000]@o@al-(al-new)[i:i+1000]@o@(al-new))
    e=next(p for p in range(V) if ev[p]); d=next(p for p in range(V) if not ev[p]); T=(1+single[e],1+single[d]); N3=tot; out=[]
    for n in range(28,37): x=2.**(n-3)/N3; q=2*(1-math.exp(-x))*math.exp(-x); out.append((n,float('%.2g'%(T[0]**4*q**4)),float('%.2g'%(T[0]**4*T[1]**2*q**6))))
    return (n1-V)/V,(len(m)-n1)/V,single[e],single[d],N3/V,out
if __name__=='__main__':
    with Pool(4) as P:
        x=P.apply_async(exact); o=P.map(lot,[354,355,356,357]); a=x.get()
    print('1. things for each point of depth 1:',a[0],', depth 2:',a[1],', depth 3: %.3g'%a[4],'; of depth 2 that mean one point: even',a[2],', odd',a[3]); print('   (depth of the past, rings at an edge link, rings at a face link)',a[5])
    m=np.mean([x[0] for x in o],0); print('2. links between two things that each mean one point, in 10,000 things of depth 3: in the full list, by lot',round(m[0]*1e4,2),'; among the parts of things of depth 4, 5, 6, 8, 12:',[round(v*1e4,2) for v in m[1:]])
    print('3. (depth, start link held: edge, face; ring of single twins: edge, worked out, face, worked out; mean sign)')
    for k in range(1,5): print('  ',[round(float(v),4) for v in np.mean([x[k] for x in o],0)])
''')
# ---- step 358
n3=open(G+'p358/net.py').read(); n4=open(G+'p358/net4.py').read(); sg=open(G+'p358/signs.py').read()
core=n3[n3.index('def cubes5(s):'):n3.index("if __name__=='__main__':")]
core=core.replace("itertools.product(range(s),repeat=3)","itertools.product(*map(range,s))").replace("w=lambda p:tuple(int(x)%s for x in p)","w=lambda p:tuple(int(x)%k for x,k in zip(p,s))")
four=n4[n4.index('def run(d,s,jit,seed=1):'):n4.index("if __name__=='__main__':")]; j=four.index("        ps=sorted(ps);"); k=four.index("        q=ps[0]; sh="); four=four[:j]+"        ps=sorted(ps)\n"+four[k:]
s2=sg[sg.index('t0=time.time(); s=4;'):]; s2=r(s2,"t0=time.time(); s=4; T=cubes5(s)","s=(4,4,4); T=cubes5(s)"); s2=r(s2,"w=lambda p:tuple(int(x)%s for x in p)","w=lambda p:tuple(int(x)%k for x,k in zip(p,s))"); s2=r(s2,"print('links',E,'rings',len(kinds),'lengths',sorted({(round(ell[e],2),len(ring[e])) for e in range(E)}))\n","\n"); s2=r(s2,"print(draws,'draws',N,'pieces',round(time.time()-t0,1))\n","print('  ',draws,'draws,',N,'pieces at each of',len(kinds),'rings')\n"); s2=r(s2,"print(name,'news:","print('  ',name,'news:")
open(K+'BendNewsScan.py','w').write('''"""The bend is the news (CHAIN step 358). Alone. Agent-written, Jan 1, 2027.
1. Closed flat nets in three directions. M: what the gap at each link does when the length of each link changes, a little. Is M the same when turned (symmetric)? Which changes of lengths does no gap notice? Compared with the moves of single points and the even stretches of the whole. Nets: Ellis's net of cut cubes with 64 and 96 places, cubes cut in six, and both with all points moved by lot.
2. Free ring signs on Ellis's net: a sign for each link and each of 200 pieces, each way once. The gap at a link is the count of the signs of its ring; links with the same ring share it. Told is a news: the sum of a pattern times the counts. The mean of the counts for one unit of news (from the mean products, 30,000 draws), against the pattern, and the part of it that comes from no lengths. Once for a balanced pattern, once for news of one link alone.
3. The same question in four directions. Gaps stand on triangles there. G: gaps by lengths, A: areas by lengths, H = A turned times G. News is told as the work that it does when lengths change. Balanced news: does the free mean come from lengths, and are there lengths that answer it? Fixed seeds."""
import sys, math, itertools, numpy as np
from multiprocessing import Pool
'''+core+four+'''def nets(a):
    name,f,s,j=a; V,R,ell,gap,M,D=net(globals()[f](s),s,j,5); rk=lambda A:np.linalg.matrix_rank(A,tol=1e-6*np.linalg.norm(A,2)); return name,'places',len(V),'links',len(R),'; largest gap below 1e-13:',bool(abs(gap).max()<1e-13),'; M turned is M, to 1e-8:',bool(abs(M-M.T).max()<1e-8*abs(M).max()),'; rank of M',int(rk(M)),'; moves and stretches',int(rk(D)),'; no gap notices them, to 1e-8:',bool(abs(M@D).max()<1e-8*abs(M).max()),'; the two make up all links:',bool(rk(M)+rk(D)==len(R))
def signs():
'''+''.join('    '+x+'\n' if x.strip() else '' for x in s2.split('\n'))+'''def directions(a):
    d,s,j=a; V,R,E,F,ell,gap,Gm,Am,H,D,rk=run(d,s,j); u,sv,_=np.linalg.svd(Gm,full_matrices=False); L=u[:,sv>1e-6*sv[0]]; rng=np.random.default_rng(2); tau=rng.normal(size=len(E)); uu,ss,_=np.linalg.svd(D,full_matrices=False); uu=uu[:,ss>1e-9*ss[0]]; tau-=uu@(uu.T@tau)
    free=Am@np.linalg.lstsq(Am.T@Am,tau,rcond=1e-9)[0]; out=np.linalg.norm(free-L@(L.T@free))/np.linalg.norm(free); geo=np.linalg.lstsq(H,tau,rcond=1e-9)[0]; err=np.linalg.norm(H@geo-tau)/np.linalg.norm(tau)
    return d,'directions,','points moved' if j else 'even net','; points',len(V),'links',len(E),'places for gaps',len(F),'; H turned is H, to 1e-8:',bool(abs(H-H.T).max()<1e-8*abs(H).max()),'; rank of H',int(rk(H)),'moves and stretches',int(rk(D)),'; part of the free mean that comes from no lengths',abs(round(float(out),3)),'; lengths answer the news:',bool(err<1e-6)
if __name__=='__main__':
    with Pool(4) as P:
        a=P.map_async(nets,[('five cells a cube','cubes5',(4,4,4),0),('five cells a cube','cubes5',(4,4,6),0),('five cells a cube, points moved','cubes5',(4,4,4),.06),('six cells a cube','cubes6',(3,3,3),0),('six cells a cube, points moved','cubes6',(4,4,4),.06)],1); b=P.map_async(directions,[(3,3,0),(3,3,.06),(4,3,0),(4,3,.04)],1); a,b=a.get(),b.get()
    print('1. gaps by lengths')
    for x in a: print('  ',*x)
    print('2. free ring signs'); signs(); print('3. three and four directions')
    for x in b: print('  ',*x)
''')
# ---- native check for step 354
P=['p','q','c1','c2','c3','c4']; pair={('p','q')}|{(x,c) for x in 'pq' for c in P[2:]}|{('c1','c2'),('c2','c3'),('c3','c4'),('c1','c4')}; o=lambda a,b:int((a,b) in pair or (b,a) in pair)
L=['# Step 354. Points of a net as start things, other if next to each other. The link of p and q has four places round it: each is other to both ends, and to the next and the one before. Round another link at p stand other places. And made things can mean one point.','model Round {\n  port ['+', '.join(P)+']\n  compare = '+str([[o(a,b) for b in P] for a in P])+'\n}','case all = ['+', '.join(P)+']','case ends = [p, q]','case ring = [c1, c2, c3, c4]','case next = [p, c1]','zero = other(p, p)','read none = compare(zero, all)']; n=0
def val(x,case,names,why,of=None):
    global n; n+=1; w=[o(of or x,b) for b in names]; L.extend([f'# {why}',f'read r{n} = compare({x}, {case})',f'read w{n} = {w}',f'prove force(r{n}, 1, w{n}, 1)',f'prove force(w{n}, 1, r{n}, 1)'])
def zero(x,why):
    global n; n+=1; L.extend([f'# {why}',f'read r{n} = compare({x}, all)',f'prove force(none, 0, r{n}, 0)'])
for c in P[2:]: val(c,'ends',['p','q'],f'{c} is other to both ends'); val(c,'ring',P[2:],f'{c} is other to the one before and the next, and silent to the one across')
val('c3','next',['p','c1'],'c3 is other to p and silent to c1: it does not stand round the link of p and c1'); val('q','next',['p','c1'],'q does')
for a,b in (('p','q'),('c1','c2'),('c2','q')): zero(f'other(turn(turn({a}, {b}), {b}), {a})',f'[[{a}, {b}], {b}] means {a}')
L.append('m1 = turn(turn(c1, c2), c2)'); val('m1','ends',['p','q'],'so a made thing can stand in the ring in place of c1: other to both ends',of='c1')
open(K+'obl/s354_round_a_link.obl','w').write('\n'.join(L)+'\n')

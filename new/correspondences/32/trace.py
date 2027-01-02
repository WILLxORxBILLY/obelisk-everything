"""Materialize entire executions one productive write at a time, including all relay tags."""
import runpy,contextlib,io
d=runpy.run_path('ring.py');globals().update({k:v for k,v in d.items()if not k.startswith('_')})
with contextlib.redirect_stdout(io.StringIO()):sites={b:compile_site(b) for b in (True,False)}
arcs={b:{}for b in sites}
for b,(tags,arms,bit)in sites.items():
    for a,r,k,v,u in arms:arcs[b].setdefault(a,[]).append((r,k,v,u))
# Each character represents one write. Lane letters encode G,Z,F at each of nine lanes.
alphabet='abcdefghijklmnopqrstuvwxyz!'
def trace(idx,mode='full',rounds=2,rev=False):
    f=frames[idx]
    state=[start]*3
    Ls=[(0,0,0)]*9; tape=[];cuts=[];used={}
    for lap in range(rounds):
        for i,p in enumerate(f):
            b=i==0;tags,_,bit=sites[b]
            assert [k for k in range(3)if (state[k][0]==state[k-1][0])==(k==0)]==[i]
            j=next(j for j in (range(2,-1,-1)if rev else range(3))if pair(8<<j,p))
            def advance(lanes,goal):
                for t in lanes:
                    h=pair(8<<t,p);k=i*3+t
                    r=int(t in tags[state[i]][1])
                    for _ in range(12):
                        if Ls[k]==goal(h):break
                        A=dict(edges(Ls[k],r,h))
                        # allow the last closing write to wait until next request
                        possible='GZF' if r else 'ZFG'
                        a=next(a for a in possible if a in A)
                        Ls[k]=A[a];tape.append(alphabet[k*3+'GZF'.index(a)])
                        if a=='Z'and Ls[k][1]:used[k]=len(tape)
                    assert Ls[k]==goal(h)
            rail=[];epoch=[]
            while True:
                s=state[i];ph,t,l,m,x=s
                if t=='seek':
                    which=sorted(tags[s][1]) if mode=='full' else [j]
                    advance(which,lambda h:(2,h,h*2))
                if t=='close':
                    which=range(3) if mode=='full' else [j]
                    advance(which,lambda h:(0,0,0) if mode=='full' else (3,0,0))
                outs=[]
                for r,k,v,u in arcs[b][s]:
                    if k[0]=='prev':
                        w=(state[i-1][0],state[i-1][3])
                    elif k[0]=='flag':
                        w=Ls[i*3+k[1]][2]
                    else:
                        assert l==j and Ls[i*3+j][1]==1
                        w=p
                    if bit(s,k,w)==v and (t!='seek'or u[2]==j):outs.append((r,v,u))
                assert len(outs)==1
                r,v,u=outs[0]
                if t=='read':
                    rail.append(v);epoch.append(used[i*3+j])
                event={'idle':'I','copy':'PQ'[v],'seek':str(j),'read':'LH'[v],'close':'D'}[t]
                tape+= [event,'E' if t=='close'else '.']
                state[i]=u
                if t=='close':break
            assert tuple(rail)==word(p,j)and len(set(epoch))==1
            assert epoch[0]>(cuts[-1]if cuts else 0)
        cuts.append(len(tape))
        assert int(state[2][3]==7)==T[idx]
        excess=4*6+6*(sum((p&7).bit_count()for p in f)-3)
        assert len(tape)==84*(lap+1)+(excess if mode=='full'else -3)
    return ''.join(tape),cuts
if __name__=='__main__':
    C=Counter()
    for k,mode,r in product(range(28),['full','fast'],[False,True]):
        seq,c=trace(k,mode,6,r)
        C[c[0]]+=1
        assert c==[c[0]+84*t for t in range(6)]
    print('112 six-lap executions, productive writes to first output',sorted(C.items()))
    print('frame 22 first two publications',trace(22)[1],trace(22,'fast')[1])

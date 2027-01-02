"""Flatten the error-preserving packet and context onto actual E/U root actors."""
from packet import *
from sign import step,signed_gate
def reverse(w):return [(u,t,not b) for u,t,b in reversed(w)]
def fixed(tag,q):return -1-live.chart_roots(tag).index(q)
def gate(tag,name,x,y,t):
    return [(u if u<0 else (x,y)[u],t,b) for u,b in signed_gate(tag,name)]
def runnet(tag,g,targets,inp,dest,base):
    loc=[-1,-2]+list(inp)
    forward=[];middle=[]
    for op,u,v in g.nodes:
        z=base+len(loc)-2-len(inp)
        forward+=gate(tag,op,loc[u],loc[v],z)
        loc.append(z)
    for d,j in zip(dest,targets,strict=True):middle+=gate(tag,'CNOT',loc[j],None,d)
    return forward+middle+reverse(forward)
def bridge():
    # Selector synthesized from the cheapest common two-rail solution.
    plans=json.loads((here/'context/routes.json').read_text())
    assert len(plans)==2
    masks=[[row['mode'] for row in plans[k]] for k in 'EU']
    assert masks[0]==masks[1]
    # Restrict execution to the six nonreserved context labels. Find the cheapest
    # total Boolean extension on the two unused codes.
    trials=[]
    for p in range(4):
        a0=masks[0]+a.bits(p,2)
        g=Net(15);u,s=correction(g,list(range(2,17)))
        for b in u[8:]:
            a0=[mux(g,b,x,y) for x,y in zip(a0[::2],a0[1::2])]
        g,o=shrink(g,a0)
        trials.append((sum(netstats(g)),p,g,o))
    _,p,g,o=min(trials)
    for w in range(32768):
        z=unerr(w)>>8
        if z<6:assert evalnet(15,g,[w],o)==[masks[0][z]]
    return g,o
def tape(g,outputs,tag,selector):
    h,pruned=shrink(g,outputs[:15])
    r=range(15);t=range(15,30);answer=range(30,94)
    base=94
    write=runnet(tag,g,outputs,r,list(t)+list(answer),base)
    clear=runnet(tag,h,pruned,t,r,base)
    swap=[q for x,y in zip(r,t) for u,v in [(x,y),(y,x),(x,y)] for q in gate(tag,'CNOT',u,None,v)]
    n=base+len(g.nodes);w=n;y=n+1
    c=json.loads((here/'context/setup.json').read_text())[tag]
    mode=runnet(tag,*selector,r,[y],base)
    cfg=[w,y]
    setup=[(cfg[1-j] if actor==0 else fixed(tag,actor),cfg[j],False) for j,actor in c['ops']]
    act=[(cfg[j],n+2+k,False) for j in c['order'] for k in range(3)]
    cuts=[write,clear,swap,mode,setup,act]
    moves=sum(cuts,[])
    assert all(t!=u and 0<=t<n+5 and -8<=u<n+5 for u,t,_ in moves)
    counts=[len(w) for w in cuts]
    tab=[n+5,c['root'],c['flip'],*counts]
    blob=struct.pack('<9I',*tab)+b''.join(struct.pack('<hH',u,t|(int(b)<<15)) for u,t,b in moves)
    (a.out/('generated/program'+tag+'.bin')).write_bytes(blob)
    num=sum(t[2] for t in moves)
    print(tag,'turns by stage',counts,'total',len(moves),'inverse orientations',num,'fixed',sum(u<0 for u,v,d in moves),'slots',n+5,'bytes',len(blob))
    print(tag,'one-direction only label price forward',len(moves)+2*num,'roundtrip',4*len(moves))
    return tab,moves
def native_trace(tag,tab,moves,sample,reference):
    roots=live.chart_roots(tag)
    n,work,flip=tab[:3]
    i,reply,next_word,req=sample
    # Real initial grades for 15 received rails, scratch, work actor, polarity and three inputs.
    slots=[roots[b] for b in a.bits(i,15)]+[roots[0]]*(n-20)+[work,roots[flip]]+reference['grades']
    assert len(slots)==n
    initial=[(x,0) for x in slots];registers=initial.copy()
    lines=a.model(tag)
    def profile(x):return 'p'+str(roots.index(x)) if x in roots else a.expr(tag,x)
    names=[profile(x) for x in slots]
    for j,v in enumerate(names):lines.append(f'z{j} = {v}');names[j]='z'+str(j)
    watch=[]
    for st,ops in enumerate((moves,reverse(moves))):
        for actor,dest,inv in ops:
            term='p'+str(-actor-1) if actor<0 else names[actor]
            label=f'n{len(lines)}'
            lines.append(f'{label} = turn({term},{names[dest]})')
            names[dest]=label
            registers[dest]=step((roots[-actor-1],0) if actor<0 else registers[actor],registers[dest],inv)
        if st==0:
            assert registers[:15]==[(roots[b],0) for b in a.bits(next_word,15)]
            assert registers[30:94]==[(roots[b],0) for b in a.bits(reply,64)]
            assert registers[15:30]==initial[15:30] and registers[94:-5]==initial[94:-5]
            assert registers[-3:]==list(zip(reference['local'],reference['signs']))
        else:assert registers==initial
        lines.append(f'case boundary{st} = '+a.arr(names))
        for j in range(8):
            name=f'r{st}p{j}'
            lines.append(f'read {name} = compare(p{j},boundary{st})')
            watch.append((name,[pair(x,roots[j]) for x,s in registers]))
    lines+=['refute covers(other(r0p0,r0p0),r0p0)']
    obj=a.lang('Path'+tag,'\n'.join(lines))
    for name,v in watch:assert obj[name]==v
    print(tag,'native complete forward and back',len(moves)*2,'grade comparisons',n*16,'source bytes',sum(len(x)+1 for x in lines))
def main():
    labels,T=raw()
    g=Net(15);out=lift(g,list(range(2,17)),labels,T)
    m=bridge();print('bridge',netstats(m[0]))
    # First accepted push of the initial grade with a bad first data read.
    Y,K,f=live_data()
    start=enc(5,f)
    assert labels[start]==5
    t,y=T[start];req=t>>8
    assert req==5 and y>>47&1
    sample=(encode(start)^1,y,encode(t)^1,req)
    print('packet',start,t,'received reply outgoing context',sample)
    routes=json.loads((here/'context/routes.json').read_text())
    for tag in 'EU':
        tab,moves=tape(g,out,tag,m)
        native_trace(tag,tab,moves,sample,routes[tag][req])
    a.save('evidence/execute.json',a.native)
if __name__=='__main__':main()

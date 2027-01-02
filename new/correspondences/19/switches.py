"""A directed edge protocol. Compile a binary Turing table into local stationary contacts."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from embed import *
from collections import defaultdict
# Tags are (colour, stage, bit, port). A and B are private to a directed edge.
O=['O'+str(i) for i in range(5)]
vertices=['T',*O,'Y']
ack=['B'+str(i)for i in range(5)]
def tags(c):
    if c not in vertices:return [(c,t,0,0)for t in '0+1-']
    return [(c,t,b,i)for t in 'SIUVZMF'for b in range(1+(c=='T'))
        for i in range(5 if c=='T'and t not in 'SF'else 1)]
cats=vertices+ack+['A']
labels=sum(map(tags,cats),[])
ID={x:i for i,x in enumerate(labels)}
def coef(x,y):
    c,t,b,i=x;d,s,a,j=y
    if c==d:return x!=y
    if c in vertices and d in vertices:
        if not ((c=='T'and d in O)or(c in O and d=='Y')or(c=='Y'and d=='T')):return coef(y,x) if ('T' in (c,d)or 'Y' in (c,d))else 0
        return (s=='S'and t=='M'and(c!='T'or O[i]==d))or(s=='U'and t=='M')or s=='V'
    if c in ack and d in vertices:
        return (t=='0'and s=='U'or t=='1'and s=='V')and ack[j]==c
    if c=='A'and d in vertices:return t=='1'and s=='M'or t=='0'and s=='V'
    if c=='A'and d in ack:return (t,s)in [('0','1'),('1','0')]
    if c in ack and d in ack:return 0
    return coef(y,x)
G=[mask(j for j,y in enumerate(labels)if coef(x,y))for x in labels]
def place():
    pairs,rad=split(G);basis=[v for p in pairs for v in p]+rad
    host,_=split(comb(263))
    target=[x for p in host[:len(pairs)]for x in p]+[host[len(pairs)+i][0]for i in range(len(rad))]
    assert len(pairs)+len(rad)<len(host)
    _,A,F,H,d=bank()
    Q=[unit(i)|(v&(unit(i)-1))for i,v in enumerate(H)]
    q=lambda x:par(fold(Q[i]for i in bits(x))&x)
    def rawmask(t):return mask(raw(i)for i in bits(t))
    u,v=host[-1];spare=next(rawmask(t)for t in [u,v,u^v]if q(rawmask(t)))
    n,solve=span(basis);assert n==len(labels)
    E=[rawmask(lin(target,solve(unit(i))[1]))for i in range(n)]
    E=[x^(spare*(1-q(x)))for x in E]
    Y=[lin(A,x)for x in E];forms=[row(x,d)for x in Y]
    assert span(forms)[0]==n
    assert G==[mask(j for j,y in enumerate(Y)if par(y&f))for f in forms]
    assert all(q(x)for x in E)
    print('switch catalogue',n,'rank',2*len(pairs),'independent ambient profiles, all charge one')
    s=json.dumps(dict(labels=labels,gram=list(map(hex,G)),raw=list(map(hex,E)),physical=list(map(hex,Y))),separators=(',',':'))+'\n'
    file=Path('switches.json')
    if '--write'in sys.argv:file.write_text(s)
    assert file.read_text()==s
class Net:
    def __init__(self):
        self.state={};self.rules=defaultdict(list);self.watch=defaultdict(set)
        self.links={};self.count=0;self.tape={};self.trace=[]
    def node(self,c='T',bit=0):
        i=len(self.state);self.state[i]=ID[c,'S'if c in vertices else '0',bit,0];return i
    def add(self,i,x,y,w=None,g=1):
        c=labels[self.state[i]][0]
        u,v=ID[(c,*x)],ID[(c,*y)]
        self.rules[i].append((u,v,w,g))
        if w!=None:self.watch[w].add(i)
    def arc(self,i,o,j,p):
        assert (i,o)not in self.links
        self.links[i,o]=(j,p)
        c=labels[self.state[i]][0];d=labels[self.state[j]][0]
        B=self.node(ack[p]);A=self.node('A')
        for a,w,v in [(B,j,j),(A,B,B)]:
            for t,s,h in [('0','+',w),('+','1',None),('1','-',v),('-','0',None)]:
                self.add(a,(t,0,0),(s,0,0),h)
        for b in range(1+(c=='T')):self.add(i,('M',b,o),('S',b,0),A)
        for b in range(1+(d=='T')):
            for t,s,w,g in [('S','I',i,1),('I','U',None,1),('U','V',i,0),('V','Z',A,1)]:
                self.add(j,(t,b,0 if t=='S'else p),(s,b,p),w,g)
    def wires(self,table):
        used=set()
        for i,rows in table.items():
            for p,row in rows.items():
                for b,(a,o) in enumerate(row):
                    self.add(i,('Z',b,p),('F' if o is None else 'M',a,o or 0))
        for i,o,j,p in sorted({(i,o[0],o[1],o[2])for i,o in self.paths}):
            assert (j,p)not in used;used.add((j,p))
            x=self.node(O[o]);y=self.node('Y')
            for a in (x,y):self.add(a,('Z',0,0),('M',0,0))
            self.arc(i,o,x,0);self.arc(x,0,y,0);self.arc(y,0,j,p)
    def enabled(self,i):
        x=self.state[i]
        for u,v,w,g in self.rules[i]:
            if ((G[u]^G[v])>>x)&1 and (G[v if w==None else self.state[w]]>>x)&1==g:
                result=(1<<x)^(1<<u)^(1<<v)
                assert result.bit_count()==1 and x==u
                yield i,result.bit_length()-1
    def scan(self):
        return [(i,y)for i in self.state for i,y in self.enabled(i)]
    def start(self,i):
        self.state[i]=ID['T','M',0,0];self.pool=self.scan()
    def hop(self,full=False):
        seq=[]
        for k in range(14):
            (i,y),=self.pool
            if full:assert self.pool==self.scan()
            x=self.state[i];self.state[i]=y;self.count+=1
            seq.append(labels[y][1])
            self.pool=[a for j in self.watch[i]|{i}for a in self.enabled(j)]
        assert ''.join(seq)=='IU+1+1SV-0-0Z'+labels[y][1]
        return i,labels[y]
    def route(self):
        for k in range(3):i,y=self.hop()
        assert y[0]=='T' and y[1]in 'MF'
        return i,y
def both(o):return [(b,o)for b in (0,1)]
def build(machine,size,initial=()):
    # Each root has its own tape bit. Complete read/write routing trees.
    n=len(machine);h=max(1,(n-1).bit_length());m=1<<h
    net=Net();net.paths=[];tab=defaultdict(dict);idx={}
    def node(name):
        if name not in idx:idx[name]=net.node()
        return idx[name]
    def path(i,o,j,p):net.paths.append((i,(o,j,p)))
    start=net.node();dests=defaultdict(list);dests[0,0].append((start,0))
    for t in range(size):
        s=node((t,'s'));net.tape[t]=s
        tab[s]={0:[(0,0),(1,1)],1:[(0,2)]*2,2:[(1,2)]*2}
        R=lambda k:node((t,'r',k))
        W=lambda k:node((t,'w',k))
        L=lambda a:node((t,'l',a))
        path(R(1),0,s,0)
        for a in range(2):
            path(s,a,R(1),2+a);path(W(1),a,s,1+a)
        path(s,2,W(1),4)
        for k in range(1,m):
            for side in range(2):
                ch=2*k+side
                tab[R(k)][side]=[(side,0)]*2
                if ch<m:path(R(ch),0,R(k),side)
                tab[R(k)][2+side]=[(b,1+2*b+side)for b in range(2)]
                for a in range(2):
                    if ch<m:path(R(k),1+2*side+a,R(ch),2+a)
                    elif ch-m<n:path(R(k),1+2*side+a,L(2*(ch-m)+a),0)
        for k in range(1,2*m):
            tab[W(k)][4]=[(b,2+b)for b in range(2)]
            for side in range(2):
                ch=2*k+side
                if ch<2*m:
                    path(W(k),2+side,W(ch),4)
                    for a in range(2):path(W(ch),a,W(k),2*side+a)
                elif ch-2*m<2*n:path(W(k),2+side,L(ch-2*m),1)
                for a in range(2):tab[W(k)][2*side+a]=[(side,a)]*2
        for r in range(2*n):
            val,dr,target=machine[r//2][r%2]
            tab[L(r)][0]=both(0)
            path(L(r),0,W(m+r//2),2*(r%2)+val)
            tab[L(r)][1]=both(None if target==None else 1)
            if target!=None:dests[(t+dr)%size,target].append((L(r),1))
    for (t,q),src in dests.items():
        while len(src)>1:
            layer=[]
            for i in range(0,len(src),2):
                a=net.node();layer.append((a,0))
                for p,(v,o)in enumerate(src[i:i+2]):
                    path(v,o,a,p);tab[a][p]=both(0)
            src=layer
        path(*src[0],idx[t,'r',(m+q)//2],q%2)
    net.wires(tab)
    for t in initial:net.state[net.tape[t]]=ID['T','S',1,0]
    net.start(start)
    return net,{v:k for k,v in idx.items()}
def test(machine,size,limit,initial=()):
    net,index=build(machine,size,initial);h=q=0;tape=[int(i in initial)for i in range(size)];vis=[]
    for step in range(limit):
        tick=net.count;old=tape[h];v,d,n=machine[q][old]
        for _ in range(100):
            i,y=net.route()
            if i in index and index[i][1]=='l':break
        assert index[i]==(h,'l',2*q+old)and y[1:] ==('M',0,0)
        vis.append((h,q,old))
        for _ in range(100):
            j,Y=net.route()
            if j in index and index[j][1]=='l':break
        assert i==j and Y[1]==('F'if n==None else 'M')
        height=max(1,(len(machine)-1).bit_length())
        extra=net.count-tick-42*(4*height+6)
        assert extra%42==0 and 0<=extra<=42*(4*len(machine)).bit_length()
        tape[h]=v
        assert tape==[labels[net.state[k]][2] for k in net.tape.values()]
        assert net.pool==net.scan()
        if n==None:assert not net.pool;break
        q=n;h=(h+d)%size
    print(len(net.state),'roles',sum(map(len,net.rules.values())),'arms',net.count,'acts',len(vis),'steps',sum(tape),'ones', 'halt'if not net.pool else 'live')
    return vis,sum(tape)
if __name__=='__main__':
    place()
    # Both directions on an edge with adjacent idle contacts. Scan all arms at each act.
    net=Net();i=net.node();j=net.node();net.paths=[(i,(0,j,0)),(j,(0,i,0))]
    net.wires({i:{0:both(0)},j:{0:[(1,0),(0,0)]}});net.start(i)
    for _ in range(12):net.hop(True)
    print('PASS full rescan of 168 acts')
    vis,c=test([[(1,1,1),(1,-1,1)],[(1,-1,0),(1,1,None)]],9,20)
    print('two-state trace',vis);assert len(vis)==6 and c==4
    test([[(1,1,0),(0,-1,0)]],7,48)
    table=[[(1,1,1),(0,-1,2)],[(0,-1,0),(1,1,2)],[(1,1,0),(0,-1,1)]]
    a,_=test(table,11,64)
    b,_=test(table,11,64,[0])
    assert a[1]==(1,1,0)and b[1]==(10,2,0)
    print('same transition wiring, divergent branches',a[:4],b[:4])
    # Delete a required acknowledge arm. A perpetual supply of attempts does not cure the deadlock.
    net=Net();i=net.node();j=net.node();net.paths=[(i,(0,j,0))]
    net.wires({j:{0:both(None)}});net.start(i)
    for r in net.state:
        if labels[net.state[r]][0]=='A':net.rules[r]=[]
    for _ in range(4):
        (x,y),=net.scan();net.state[x]=y
    assert not net.scan()
    print('deleted acknowledgements stall at act 4')

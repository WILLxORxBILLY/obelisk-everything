"""Static F18 compiler. A negative destination ~t requests the inverse word."""
from pathlib import Path
from collections import Counter
from functools import lru_cache
import csv,struct,hashlib,re,heapq,json,sys
ROOT=Path(__file__).resolve().parent
DATA=ROOT/'evidence'
WORDS={'N':'x35x5x','X':'35x85yx5x85yx3','A':'3x5y585x5y385',
       'O':'xyx5x385x5y385','C':'x358x5x5x853x3','I':'3','K':'x35x5x3'}
OPS=['Load','Join','Split','Open','Zip','Unzip']
def slot(t):return t if t>=0 else ~t
def word(op):return WORDS[op[-1]][::1 if op[0]>=0 else -1]
def inv(w):return [(~t,*c) for t,*c in reversed(w)]
def bits(s):return 192 if s=='Interleaved' else 45
def module(s,op):return op
def shape(s,op):
    return {'Pack':(21,19),'Expand':(19,21),'Load':(27,45),'Open':(66,9),'Join':(111,45),'Split':(66,90),'Zip':(384,192),'Unzip':(192,384)}[op]
@lru_cache(maxsize=8)
def graph(s,op):
    # Inline the polynomial x+y+xy where it implements OR. Drop dead definitions.
    n,m=shape(s,op)
    p=ROOT/'native'/(module(s,op)+'.obl')
    rows=p.read_text().splitlines()[1:]
    names={line.split()[1]:i for i,line in enumerate(rows[:n+2])}
    gates={}
    for i,row in enumerate(rows[n+2:-m-1],n+2):
        _,key,eq,expr=row.split()
        assert eq=='=' and key==f'w{i}'
        fn,x,y=re.fullmatch(r'(other|change)\((\w+),(\w+)\)',expr).groups()
        a,b=names[x],names[y]
        assert b>a>0
        names[key]=i
        if a==1:
            assert fn=='other'
            gates[i]=(b,'N')
        elif fn=='change':gates[i]=(a,b,'A')
        elif a in gates and b in gates and gates[a][-1]=='X' and gates[b]==(*gates[a][:-1],'A'):
            gates[i]=(*gates[a][:-1],'O')
        else:gates[i]=(a,b,'X')
    taps=[names[line.split()[3]] for line in rows[-m-1:]]
    used=set(taps)
    for i,c in reversed(gates.items()):
        if i in used:used.update(c[:-1])
    return [(i,*c) for i,c in gates.items() if i in used],taps
def assign(s,op,src,dst,status,first,block):
    gates,taps=graph(s,op)
    last={a:j for j,(_, *c,tag) in enumerate(gates) for a in c}
    last.update(dict.fromkeys(taps,len(gates)))
    mapping=dict(enumerate(src,2));free=[];end=first;front=[]
    if isinstance(block,dict):block=block[op]
    if isinstance(block,(tuple,list)):
        cuts=list(block)
        assert cuts and cuts[-1]==len(gates) and all(a<b for a,b in zip([0]+cuts,cuts))
    else:
        cuts=list(range(block or len(gates),len(gates),block or len(gates)))+[len(gates)]
    for i,stop in zip([0]+cuts,cuts):
        size=stop-i
        drop=[]
        for t,*c,tag in gates[i:i+size]:
            if free:u=heapq.heappop(free)
            else:u=end;end+=1
            mapping[t]=u
            command=(u,*(mapping[a] for a in c),tag)
            front.append(command)
            if last[t]<i+size<len(gates):drop.append(command)
        # Earlier internal controls are still present on this reverse subpass.
        front+=inv(drop)
        for command in drop:heapq.heappush(free,command[0])
    ops=[]
    for t,a in zip([status,*dst],taps,strict=True):
        if t is not None and a:
            ops.append((t,mapping[a],'C') if a!=1 else (t,'I'))
    return end,front+ops+inv(front)
def program(op,block=0):
    if op in ('Zip','Unzip'):
        w=[]
        for i in range(32):
            for j in range(6):
                src=192*(i%2)+6*(i//2)+j
                dest=384+6*i+j
                w.extend([(dest,src,'K'),(~src,dest,'K')])
        return 576,w if op=='Zip' else inv(w)
    s='Typed'
    n,m=shape(s,op)
    status=n+m;first=status+1
    if op in ('Pack','Expand'):
        return assign(s,op,list(range(n)),list(range(n,status)),status,first,block)
    ctx=list(range(21));before=list(range(21,n));after=list(range(n,status))
    if op=='Split':
        after=list(range(21,111));before=list(range(111,156))
    end,w=assign(s,op,ctx+before,after,status,first,block)
    if op in ('Join','Split'):
        end2,w2=assign(s,'Join' if op=='Split' else 'Split',ctx+after,before,None,first,block)
        end=max(end,end2);w+=w2
    return end,w
def distance(op):
    t,*c,_=op;t=slot(t)
    if not c:return 0
    if len(c)==1:return abs(t-c[0])-1
    a,b=sorted(c)
    return max(b,t)-min(a,t)-2+int(t<a or t>b)
def local(op):
    # Literal adjacent-rail swap expansion, including restoration.
    t,*c,k=op;t=slot(t);path=[]
    if len(c)==2 and (t<min(c) or t>max(c)):
        i=min(range(2),key=lambda j:abs(c[j]-t))
        step=1 if c[i]>t else -1
        while t!=c[i]:path.append((t,t+step));t+=step
        c[i]=t-step
    for i,x in enumerate(c):
        step=1 if x>t else -1
        while x!=t+step:path.append((x,x-step));x-=step
        c[i]=x
    assert len(path)==distance(op) and all(abs(x-t)==1 for x in c)
    def swap(a,b):return [(a,b,'C'),(b,a,'C'),(a,b,'C')]
    for ab in path:yield from swap(*ab)
    yield (t if op[0]>=0 else ~t,*c,k)
    for ab in reversed(path):yield from swap(*ab)
def flat(w,locality=False):
    for instruction in w:
        for op in local(instruction) if locality else [instruction]:
            for letter in word(op):
                yield slot(op[0]),op[1] if letter=='x' else op[2] if letter=='y' else -int(letter)
def pack(w):
    return b''.join(struct.pack('<iHHc',t,*(c+[65535]*(2-len(c))),k.encode()) for t,*c,k in w)
def unpack(raw):
    return [(t,*[x for x in (a,b) if x!=65535],k.decode()) for t,a,b,k in struct.iter_unpack('<iHHc',raw)]
def ledger(s,op,end,w):
    pins,out=shape(s,op);has=int(s=="Typed");work=end-pins-out-has
    counts=Counter()
    for k,n in Counter(v[-1] for v in w).items():
        for c in WORDS[k]:counts[c]+=n
    swaps=2*sum(map(distance,w));turns=sum(counts.values())
    fixed=sum(counts[x] for x in '358')
    assert end<65535
    assert all(len({slot(t),*c})==1+len(c) and 0<=slot(t)<end and all(0<=i<end for i in c) for t,*c,k in w)
    rd=(end+2).bit_length();wr=(end-1).bit_length()
    row=dict(operation=op,bits=bits(s),pins=pins,outputs=out+has,slots=end,scratch=work,turns=turns,fixed=fixed,live=turns-fixed,swaps=swaps,rom=turns*(rd+wr),pc=turns.bit_length())
    extra=dict(module=module(s,op),blocks=len(w),sha256=hashlib.sha256(pack(w)).hexdigest(),**{'uses'+k:counts[k] for k in '358xy'},**{k:sum(1 for q in w if q[-1]==k) for k in WORDS})
    return row,extra
def table(path,rows):
    with path.open('w',newline='') as f:
        writer=csv.DictWriter(f,fieldnames=rows[0],lineterminator='\n')
        writer.writeheader();writer.writerows(rows)
if __name__=='__main__':
    dest=Path(sys.argv[1]) if len(sys.argv)>1 else DATA
    rows=[];extra=[]
    for op in OPS:
        a,b=ledger('Interleaved' if op in ('Zip','Unzip') else 'Typed',op,*program(op))
        rows.append(a);extra.append(b)
    ctx=[]
    for op in ['Pack','Expand']:
        a,b=ledger('Typed',op,*program(op));a['bits']=19;ctx.append(a);extra.append(b)
    table(dest/'context.csv',ctx)
    table(dest/'ledger.csv',rows);table(dest/'words.csv',extra)

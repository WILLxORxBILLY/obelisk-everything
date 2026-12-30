"""Combine complete trees, verify topology and margins, fail closed on ANY gap."""
import sys,struct,hashlib,csv,math
from pathlib import Path
from itertools import combinations_with_replacement
import zstandard as zs
if not __debug__: raise SystemExit("enable assertions")
N=269745
def scan_grid():
    grid=[]
    for row in csv.DictReader(open('../domain/boxes.csv')):
        i,j,k=map(int,(row['i'],row['j'],row['k']))
        p=[[64*i,64*i+64],[32*j,32*j+32],[64*(k-7),64*(k-6)]]
        def ok():
            d=min(max(0,p[2][0]),p[2][1])
            w=min(max(d,p[0][0]),p[0][1])
            x=1024**2-w*w-2*d*d+2*w*d-4096*p[1][0]
            return 3*d*d<=1024**2 and x>=0 and x*x>=4*d*d*(1024**2-2*d*d)
        assert ok()==(row['test']=='valid')
        if not ok(): continue
        for a in p:
            lo,hi=a
            h=(hi-lo)//32
            feasible=[]
            for m in range(lo,hi,h):
                a[:]=[m,m+h]
                if ok(): feasible.append(m)
            a[:]=[min(feasible),max(feasible)+h]
        assert ok()
        grid.append(tuple(x for a in p for x in a))
    assert len(grid)==734
    return grid
def readpass(root,key):
    T={}
    with open(root/(key+'.bin'),'rb') as f:
        while h:=f.read(8):
            i,n=struct.unpack('<II',h)
            assert i not in T and n
            T[i]=f.read(n)
            assert len(T[i])==n
    seen=set()
    for line in open(root/(key+'.log')):
        t=line.split()
        i,x,y,yes,c,s,a,d,l=map(int,t[:9])
        assert 0<=i<N and i not in seen and (i in T)==bool(yes)
        seen.add(i)
        if yes:
            assert len(t)==10 and len(T[i])==c
            yield i,(x,y,c,s,a,d,l,t[9]),T.pop(i)
        else: yield i,None,None
    assert not T and seen
def verify(data,row):
    i,j,c,s,a,depth,l,margin=row
    stack=[(0,0)]
    high=k=leaves=local=excluded=refresh=0
    ax=0
    for tag in data:
        d,m=stack.pop()
        if tag<6:
            q=m+(1<<(tag*6))
            if d>=37:ax=max(ax,max((q>>(6*t))&63 for t in range(6)))
            stack.extend([(d+1,q)]*2)
            high=max(high,d+1)
        elif tag==9:
            stack.append((d,m));refresh+=1
        elif tag==6:excluded+=1
        elif tag==7:local+=1
        else:
            assert 16<=tag<=51
            k=max(tag,k);leaves+=1
    assert not stack and high==depth and l==leaves and ax<=40
    z=float.fromhex(margin)
    assert 2**-35<=z<=1 and (not l or 17-math.frexp(z)[1]==k)
    return excluded,local,refresh
def encode(buf,dest):
    print(dest.name,len(buf),hashlib.sha256(buf).hexdigest())
    dest.write_bytes(zs.ZstdCompressor(level=8).compress(buf))
def assemble(root,out,runs):
    out.mkdir(exist_ok=True)
    grid=scan_grid()
    with open(out/'boxes1024.csv','w') as f:
        print('id,w0,w1,m0,m1,d0,d1',file=f)
        for i,x in enumerate(grid):print(i,*x,sep=',',file=f)
    good={}
    history=[]
    for arg in runs:
        key,mode=arg.split(':')
        n=passed=0
        for i,row,t in readpass(root,key):
            assert i not in good
            n+=1
            if row:
                good[i]=int(mode),row,t
                passed+=1
        history.append((key,mode,n,passed,n-passed,len(good)))
        print(*history[-1],flush=True)
    with open(out/'runs.csv','w') as f:
        print('batch,mode,tried,passed,retry,cumulative',file=f)
        for h in history:print(*h,sep=',',file=f)
    ledger=bytearray()
    summary=bytearray(b'id,left,right,mode,nodes,slab_calls,translations,depth,certified,margin,excluded,local,refresh\n')
    totals=[0]*7
    weak=[]
    missing=[]
    for i,(x,y) in enumerate(combinations_with_replacement(range(734),2)):
        if i not in good:
            missing.append(i)
            continue
        mode,row,t=good[i]
        assert row[:2]==(x,y)
        e,k,r=verify(t,row)
        n,c,a,d,l,m=row[2:]
        totals=[z+v for z,v in zip(totals,[n,c,a,l,e,k,r])]
        ledger+=struct.pack('<II',i,len(t))+t
        summary+=(','.join(map(str,(i,x,y,mode,*row[2:],e,k,r)))+'\n').encode()
        if l:weak.append((float.fromhex(m),i,mode))
    print('nodes slab_calls translations certified excluded local refresh',*totals)
    print('covered',len(good),'open',len(missing),'least',min(weak)[0].hex())
    (out/'weak.csv').write_text('id,mode,margin\n'+''.join(f'{i},{k},{m.hex()}\n' for m,i,k in sorted(weak)[:32]))
    (out/'open.txt').write_text(''.join(f'{x}\n' for x in missing))
    encode(ledger,out/'trees.bin.zst')
    encode(summary,out/'summary.csv.zst')
    if missing:raise SystemExit(1)
if __name__=='__main__':assemble(Path(sys.argv[1]),Path(sys.argv[2]),sys.argv[3:])

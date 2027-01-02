"""Local-pair alternative. A guard is a stack of stop pegs, with no pivot register."""
import json,csv
from machine import encode,decode
from native import bil
def layout():
    rods=[]
    def add(i,a,b,t,slots):
        if a<i:return
        controls=sorted(set([*range(i),8+i,8+a,16+b]))
        rods.append((slots,controls,t))
    for i in range(8):
        for h in range(1,8):
            j=(i+h)%8
            add(i,j,i,j,[0,8])
            add(i,j^1,j,i,[h])
    return rods
def pinrows(pins):
    return [[r,' '.join(map(str,v)),' '.join(map(str,c)),t] for r,(v,c,t) in enumerate(pins)]
def run():
    rods=layout()
    with open('pivot.csv','w') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['rod','steps','stops','lift']);w.writerows(pinrows(rods))
    waves=[[i for i,(v,c,t) in enumerate(rods) if k in v] for k in range(9)]
    peak=0;fan=0;hits=0;paths={}
    for x in range(256):
        # Evaluate from installed stops. Discard only rods blocked by immutable actor rails.
        use=[]
        for wave in waves:
            a=[]
            for i in wave:
                _,c,t=rods[i]
                assert 16<=c[-1]<24 and c[-2]<16
                if all((x>>(r%8)&1)==r//8 for r in c[:-1]):
                    a.append((c[-1]-16,t))
            assert len(set(t for j,t in a))==len(a)
            assert not set(t for j,t in a)&set(j for j,t in a)
            use.append(a)
            fan=max(fan,len(a))
        for y in range(256):
            v=y;n=0
            for a in use:
                m=sum(((v>>b)&1)<<t for b,t in a)
                n+=m.bit_count()
                v^=m
            d=bil(decode[x],decode[y])
            assert decode[v]==decode[y]^(decode[x]*d)
            hits+=n;peak=max(peak,n)
    return dict(rods=rods,waves=waves,actor_pegs=sum(len(c)-1 for _,c,t in rods),
        pairs=65536,max_open=fan,peak_hits=peak,total_hits=hits)
if __name__=='__main__':print(json.dumps(run(),separators=(',',':')))

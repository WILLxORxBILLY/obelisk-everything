import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from audit import *
def twin(V,ids,sign):
 for i in range(len(ids)):
    for n in range(2,min(4,len(ids)-i)+1):
        part=ids[i:i+n]
        if n<=2+sign and len(set(part))==n:continue
        v=V[7]
        for j in ids[:i]:v=mul(v,V[j])
        def trace(q):
            s=[v]
            for j in q:
                if j==-1:s.append(s[-1]);continue
                if not hit(s[-1],V[j]):return []
                s.append(mul(s[-1],V[j]))
            return s
        P=trace(part)
        for q in product([j for j in range(-1,9)if j!=7],repeat=n):
            if q==part or any((q.count(v)-part.count(v))%2 for v in range(9)):continue
            Q=trace(q)
            if Q and (P[-1]^Q[-1]) in ([0]if sign else [0,256]):
                return [i,n,part,q,P,Q]
        raise AssertionError(part)
def make():
 aa={}
 for t in tags:
    base=enter(t,0);V=base[:]
    codes=[grades(V).index(v)for v in H]
    runs=[]
    for w,p in words():
        V=base[:];R=[];ids=tuple(codes[i]for i in w)
        for i in range(9):
            g=gram(V)
            R.append([V[:],[g>>j&1 for j in range(36)],sig(g,M)])
            if i<8:
                for k in range(1,min(4,8-i)+1):
                    for bit in range(2):
                        key=t+str(V[7])+'-'+label(w[i:i+k])+str(bit)
                        if key not in aa:aa[key]=twin(V,ids[i:i+k],bit)
                move(V,ids[i],7)
        runs.append(R)
    aa[t]=[codes,runs]
 from triangle import anchored
 tests=[anchored(next(w for w in W if mul(w["x"],w["x"])>>8==q),[221,181][q])for q in range(2)]
 return dict(tests=tests,bank=aa,cases=read('cases'),pairs=pairs,mesh=read('mesh'),masks=[[j for j in range(36)if m>>j&1] for m in M])
if __name__=='__main__':
 html=Path('atlas.in').read_text().replace('__DATA__',json.dumps(make(),separators=(',',':'))).replace('__JS__',Path('bundle.js').read_text().replace('</script','<\\/script'))
 if '--write'in sys.argv:Path('atlas.html').write_text(html)
 assert Path('atlas.html').read_text()==html
 print('PASS embedded data and all collision traces')

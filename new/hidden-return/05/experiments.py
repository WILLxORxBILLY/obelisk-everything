"""Exact witnesses, negative controls and path projections for the offline atlas."""
from compiler import save,Pairs,low
from fractions import Fraction as F
from pathlib import Path
import csv,sys,json
from math import comb
from itertools import product,permutations
sys.path.insert(0,str(Path('../04').resolve()))
from paths import path,matrices,mix
def csvout(n,rows):
    with open('data/'+n+'.csv','w') as f:
        out=csv.DictWriter(f,rows[0],lineterminator='\n')
        out.writeheader();out.writerows(rows)
def eye(n):return matrices(n,lambda i:i)
out={}
def bands(key,levels,actions,caption):
    # Projection on initial strata of grid positions. The tick supplies the location.
    points=sorted({F(0),F(1)}|set(levels));mass=[v-u for u,v in zip(points,points[1:])]
    n=len(mass)
    Y=[[int(x<=z) for x in points[1:]] for z in levels]
    assert [sum(m*y for m,y in zip(mass,bit)) for bit in Y]==levels
    out[key]=path(['bin '+str(i) for i in range(n)],mass,[eye(n)]*len(actions),Y,actions,caption)
def computation():
    C=json.loads(Path('data/device.json').read_text())
    delta=F(1,C['unit'])
    rows=[]
    for key,counts,commands in [
      ('halt',[0,1,2,3,4,0],['Enter','Inc','Dec','Zero','Reset']),
      ('forever',list(range(8)),['Step']*7)]:
        masses=[delta/2**i for i in counts]
        for j,(i,m) in enumerate(zip(counts,masses)):
            rows.append(dict(mode=key,t=j,elapsed=i,x=m/delta,y=(m/delta)**2,event=m))
        assert all(v>sum(masses[i+1:len(set(counts))]) for i,v in enumerate(masses))
        bands('program/'+key,masses,commands,
            'Elapsed event on the preparation grid. Each bin keeps its index while W changes the time location. The event itself is private.')
    csvout('counter',rows)
    rows=[]
    for n in range(1,13):
        s=F(1,2**n)
        for cheat in [0,1]:
            z=cheat*s*s/2
            levels=[]
            for j in range(n+1):
                x=(s-z)*2**j;y=(s*s-z)*4**j;t=1-z
                assert 0<=x<=t and 0<=y<=t
                g=y-2*x+t
                assert g==(1-2**j*s)**2-z*(2**j-1)**2
                assert (g<0)==bool(cheat and j==n)
                levels.append(x)
                rows.append(dict(n=n,depth=j,leak=z,t=t,x=x,y=y,g=g))
            if n in [2,3,4,6]:
                bands('tangent/'+('bad' if cheat else 'ok')+str(n),levels,['Check']*n,
                    'Q advances the residual test. Diagnostic bit marks the unscaled x fraction on a uniform grid. A negative row is a rejected proposal.')
    csvout('tangent',rows)

def rare():
    rows=[];schedules={}
    for n in range(2,33):
        # Each r gives one n-cycle for each of the six label permutations.
        X=[[int(0<t<=(r or n-1)) for r in range(n)] for t in range(n)]
        flags=[[int(r==t) for r in range(n)] for t in range(n)]
        assert not any(X[0]) and all(X[1])
        for j in range(n):
            G=Pairs(n)
            x,y,f,g=[G.bit(sum(v<<i for i,v in enumerate(w))) for w in
                [X[j],X[(j+1)%n],flags[j],flags[(j+1)%n]]]
            z=G.either(G.either(G.neg(x),y),G.either(f,g))
            G.edge(z,1,1)
            # A and the flag color suffice. On a flag the off-diagonal pair identifies the palette.
            table={}
            for perm in permutations(range(3)):
                for v in flags[j]:
                    label=(perm[0],perm[v])
                    table[label]=table.get(label,0)+1
            assert len(table)==9 and all(k==(1 if a!=b else 2*(n-1)) for (a,b),k in table.items())
        rows.append(dict(n=n,p=F(1,n),seeds=6*n,states=6*n*n,seed_bits=(6*n-1).bit_length(),state_bits=(6*n*n-1).bit_length()))
        if n in [2,3,4,6,8]:
            schedules[n]=dict(x=X+[X[0]],f=flags+[flags[0]])
            out['flag/'+str(n)]=path(['r'+str(i) for i in range(n)],[F(1,n)]*n,[eye(n)]*n,
                schedules[n]['f'],['Wait']*n,'Each row groups six relabellings. W advances the phase within a row. The bit marks a flag, available through the joint probe.')
    csvout('rare',rows);save('schedules',schedules)

def odd():
    rows=[]
    for m in range(3,20,2):
        h=m//2;target=-F(1,m-1);limit=-F(1,m)
        assert 1+(m-1)*target==0 and 1+m*target<0
        def count(t,j):
            return sum(comb(m-t,u-j) for u in [h,h+1] if 0<=u-j<=m-t)
        D=count(0,0)
        assert 2*F(count(2,2)+count(2,0),D)-1==limit
        balanced=1-4*F(comb(m-3,h-1),comb(m-1,h))
        assert balanced*F(m-2,m-1)==target
        rows.append(dict(m=m,requested=target,closest=limit,tv=(limit-target)/2,words=D))
        if m in [3,5,7,9]:
            n=h+2;M=[]
            for t in range(m):
                w=[]
                for j in range(n):
                    d=count(t,j) if j<=t else 0
                    p=F(count(t+1,j+1),d) if d else F(0)
                    row=[F(0)]*n;row[j]=1-p
                    if p:row[j+1]=p
                    w.append(row)
                M.append(w)
            P=path(['+ '+str(i) for i in range(n)],[F(1)]+[F(0)]*(n-1),M,
                [[int(2*j>t) for j in range(n)] for t in range(m+1)],['Expose']*m,
                'Count positive signs in the closest symmetric law. Bit means a strict positive majority so far. This is an analysis of the repair, beyond the pair menu.')
            assert P['f'][-1][-2:]==[F(1,2),F(1,2)]
            out['signs/'+str(m)]=P
    csvout('odd',rows)
def actor():
    rows=[]
    for key in ['held','fresh']:
        mass=[F((3 if not i&2 else 1)*(3 if not i&1 else 1),32) for i in range(8)]
        a=matrices(8,lambda i:i^((i>>2)*2))
        b=(matrices(8,lambda i:i^(i>>2)) if key=='held' else mix(eye(8),matrices(8,lambda i:i^1),F(1,2)))
        y=[[(i>>1)&1 for i in range(8)]]*2+[[i&1 for i in range(8)]]
        p=path([format(i,'03b') for i in range(8)],mass,[a,b],y,['Flip X','Flip Y' if key=='held' else 'New bit'],
               'Rows KXY. X and Y independently start at one with probability 1/4. The diagnostic switches from first target to second at the last tick.')
        out['actor/'+key]=p
        cell=[sum(p['f'][2][i::4]) for i in range(4)]
        assert cell==([F(5,16),F(3,16),F(3,16),F(5,16)] if key=='held' else [F(1,4)]*4)
        assert sum(z*v for z,v in zip(p['s'][1],y[1]))==2*cell[3]
        rows.append(dict(mode=key,**{format(i,'02b'):x for i,x in enumerate(cell)},given=2*cell[3]))
    csvout('actor',rows)

if __name__=='__main__':
    computation();rare();odd();actor()
    save('traces',out)
    print(len(out),'new paths,',sum(len(P['Y']) for P in out.values()),'ticks; signed tables, drop cycles and shared actors verified')

"""Continue Blueprint 22's *supplied* signed rule through the admission boundary."""
from bound import *
from collections import Counter
pairs=[(6,33),(9,18),(105,106),(151,255)]
def coords(v):
    return ([B[v][r]for p,r in pairs],[B[v][p]for p,r in pairs])
def dz(a,b):
    return sum(i*j for i,j in zip(coords(a)[1],coords(b)[0]))%2
def spelling(v):
    return ''.join('IXZJ'[x+2*z]for x,z in zip(*coords(v)))
def dual(F,j):
    z,=[x for x in range(1,256)if all(B[x][a]==int(k==j)for k,a in enumerate(F))]
    return z
def mask(X,z):
    return sum(B[x][z]<<i for i,x in enumerate(X))
def runpair(f,saveName=None):
    label,t,h,path,F,j,prep,O,r=f
    z=dual(F,j)
    assert all(not B[z][x]for x in H)
    S=R[t]
    data=ports(J,names(8),S)
    put=lambda x:emit(data,x)
    mul=lambda a,b:put(f'enact({a},{b})')
    sg=lambda a:put(f'enact({a},"sign")')
    minus=put('word("-IIII")')
    original=[put('word("'+spelling(x)+'")')for x in S]
    track={};rows=[];gaps=[];ends=[];balanced=[];suffix=[];ret=[]
    for w in words:
        log=exercise(f,w)[0]
        L=original[:];X=S[:];s=[0]*8
        first=next(i for i,e in enumerate(log)if e[0]=='test')
        hist=[]
        for u,(p,a,b,hit,X2,k,d,V) in enumerate(log):
            if p=='open':
                L.append(mul(L[a],L[b]))
                s.append(dz(X[a],X[b]))
            elif p=='close':
                rebuilt=mul(L[a],L[b])
                track[rebuilt]=(X[8],s[8])
                assert X[8]==X[a]^X[b] and s[8]==s[a]^s[b]^dz(X[a],X[b])
                balanced.append(put('other('+sg(rebuilt)+','+sg(L[8])+')'))
                s.pop();L.pop()
            elif p!='miss':
                inv=p.startswith('undo-')
                assert hit or 'fuse' in p
                # Actual test is a right product at each accepted hit.
                # Silent extension uses the same product only as an explicit extra convention.
                q=Q[X[a]] if inv else 0
                v=mul(minus,L[a]) if q else L[a]
                L[b]=mul(L[b],v)
                s[b]^=s[a]^q^dz(X[b],X[a])
            X=X2
            for i,rid in enumerate(L):track[rid]=(X[i],s[i])
            if u>=first+8:
                hist.append((X,s[:],k))
        ret.append(hist)
        assert X==S
        final=sum(v<<i for i,v in enumerate(s))
        assert final==(mask(S,z) if sign(w) else 0)
        ends.extend(sg(l)for l in L);rows+=s
    for (X,s,k),(Y,o,l)in zip(*ret,strict=True):
        assert (X,k)==(Y,l)
        err=sum((a^b)<<i for i,(a,b)in enumerate(zip(s,o)))
        assert err==mask(X,z) and not (k&err).bit_count()%2
    data+=['read errors = '+vec(ends),'read predicted = '+vec(rows),'read verify = '+vec(balanced),
        'read branchTruth = [1,0]','prove force(errors,1,predicted,1)',
        'prove force(errors,0,predicted,0)','refute covers(verify,branchTruth)',
        'prove force(verify,0,branchTruth,"free")']
    ans=run(data,saveName)
    assert ans['errors']==rows and ans['verify']==[0,0]
    for name,(x,v)in track.items():
        val=ans[name]
        assert val['sign']==v and ''.join(val['x']+val['z'])==''.join(str(b)for group in coords(x)for b in group)
    return [label,t,h,j,z,mask(S+[h],z),mask(S+[48],z),mask(S,z)]
def main():
    for i in range(256):
        assert dz(i,i)==Q[i]
        for j in range(256):assert dz(i,j)^dz(j,i)==B[i][j]
    table=[];pivot=Counter();pre=Counter();post=Counter();control=Counter()
    for i,f in enumerate(fixtures()):
        r=runpair(f,'Discharge' if i==2 else None)
        label,t,h,j,z,seed,child,root=r
        table.append(r)
        pre[label,seed.bit_count()]+=1;post[label,root.bit_count()]+=1
        pivot[label,int(child>=256)]+=1
        control[label,int(seed>=256)]+=1
        if label=='axis':assert z==104 and root==128
    assert [pre['all',i] for i in range(1,5)]==[127,117,24,2]
    assert [post['all',i] for i in range(1,4)]==[214,33,23]
    print('Native signed products through 560 paths from eight, close gap zero for both signs in each pair')
    print('After inverse install',sorted(pre.items()),'mobile affected',sorted(control.items()))
    print('Before close, child affected',sorted(pivot.items()))
    print('After discharge',sorted(post.items()),'total general corrections',sum(r[-1].bit_count()for r in table[10:]))
    save('residuals.csv','group,bank,seed,target,dual,after_uninstall,before_close,after_close\n'+
         ''.join(','.join(map(str,r))+'\n'for r in table))
if __name__=='__main__':main()

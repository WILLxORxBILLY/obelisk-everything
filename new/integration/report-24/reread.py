"""Price reconstructing the earlier private marker at root return without any inverse-side label."""
from system24 import *
def law(p,tag):
    M=[x>>1 for x in marker(install(tag,p),p)]
    # chi at a given root is a full initial sign assignment.
    y=[sum(((v&chi).bit_count()%2)<<j for j,v in enumerate(M))for chi in range(256)]
    table=[]
    for b in range(9):
        a,U=min((rank([v&~mask for v in M]),mask)for mask in range(256) if mask.bit_count()<=b)
        B={u for u in range(256)if not(u&U)}
        classes={y[j]for j in B}
        assert len(classes)==2**a
        # Identify a linear projection of the marker which separates this image.
        keep=next(m for m in range(p['h'])if m.bit_count()==a and len({x&m for x in classes})==len(classes))
        inv={x&keep:x for x in classes}
        for x in range(256):
            part=y[x&U];assert y[x]==part^inv[(y[x]&keep)^(part&keep)]
        table.append(dict(fibre=len(classes),read=[j for j in range(8)if U>>j&1],keep=keep))
    return dict(M=M,costs=table)
if __name__=='__main__':
    F=load('data/front.json')
    data=[[law(p,t)for p in P]for t,P in enumerate(F['plans'])]
    for t,m in enumerate(data):
        assert [x['costs'][0]['fibre']for x in m]==[16,8,8,4,4,4,2,2,1]
        print('Root reread first pure receipt',t,[next(i for i,y in enumerate(x['costs'])if y['fibre']==1)for x in m])
    save('reread',data)

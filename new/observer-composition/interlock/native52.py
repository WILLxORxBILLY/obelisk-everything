"""Only F18 between installation and the final independent comparison audit."""
from dist import *
from inplace.check import block
sys.path.insert(0,str(root.parent/'attachment'))
with chdir(root.parent/'attachment'):
    from native import Native
def execute():
    data=json.loads(Path('evidence/ordered.json').read_text())
    book={};prefixes={}
    def run(label,a,w,h,k=None):
        g=opening(a);c=Native(g);c.note('plant');v=c.orig
        alphabet=set(g);hits=0;seen=[g];illegal=None;cost=[]
        for r,(i,j) in enumerate(w):
            z=step(g,i,j)
            if g!=z:
                if illegal is None and (i,j)not in permits(gram(g)):illegal=r
                hits+=1
            v=put(v,j,c.turn(v[i],v[j]));g=z
            alphabet.add(z[j]);seen.append(z);cost.append(int(z!=seen[-2]))
        assert g==h
        c.readout(v,h)
        name=a+label
        row=c.execute(name,v)
        assert row['peak']==9 and row['gradeAlphabet']==len(alphabet)
        book[name]=row|dict(hits=hits,misses=len(w)-hits,firstOffPolicy=illegal)
        print(name,len(w),hits,'effective',len(alphabet),'grades',illegal,'first off policy, zero-based',flush=True)
        if k is not None:
            prefixes[name]=dict(offset=k,word=fmt(w[k:]),initial=seen[k],hits=sum(cost[k:]),first=illegal,output=g)
    for n,w in words.items():
        a=opening(n);p=w[:-1];e=w[-1];v=apply(a,p);h=apply(a,w)
        for tag,y,z in zip(('Return','Use'),(v,h),data['shortcuts'][n]):
            run('Fast'+tag,n,parse(z),y)
        run('Legal',n,w,h)
        b=block(n,len(p))
        run('Live',n,p+b,h,len(p))
        run('Undo',n,w+b[::-1],v,len(w))
        run('Hold',n,b,a,0)
        q=next(t for t in tree(a).values()if B(*(apply(a,t)[i]for i in e))and e not in permits(gram(apply(a,t))))
        r=apply(a,q)
        assert b[0]==e
        run('Refuse',n,q+b,r,len(q))
        run('Stopped',n,q+b[:1],step(r,*e))
        assert apply(r,b[1:])!=r
    for d in data['data']:
        n=d['bank'];X,Y,Z=map(parse,(d['left'],d['right'],d['raw']))
        v=apply(opening(n),Y)
        run('Across',n,X+Z,v);run('OtherSide',n,Y,v)
    w=words['E']; run('Alternate','E',w[:8]+w[8:10][::-1]+w[10:],apply(BANKS['E'],w))
    run('Invisible','U',parse('34 01 34'),apply(BANKS['U'],parse('01')))
    save('native',book);save('prefixes',prefixes)
    print(len(book),'positive programs',sum(x['negative']for x in book.values()),'reversed verdicts')
if __name__=='__main__':execute()

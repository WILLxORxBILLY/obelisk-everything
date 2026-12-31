from bank import *
def row(n,name,k,s,phases):
    ops=sum((Counter(t['ops']) for t in phases),Counter())
    return dict(name=name,n=n,mode=k,schedule=s,
         **{a:sum(t.get(a,0) for t in phases) for a in ('turns','statements','sites','assigned','bytes')},
         peak=max(t['peak'] for t in phases),aux=max(t.get('aux',0) for t in phases),
         **{a:ops[a] for a in ('turn','braid','other','compare','read','change','produce','covers')})
def policies():
    for s in ['serial','stagger','parallel']:
        yield 'Sealed',s,'data'
        yield 'Sealed',s,'reuse'
        yield 'Live',s,'data'
        yield 'Live',s,'reuse'
    yield 'Sealed','dual','data'
    yield 'Fresh','dual','data'
def menu():
    for n in [6,8]:
        for t in json.loads((HERE.parent/'blueprint-transport/evidence/costs.json').read_bytes()):
            if t['n']!=n:continue
            if t['variant']=='old':name='Dwire'
            elif t['variant'] in ['five','eight'] and t['direct']:name='Blueprint 19'
            else:continue
            t['sites']=n
            yield row(n,name,t['kind'],'stagger' if name=='Dwire' else t['schedule'],[t])
        m=Bank(n).emit()[1]
        yield row(n,'Capture','setup','once',m['phases'][:1])
        yield row(n,'Close','close','once',m['phases'][-1:])
        for name,s,k in policies():
            a=Bank(n).emit(name,s,k)[1]
            yield row(n,name,k,s,a['phases'][1:-1])
if __name__=='__main__':
    print(json.dumps(list(menu()),indent=1))

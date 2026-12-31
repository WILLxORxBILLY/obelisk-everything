"""Build a separate numerical continuation from recovered values. No resident ports."""
from negative import score
from costs import emit
from machine import *
import tempfile

def program(n,word,learned,q):
    a=Lift(n,0,q,word,'stagger',direct=True)
    names=a.all+['ask','arg','reader']
    profiles=[a.v[p] for p in names]
    mat=csv(csv(a.b(x,y) for y in profiles) for x in profiles)
    head=('model Learned {\n port '+csv(names)+'\n compare = '+mat+'\n}\n').encode()
    a.prepare()
    pins=[a.fixed_vector(v) for v in learned]
    a.cut('replica')
    x=a.forward('ask','X')
    y=a.forward('arg','Y')
    def meet(z):
        terms=[]
        for v in pins:
            first=a.turn(v,x)
            c=a.sum(first,x)
            second=a.turn(c,z)
            terms.append(a.sum(second,z))
            for actor,after,before in [(c,second,z),(v,first,x)]:
                a.returns.append(a.eq(a.turn(actor,after),before))
        return a.sum(*terms)
    product=meet(y)
    a.reverse('arg',y)
    w=a.forward(product,'Q')
    replay=meet(w)
    a.reverse(product,w)
    a.reverse('ask',x)
    z=a.forward('reader','Z')
    b=a.bit(z,product)
    a.reverse('reader',z)
    ok=a.conj(a.eq(product,replay),*a.returns)
    a.set(csv([ok,b]),None,2,'read packet')
    a.reply=True
    body=('\n'.join(a.src)+'\n').encode()
    raw=head+body
    assert not re.search(rb'\br[0-9]+|shadow',raw)
    return raw,dict(ports=len(names),bytes=len(raw),body=sha(body),statements=len(a.src),turns=len(a.contacts),
        preparation=a.phases,bits=a.ledger(),ops=dict(sorted(Counter(re.findall(r'(\w+)\(',body.decode())).items())))

def main(exe,record):
    rows=[]
    with tempfile.TemporaryDirectory() as w:
        for a in map(json.loads,(HERE/'evidence/pipeline.jsonl').read_text().splitlines()):
            n=a['n']
            if a['schedule']!='stagger' or a['variant'] not in ('five','eight'):continue
            q=(21,4,8)
            raw,m=program(n,a['variant'],a['answer'],q)
            assert m['body']==program(n,a['variant'],a['answer'],(0,0,0))[1]['body']
            d,row=score(exe,Path(w)/'replica.obl',raw,[1,reference(a['frame'],*q)],'Replica'+a['session'],record)
            rows.append(dict(**row,cost=m))
            print(row['name'],d['packet'],m['turns'],'turns',m['statements'],'assignments',m['bits'])
    emit('replicas.jsonl',''.join(map(dump,rows)))
    assert len(rows)==14
if __name__=='__main__':main(sys.argv[1],'--record' in sys.argv)

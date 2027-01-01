"""Lift the feedback question to two requests. Identify observational tests."""
from packed import *
from history import H,native
from collections import Counter
def distinctions(v):
    return pack(a==b for a,b in itertools.combinations(v,2))
def class_ids(xs):
    d={};return [d.setdefault(x,len(d)) for x in xs]
def generate(path,out):
    raw=Path(path).read_bytes()
    Y=struct.unpack('<8192Q',raw)
    # Infer the repeated idle and next-state coordinate block.
    slices=[tuple(Y[a::8]) for a in range(8)]
    idle,={x for x in slices if slices.count(x)>1}
    pos,=[s for s in range(55) if all((v>>s&1023)==i for i,v in enumerate(idle))]
    keys=[x for x in range(1024) if any(t[x]!=x<<pos for t in slices)]
    ids={x:j for j,x in enumerate(keys)}
    assert len(keys)<=256
    A=[tuple(ids[t[x]>>pos&1023] for x in keys) for t in slices]
    B=[tuple(v[j] for j in u) for u in A for v in A]
    pairs=list(dict.fromkeys(B));labels=class_ids(B)
    full=[tuple((slices[a][x],slices[b][keys[A[a][i]]]) for i,x in enumerate(keys)) for a in range(8) for b in range(8)]
    # Demand identical final states at every start. Equal rows induce equal probe coverage.
    masks=[distinctions(row) for row in zip(*pairs)]
    unique=list(dict.fromkeys(masks))
    frontier=[x for x in unique if not any(y!=x and (x&y)==y for y in unique)]
    # Search all smaller subsets before the first complete witness.
    trials=[];answer=None
    for k in range(1,len(frontier)+1):
        attempt=0
        for choice in itertools.combinations(frontier,k):
            attempt+=1
            collision=choice[0]
            for y in choice[1:]:collision&=y
            if not collision:
                answer=[masks.index(x) for x in choice];break
        trials.append(attempt)
        if answer:break
    assert answer
    witness=[keys[i] for i in answer]
    # Independent direct check over all 64 words including repeated classes.
    record=[tuple(v[i] for i in answer) for v in B]
    assert class_ids(record)==labels
    colliding=next((i,j) for i,j in itertools.combinations(range(64),2) if B[i]==B[j] and full[i]!=full[j])
    sample=next(i for i in range(len(keys)) if full[colliding[0]][i]!=full[colliding[1]][i])
    bill=dict(sha256=hashlib.sha256(raw).hexdigest(),live=len(keys),offset=pos,commands=len(set(A)),pairs=len(pairs),
              full=len(set(full)),probeTypes=len(unique),undominated=len(frontier),trials=trials,minimum=len(answer),
              probes=witness,labels=labels,complete=class_ids(full),counterexample=dict(words=colliding,start=keys[sample],
              answers=[full[i][sample] for i in colliding],finish=keys[B[colliding[0]][sample]]))
    print({k:v for k,v in bill.items() if k not in ['labels','complete']})
    (out/'classification.json').write_text(json.dumps(bill,indent=2)+'\n')
    # Only the live subset is indexed. The other states emit their own key and stay put.
    data={'enter':bytes(ids.get(x,255) for x in range(1024)),
          'next':bytes(i for v in A for i in v),
          'jump':bytes(i for v in pairs for i in v),
          'classes':bytes(labels),
          'answers':b''.join(struct.pack('<Q',t[x]) for t in slices for x in keys)}
    assert len(keys)<255
    for k,b in data.items():(out/(k+'.bin')).write_bytes(b)
    return bill,record
def certify(r,record):
    p=H+'read feedback = '+str(r['labels'])+'\nread replies = '+str(r['complete'])+'\n'
    names=[]
    for j,col in enumerate(zip(*record)):
        names.append('test'+str(j))
        p+='read '+names[-1]+' = '+str(class_ids(col))+'\n'
    p+='prove covers(replies,feedback)\nrefute covers(feedback,replies)\n'
    def claim(ns):return 'covers(['+','.join(ns)+'],feedback)\n'
    p+='prove '+claim(names)
    for s in names:p+='refute '+claim([a for a in names if a!=s])
    C=r["labels"];T=r["complete"]
    idle={a for a in range(8) if all(C[a*8+b]==C[b*8+a] for b in range(8))}
    first=[int((x>>3) in idle) for x in range(64)]
    assert class_ids(list(zip(C,first)))==T
    p+='read firstidle = '+str(first)+'\nprove covers([feedback,firstidle],replies)\n'
    probes=[[(v>>i)&1 for v in range(64)] for i in range(6)]
    core=Core();m=core("repair",records=C,targets=T,probes=probes)["repair"];core.close()
    minima=[]
    for k in range(7):
        minima=[cols for cols in itertools.combinations(range(6),k) if class_ids([(C[i],tuple(probes[j][i] for j in cols)) for i in range(64)])==T]
        if minima:break
    assert len(minima[0])==m['minimum'] and m['optimal_count']==len(minima)
    dump("repair.json",dict(swift=m,all=minima,idle=sorted(idle)))
    for j,probe in enumerate(probes):p+=f'read pin{j} = {probe}\nrefute covers([feedback,pin{j}],replies)\n'
    for cols in minima:p+='prove covers([feedback,'+','.join('pin'+str(k) for k in cols)+'],replies)\n'
    native('Observe',p)
if __name__=='__main__':
    data=generate(sys.argv[1],Path(os.environ['OUT']))
    certify(*data)

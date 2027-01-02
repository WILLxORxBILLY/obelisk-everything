"""Ask the finite core for every miss-prefix cover. Feed the chosen probes back to the certifier."""
from world import *
import discover,ast
from discover import Core,native,Net
discover.OUT=D/'native'
discover.OUT.mkdir(exist_ok=True)
core=Core()
docs={};maps=[];counts=Counter();changed=0
for line in (D/'i4.txt').read_text().splitlines():
    f,r,p,*args=line.split()
    if f!=r or f=='0':continue
    node=json.loads(args[-1])
    frame=tuple(map(int,args[:10]));s=allS
    for j in range(3):
        z=s;old=[]
        while node[0]>0:
            old.append(node[0]);z&=~hits[node[0]];node=node[1]
        assert z
        target=[int(not(z>>i&1)) for i in items(s)]
        probes=[[int(x in L[i]) for i in items(s)] for x in frame]
        key=tuple(zip(*probes,target))
        if key not in docs:
            tag='Cut'+str(len(docs))
            result=core(tag,records=[0]*len(target),targets=target,probes=probes)['repair']
            assert result['sufficient']
            bits=result['probes']
            def rec(b):return '['+(','.join('v'+str(k) for k in b) or 'zero')+']'
            # Test the short-circuit OR in the original Boolean vocabulary.
            complement='one'
            for i in bits:complement=f'change({complement},other(one,v{i}))'
            src=f'model {tag} {{ case {len(target)} }}\nread goal = {target}\nread zero = {[0]*len(target)}\n'
            src+=f"read one = {[1]*len(target)}\n"
            for i in range(10):src+=f'read v{i} = {probes[i]}\n'
            src+=f'prove covers({rec(bits)},goal)\n'
            for i in bits:src+=f'refute covers({rec([k for k in bits if k!=i])},goal)\n'
            src+=f'prove force(zero,0,other(goal,other(one,{complement})),0)\n'
            src+=f'prove derive({rec(bits)},goal)\n'
            a=native(tag,src)
            raw=a['judgments'][-1]['evidence']['formula']
            net=Net(len(bits));net.roots=[net.formula(ast.parse(raw,mode='eval').body)]
            docs[key]=(tag,bits,result['optimal_count'],raw)
        tag,bits,ties,formula=docs[key]
        chosen=[frame[i] for i in bits];changed+=chosen!=old
        assert len(bits)==len(old)
        assert all(int(any(probes[i][l] for i in bits))==v for l,v in enumerate(target))
        counts[len(bits)]+=1
        maps.append(dict(root=int(f),stage=j,remaining=s.bit_count(),after=z.bit_count(),tag=tag,grades=chosen,ties=ties,formula=formula))
        s=z;frame=moves(frame)[-1-node[0]];node=node[1]
core.close()
assert len(maps)==267
discover.dump('decisions.json',maps)
(D/'probes').write_text(''.join(' '.join(map(str,[r['root'],r['stage'],len(r['grades']),*r['grades']]))+'\n' for r in maps))
print('repairs',len(maps),'prefix tables',len(docs),'sizes',sorted(counts.items()),'replaced',changed)

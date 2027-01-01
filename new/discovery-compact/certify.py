"""Independent native judgments on the reverse covers question and the emitted net."""
from anonymous import *
from discover import classes,bits
def main():
    y=struct.unpack('<8192Q',Path(sys.argv[1]).read_bytes())
    g=json.loads((Path(sys.argv[2])/'net.json').read_text())
    F=classes(y);assert len(set(F))==1484
    part=H+'read answerclass = '+json.dumps(F,separators=(',',':'))+'\n'
    for i in range(13):
        word=column(pack(x>>i&1 for x in range(8192)),8192)
        part+=f'read axis{i} = {word}\n'+('prove' if i>=3 else 'refute')+f' covers(answerclass,axis{i})\n'
    # A single equality fibre already forces all three request directions.
    part+='read triple = '+json.dumps([i&7 for i in range(8192)],separators=(',',':'))+'\n'
    part+='read statecode = '+json.dumps([i>>3 for i in range(8192)],separators=(',',':'))+'\n'
    part+='prove covers(answerclass,statecode)\nrefute covers(answerclass,triple)\n'
    native('Fibre',part)
    src=[H,'read nil = '+column(0,8192),'read unit = '+column((1<<8192)-1,8192)]
    names=['nil','unit']
    for j in range(13):
        names.append(f'x{j}')
        src.append(f'read x{j} = '+column(pack(x>>j&1 for x in range(8192)),8192))
    for i,(op,a,b) in enumerate(g['nodes']):
        src.append(f'read r{i} = {op}({names[a]},{names[b]})')
        names.append(f'r{i}')
    for j,r in enumerate(g['roots']):
        target=column(pack(v>>j&1 for v in y),8192)
        src.append(f'read miss{j} = other({names[r]},{target})')
        src.append(f'prove force(nil,0,miss{j},0)')
    data=native('Whole','\n'.join(src)+'\n')
    assert len(data['judgments'])==64
    print('full native',len(data['judgments']))
    # Choose the largest single fibre. Every point must be recoverable given
    # the common reply. Values in X are the *original* input axes.
    cells=defaultdict(list)
    for i,k in enumerate(F):cells[k].append(i)
    W=max(cells.values(),key=len)
    columns=list(map(list,zip(*(bits(x,13) for x in W))))
    offered=[j for j,p in enumerate(columns) if len(set(p))>1]
    assert offered==[0,1,2]
    c=Core()
    r=c('repair',records=[0]*len(W),targets=W,probes=[columns[j] for j in offered])['repair']
    c.close()
    assert r['minimum']==3 and r['probes']==[0,1,2] and r['optimal_count']==1
    dump('minimum.json',r)
    # Test the cross decision in the prior route on every candidate pair.
    T,_,M=contract()
    A=Span(wires(default()))
    rows=[]
    for row in M:
        for a,b in itertools.combinations([x for x in row if x],2):
            z=a&b;res=A.residual(z)
            rows.append([int(z!=0),int(res==0 and z!=0),int(res==0)])
            if res:A.witness(z)
    src=H+''.join(f'read {j} = {list(v)}\n' for j,v in zip(['touch','repairable','good'],zip(*rows)))
    src+='''read together = change(touch,repairable)
read diff = other(together,repairable)
read zero = other(good,good)
prove force(zero,0,diff,0)
prove covers([touch,repairable],good)
refute covers(touch,good)
refute covers(repairable,good)
prove derive([touch,repairable],good)
prove force(touch,0,good,1)
prove force(touch,1,good,"free")
'''
    native('Choice',src)
    print('tested choices',len(rows))
if __name__=='__main__':
    from collections import defaultdict
    main()

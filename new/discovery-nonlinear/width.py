import os,sys,itertools
from history import H,native,Core,dump
from relation import read,extract
D,shift,idle=extract(read(sys.argv[1]))
live=[x for x,r in enumerate(D) if any(r)]
def encode(X,m):
    maps={};code=[]
    for x in X:
        block=maps.setdefault(x&m,{})
        code.append(block.setdefault(D[x],len(block)))
    return max(map(len,maps.values())),code
def run(X,key):
    sizes=[encode(X,m)[0] for m in range(1024)]
    best=[]
    for k in range(11):
        f,m=min((h,m) for m,h in enumerate(sizes) if m.bit_count()==k)
        best.append([m,f,(f-1).bit_length(),sum(h==f and i.bit_count()==k for i,h in enumerate(sizes))])
    print(key,best,'high six',sizes[1008],flush=True)
    dump(key+'.json',dict(maxima=sizes,best=best))
    return best
active=run(live,'live')
full=run(range(1024),'whole')
for label,X,m in [('All',range(1024),0),('Old',live,1008),('Best',live,active[6][0])]:
    f,code=encode(X,m)
    t=(f-1).bit_length()
    raw=[x&m for x in X]
    keys=[D.index(D[x]) for x in X]
    probes=[[(y>>j)&1 for y in code] for j in range(t)]
    s=H+f'read rawpin = {raw}\nread target = {keys}\n'
    for j,p in enumerate(probes):s+=f'read bit{j} = {p}\n'
    names=['bit'+str(i) for i in range(t)]
    for i in range(t+1):
        s+=('prove' if i==t else 'refute')+' covers([rawpin,'+','.join(n for j,n in enumerate(names) if i!=j)+'],target)\n'
    native(label,s)
    if label=='Best':
        core=Core()
        a=core('repair',records=raw,targets=keys,probes=probes)['repair']
        core.close();dump('repair.json',a);assert a['minimum']==t
        # Largest fibre. Derive all its singleton answers from code bits.
        group=max(([i for i,v in enumerate(raw) if v==k] for k in set(raw)),key=lambda p:len({keys[i] for i in p}))
        g=H+f'read unit = {[1]*len(group)}\n'
        for j,p in enumerate(probes):g+=f'read bit{j} = {[p[i] for i in group]}\n'
        for i in sorted(set(code[j] for j in group)):
            g+=f'read answer{i} = {[int(code[j]==i) for j in group]}\nprove derive([{",".join(names)}],answer{i})\n'
            u='1'
            for j,b in enumerate(names):
                lit=b if i>>j&1 else f'other(unit,{b})'
                u=lit if j==0 else f'change({u},{lit})'
            g+=f'check{i} = other({u},answer{i})\nprove force(answer{i},1,check{i},0)\nprove force(answer{i},0,check{i},0)\n'
        native('Fibre',g)

"""Exact paths for the new synchronized studies."""
from pairs import sys,Path,save,read,F,signs
from service import plane
sys.path.insert(0,str(Path('../04').resolve()))
from paths import path,matrices
from itertools import product
paths={};demo={};menus={}
def add(mode,k,title,detail,labels,trans,Y,act,caption):
    key=mode+'/'+k
    menus.setdefault(mode,{})[k]=title;demo[key]=detail
    n=len(labels);M=[matrices(n,f) if callable(f) else f for f in trans]
    paths[key]=path(labels,[F(1,n)]*n,M,Y,act,caption)
I=lambda i:i
for pulse in [0,1]:
    for sig in [1,-1]:
        for see in [0,1]:
            states=plane(sig);a=[int(x[0]>0) for x in states]
            M=[lambda i:i^(2*pulse)]*2+[I]*2
            add('echo13',f'w{pulse}s{sig}e{see}',('Turn' if pulse else 'Hold')+(' · σ plus' if sig==1 else ' · σ minus')+(' · tap' if see else ' · sealed'),
                dict(pulse=pulse,s=sig,tap=see,states=list(map(signs,states))),
                list(map(signs,states)),M,[a,a,a,[int(x[1]>0) for x in states],[int(x[2]>0) for x in states]],
                ['read','undo','C?','B?'],'The held X profile is uniform. Y is unused. A, C and B diagnostics are alternative questions. The analyst conditions on final B. Tap adds a reading during contact.')
for j,v in enumerate(read('service')['tags']):
    h=v['h'];L=v['L']
    for s in [0,1]:
        add('token13',f'h{h}l{L}s{s}',f'{h} phases · L = {L} · '+('step' if s else 'hold'),dict(j=j,step=s),
            [str(i) for i in range(h)],[lambda i:(i+s)%h]*(2*L),[[int(i==0) for i in range(h)]]*(2*L+1),['W']*(2*L),
            'Private phase only. Exactly two waits restore the ordered profile register. The final phase-zero diagnostic selects one path and is unavailable to the unaugmented observer.')
for j,v in enumerate(read('service')['noise']):
    acc=F(v['accuracy'])
    add('loss13','r'+str(j),'Read error '+v['error'],dict(j=j),['plus','minus'],[I,I,[[acc,1-acc],[1-acc,acc]]],
        [[1,0]]*4,['A','C','B'],
        'Prior over parity is fair. Before tick three the diagnostic is private parity. At tick three it becomes the measured product, with independent read errors. At earlier dates the posterior remains fair. A third answer requires the extended menu.')
def strip(mode,key,title,info,w,caption):
    n=len(w[0])
    add(mode,key,title,dict(info,w=w),['sign +','sign -'],[I]*n,[[int(w[1][i%n]==s) for s in '+-'] for i in range(n+1)],['W']*n,
        caption+' Uniform common sign with row and starting phase fixed. W advances the phase. The diagnostic tests positive C.')
for j,v in enumerate(read('region')):
    if j%3==1:continue
    p=v['p'];w=v['plans']
    sel=next((u for u in w if '--' in u[2]),w[0])
    strip('overlap13','u'+str(j),f"p = {p} · "+('isolated' if j%9<3 else 'paired' if j%9<6 else 'mixed')+(' · upper' if j%3==2 else ' · lower'),
          dict(j=j),sel[1:],'One component of the exact full target. Dots use the orientation before the fair sign.')
for j,row in enumerate(read('support')['examples'][:4]):
    for k in 'uv':
        w=row[k]
        strip('lag13',k+str(j),'Window '+str(row['n'])+' · '+k.upper(),dict(j=j,letter=k),[w,w,'+'*len(w)],'Same-window controls in the free graph. Neither word alone meets the constant-tail requirement.')
for p in (5,7,9,11,13):
    rows=[]
    for kind in (0,1):
        if not kind:w=['-'*(p-1)+'+',('+-'*p)[:p],('+-'*p)[1:p+1]]
        else:w=['+'+'-+'*((p-1)//2),'-'+'+'*(p-1),'+'+'-+'*((p-1)//2)]
        # The phase diagram studies the C trace only.
        strip('rank13',f'k{kind}p{p}',('Isolated defect' if kind else 'Odd interval')+f' · p = {p}',dict(kind=kind),[w[1]]*3,
              'Only the endpoint C is shown. The other question rows are not asserted for this trace on its own.')
save('paths',paths);save('menu',menus);save('demo',demo)
print('New studies',len(menus),'paths',len(paths),'ticks',sum(len(x['Y']) for x in paths.values()))

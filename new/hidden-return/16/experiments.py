from residual import *
sys.path.insert(0,str(Path('../04').resolve()))
from paths import path,matrices
paths={};demo={};menus={}
def add(mode,k,title,d,p):
    key=mode+'/'+k
    menus.setdefault(mode,{})[k]=title;demo[key]=d;paths[key]=p
def constant(labels,Y,act,caption):
    n=len(labels)
    return path(labels,[F(1,n)]*n,[matrices(n,lambda x:x)]*len(act),Y,act,caption)

D=read('residual')
for sample in D['samples'][:3]:
    p=sample['p'];T=2*p
    a,c,b=sample['plan'][0][1:]
    diag=constant(['+','−'],[[int(c[i%T]==v) for v in '+-'] for i in range(T+1)],['W']*T,
       'One component of the valid mixture with a fair common sign. The diagnostic is a positive C answer. The proof uses all components and phases.')
    for bad in [0,1]:
        add('joint16',('bad' if bad else 'yes')+str(p),('Broken i' if bad else 'Joint fit')+' · p = '+str(p),
            dict(p=p,bad=bad,words=[a,c,b]),diag)
    add('wave16','p'+str(p),'Prime '+str(p),dict(p=p,words=[a,c,b]),diag)
for k,r in read('aperture').items():
    for small in (True,False):
        s=r['select'] if small else r
        N=len(s['jobs'])
        Y=[[int(v[0][i]=='1') for v in s['words']] for i in range(N)]
        Y.append([int(any(v[2])) for v in s['words']])
        diag=constant(['Zeros','Stripes','Ones'],Y,['fold' if v<0 else 'read' for v in s['jobs']],
          'Equal weights on three preview preparations. Each stays fixed as an input index. The diagnostic is the next high packet, then a nonzero result. Prices and reference fidelity use the whole 1,024-input cube.')
        for mode in ['select16','return16']:
            add(mode,k+str(int(small)),k.title()+' · '+('selected taps' if small else 'all taps'),dict(k=k,small=small),diag)
        if k=='rim':
            slot=s['jobs'].index(3)
            paths16=[]
            for w,_,v in s['words']:
                word=w[:slot]+'!'+w[slot+1:];points=[0]
                for ch in word:points.append(s['gates'][ch][points[-1]])
                paths16.append([word,points,v])
            Y[slot]=Y[-1]=[0,0,0]
            add('select16','miss'+str(int(small)),'Rim · fault at tap 3 · '+('selected' if small else 'all taps'),
                dict(k=k,small=small,miss=paths16),constant(['Zeros','Stripes','Ones'],Y,
                ['flag' if i==slot else 'fold' if v<0 else 'read' for i,v in enumerate(s['jobs'])],
                'The original tap 3 returns a protected failure. A later valid suffix cannot repair the gap. The test is a high delivery, then a nonzero accepted verdict.'))
for j in range(2,8):
    T=2*j
    p=path([str(i) for i in range(j)],[F(1)]+[F(0)]*(j-1),[matrices(j,lambda x:(x+1)%j)]*T,
           [[int(i==0) for i in range(j)]]*(T+1),['a']*T,
           'The same delivery advances a counter. The diagnostic tests its blank point. A start verdict requires a separate distinction if every positive length is legal.')
    add('clock16','c'+str(j),str(j)+' points',dict(j=j),p)
save('paths',paths);save('menu',menus);save('demo',demo)
print('New studies',len(menus),'paths',len(paths),'ticks',sum(len(x['Y']) for x in paths.values()))

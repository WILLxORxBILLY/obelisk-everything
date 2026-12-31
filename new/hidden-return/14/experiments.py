from edge import *
from receipts import bit
sys.path.insert(0,str(Path('../04').resolve()))
from paths import path,matrices
paths={};demo={};menus={}
def add(mode,k,title,detail,labels,trans,Y,act,caption):
    key=mode+'/'+k
    menus.setdefault(mode,{})[k]=title;demo[key]=detail
    n=len(labels);M=[matrices(n,f) for f in trans]
    paths[key]=path(labels,[F(1,n)]*n,M,Y,act,caption)
I=lambda i:i
def action(i):return lambda x:x^i
for w,desc in [('0000','True inverses'),('1000','Bypass left'),('2000','Extra right'),('1100','Two bypasses'),('1200','Left then right'),('2100','Right then left'),('1212','Alternating'),('1122','Adjacent pairs')]:
    a=[x for i in w for x in [1,1^bit(int(i))]]
    add('return14','w'+w,desc,dict(w=w),['00','10','01','11'],[action(x) for x in a],[[1,0,0,0]]*9,
        ['W','U']*4,'A fixed fault stream with a uniform private register. The final diagnostic asks whether the private bits are both zero. The verifier receives differences only.')
for j,d in enumerate(read('receipts')['loss']):
    words=sorted(set(permutations(d['word'])));n=len(words[0])
    add('loss14','s'+str(j),'Unordered '+' · '.join(map(str,sorted(d['word']))),dict(j=j,words=words),[''.join(map(str,v)) for v in words],
        [I]*n,[[int(v[max(t-1,0)]==1) if t else 1 for v in words] for t in range(n+1)],['W,U']*n,
        'Uniform order within one fixed multiset. Hidden states are fault scripts. The diagnostic reports a left error at the selected round. At entry the query is constant.')
def strip(mode,k,title,meta,w,desc):
    n=len(w[0])
    add(mode,k,title,dict(meta,w=w),['sign +','sign -'],[I]*n,[[int(w[1][i%n]==s) for s in '+-'] for i in range(n+1)],['W']*n,
        desc+' The start phase is fixed for playback. The hidden common sign is fair. The diagnostic is positive C.')
for k,d in read('filters').items():
    if k=='layer':continue
    v=d.get('word',[0,3,5,4,6]);T=list(product((-1,1),repeat=3))
    w=list(map(signs,zip(*(T[i] for i in v))))
    strip('modes14',k,('Six dates · completion' if k=='good' else 'Five dates · fails'),dict(code=k),w,
          'A witness from the forced support. Correlations average over starting phase.')
for j,d in enumerate(read('windows')[:6]):
    strip('decay14','h'+str(d['h']),'Radius '+str(d['h']),dict(j=j),d['words'],
        'This trajectory is the long seam component. The lag chart uses the full mixture.')
for j,(x,p) in enumerate(read('face')['plans']):
    for i,z in enumerate(p):
        strip('face14',f'r{j}v{i}',f'Recipe {j+1} · '+('first' if not i else 'second')+' word',dict(j=j,i=i),z[1:],
          'One word from a balanced recipe. Both signs of C are used when the recipe is a pair.')
save('paths',paths);save('menu',menus);save('demo',demo)
print('New studies',len(menus),'paths',len(paths),'ticks',sum(len(x['Y']) for x in paths.values()))

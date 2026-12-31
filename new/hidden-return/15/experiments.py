from walk import *
sys.path.insert(0,str(Path('../04').resolve()))
from paths import path,matrices
paths={};demo={};menus={}
def add(mode,k,title,d,p):
    key=mode+'/'+k
    menus.setdefault(mode,{})[k]=title;demo[key]=d;paths[key]=p
Z=read('walk')['paths'];Q=read('margin')
def run(code,right=0):
    u=Z[code];n=u['n'];h=8;c=n//2-1
    V=dis(n);A,_,_=kernel(n);p=[F(r[right]) for r in u['mass'][0]]
    M=[[F(x) for x in row] for row in A.T.tolist()]
    y=[int(j<=c) for i,j in V]
    v=path([f'{i}{j}' for i,j in V],p,[M]*h,[y]*(h+1),['step']*h,
      'A hidden state ij is an unordered pair with i ≤ j. The lower plots follow the '+('crossed' if right else 'aligned')+' law. The diagnostic tests upper bin ≤ '+str(c)+'. The posterior uses that single final event.')
    assert all(row==[F(x[right]) for x in a] for row,a in zip(v['f'],u['mass']))
    return v
for code,u in Z.items():
    for j in [0,1]:
        label={'412':'I and II','402':'Late corner · 4'}.get(code,'Six bins · '+code[1:])
        add('fold15','s'+code+str(j),label+(' · crossed' if j else ' · aligned'),dict(code=code,j=j),run(code,j))
M,G=audit(6,6)
for k,name,v in [('installed','Installed',taps(5)),('fixed','Fixed sites',Q['fixed']),
    ('mobile','Moving sites',sorted(sum([u['taps'] for u in Q['parts']],[]))),('full','All readings',list(product(range(1,5),range(5))))]:
    for code in ('604','602'):
        A=[M[t][i,:] for t,i in v]
        r=[0]+[S.Matrix.vstack(*[a for a,(t,i) in zip(A,v) if t<=h]).rank() for h in range(1,5)]
        add('sense15',k+code,name+' · '+code[1:],dict(code=code,j=0,r=r,taps=v,k=k),run(code))
for k in ['601','602','604','613']:
    add('alias15','q'+k,'Square '+k[1:],dict(code=k,j=0),run(k))
for k in ('412','604'):
    add('state15','u'+k,k[0]+' bins',dict(code=k,j=0),run(k))
for k in ['hard','small']:
    v=read('phase')[k]
    for j,(p,a,c,b) in enumerate(v['plan']):
        n=len(a)
        q=path(['sign +','sign -'],[F(1,2)]*2,[matrices(2,lambda x:x)]*n,[[int(c[t%n]==x) for x in '+-']for t in range(n+1)],
            ['W']*n,'A single supported word with fixed phase and fair common sign. The diagnostic is positive C. The target averages all words and phases.')
        add('phase15',k+str(j),k.title()+' · row '+str(j+1),dict(k=k,j=j,p=p,w=[a,c,b]),q)
save('paths',paths);save('menu',menus);save('demo',demo)
print('New studies',len(menus),'paths',len(paths),'ticks',sum(len(x['Y']) for x in paths.values()))

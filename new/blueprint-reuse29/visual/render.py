"""Generate the two print plates and inline atlas from the neighbouring wiring replay."""
from pathlib import Path
import html,json
root=Path(__file__).resolve().parent
wiring=root.parent/'wiring'
ink='#132d42';teal='#00695e';coral='#ac3e1b';gold='#ffd677'
sea='#def3eb';warm='#ffeedf';fog='#eef3f6';gray='#476276';blue='#425999';white='#ffffff'
def read():
    g,c,a,s=[json.loads((wiring/(k+'.json')).read_text()) for k in ('graph','cover','actions','cycles')]
    rank=0;levels=[]
    for key,v in s['levels'].items():
        rank+=len(v['basis'])
        levels.append([int(key),len(v['cycles']),len(v['odd']),len(v['basis']),rank])
    return dict(g=g,a=a,levels=levels,examples=c['examples'],paths=c['paths'],lift=len(c['lift']),
                defects=s['separating_pentagons'],alts=s['alternatives'])
class Fig:
    def __init__(self,title,letter):
        self.cmd=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1120 790" role="img" aria-label="'+title+'" font-family="DejaVu Sans, sans-serif"><title>'+title+'</title>']
        self.box(0,0,1120,790,white,0);self.box(0,0,1120,104,ink,0)
        self.t(34,33,'BLUEPRINT 30    /    '+letter,15,gold,700)
        self.t(34,79,title,31,white,700)
    def box(self,x,y,w,h,c= fog,r=9):
        self.cmd.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{c}"/>')
    def t(self,x,y,s,size=17,c=ink,b=400,a='start'):
        self.cmd.append(f'<text x="{x}" y="{y}" fill="{c}" font-size="{size}" text-anchor="{a}" font-weight="{b}">{html.escape(str(s))}</text>')
    def l(self,x,y,u,v,c=gray,w=2):
        self.cmd.append(f'<path d="M{x} {y}L{u} {v}" stroke="{c}" stroke-width="{w}" fill="none"/>')
    def bits(self,x,y,b,c=teal):
        for i in range(8):
            self.box(x+17*i,y,14,18,c if b>>i&1 else '#d5e0e4',2)
    def result(self):return ''.join(self.cmd)+'</svg>\n'

def frame(D):
    F=Fig('One sign on unique links, 24 directions with fresh choices','A   /   LIFT AND RETURN')
    g=D['g'];a=D['a'];W=sorted(a['witnesses'],key=lambda t:t['bit'])[0]
    for j,(value,key,sub) in enumerate([('81','ternary words','4 ordered letters'),('402','unique links','one minimum each'),
                                      (str(D['lift']),'lifted states','2 states per word'),('322','cycle dimensions','402 − 81 + 1')]):
        x=32+j*267
        F.box(x,123,254,99,fog);F.t(x+17,162,value,30,teal,700)
        F.t(x+17,185,key,16,ink,700);F.t(x+17,207,sub,15,gray)
    F.t(33,259,'A   /   Two equal-cost routes to 1111',19,ink,700)
    F.t(580,259,'B   /   Which cycles certify the action?',19,ink,700)
    F.box(32,278,512,200,fog);F.box(577,278,510,200,fog)
    xy={0:(94,369),1:(247,311),80:(247,425),40:(420,369)}
    for ex,col in zip(D['examples'][:2],[coral,teal]):
        u,v,z=ex['vertices']
        F.l(*xy[u],*xy[v],col,4);F.l(*xy[v],*xy[z],col,4)
        F.t(309,xy[v][1]+3,'× 3   '+format(ex['raw']&255,'08b'),15,col,700)
    for node,(x,y) in xy.items():
        F.box(x-37,y-17,74,34,ink,6);F.t(x,y+6,g['vertices'][node],18,white,700,'middle')
    F.t(49,466,'12 elementary actions each. All 24 bits differ.',16,ink)
    for x,v in zip([596,672,775,878,980],['Length','Count','Reverse','Added','Rank']):
        F.t(x,308,v,15,gray,700)
    for j,row in enumerate(D['levels']):
        y=342+j*39
        for i,(x,z) in enumerate(zip([596,672,775,878,980],row)):
            F.t(x,y,f'{z:,}',18,teal if i==4 else ink,700 if i==4 else 400)
        F.box(596,y+8,461,6,'#cbd9e3',2);F.box(596,y+8,round(461*row[-1]/322,1),6,teal,2)
    F.t(596,466,'Three independent gaps remain after length four.',15,ink)
    F.t(33,516,'C   /   One repeat changes the outcome',19,ink,700)
    F.box(32,535,1055,189,fog)
    for j,(v,mask) in enumerate(zip(W['route'],W['trace'])):
        x=57+208*j
        F.t(x,563,g['vertices'][v],17,ink,700)
        if j<len(W['edges']):
            F.t(x+64,563,'→  '+''.join(map(str,W['choices'][j]))+'  →',15,coral if j in (1,2) else gray,700)
        for k in range(3):
            F.bits(x,577+22*k,(mask>>(8*k))&255,coral if j==4 else teal)
    F.t(56,675,'Each eight-cell strip is one sector. Matching indices are zero-based. Bit 0 is at left.',16,gray)
    F.t(56,703,'Edge 166 takes 222 then 122. Binding 222 on both traversals returns zero instead.',16,ink,700)
    F.t(32,758,'The fresh menu adds 180 links with 27 choices each. Four of these links suffice for all 24 unit returns.',17,teal,700)
    return F.result()

def gadget():
    F=Fig('One stored interval implements a forbidden pair','B   /   LENGTH-TWO COMPILER')
    F.t(33,145,'1   /   Read the same stop at two thresholds',20,ink,700)
    F.t(580,145,'2   /   Compare at the same site',20,ink,700)
    F.box(32,166,512,282,fog);F.box(577,166,510,282,fog)
    F.t(50,200,'Contents of a length-two interval',17,gray,700)
    for x,name in [(56,'Stop j'),(171,'Site a'),(293,'Site a + 1')]:F.t(x,236,name,16,ink,700)
    for j in range(3):
        y=249+44*j
        F.t(76,y+25,j,20,ink,700)
        for b,x in enumerate([164,287]):
            active=j>b
            F.box(x,y,108,35,teal if active else white,5)
            F.t(x+54,y+24,int(active),18,white if active else ink,700,'middle')
    F.t(56,403,'Pin the second bit of each vertex stop to zero.',16,ink)
    F.t(56,429,'The first bit then encodes the vertex value.',16,ink)
    F.t(596,201,'One edge stop k serves both comparisons.',17,gray,700)
    for j,(name,a,target) in enumerate([('u',1,1),('v',0,0)]):
        y=223+j*93
        F.t(597,y+20,'Vertex '+name,16,ink,700);F.t(597,y+57,'Edge k',16,ink,700)
        for l,start in enumerate([1,a]):
            for t in range(3):
                active=t in (start,start+1)
                color=(teal if l==0 else blue) if active else '#d9e4eb'
                F.box(684+73*t,y+37*l,69,30,color,4)
                if active:F.t(718+73*t,y+21+37*l,'≥ '+str(t-start+1),15,white,700,'middle')
        F.t(927,y+39,'XOR = '+str(target),17,coral,700)
    F.l(754,215,754,388,coral,2);F.l(828,215,828,388,coral,2)
    F.t(596,428,'The middle column is the common observation site.',16,ink)
    F.t(32,481,'3   /   Enforce [k ≥ 1] = 1 − u and [k ≥ 2] = v',20,ink,700)
    for j,(u,v) in enumerate([(0,0),(0,1),(1,0),(1,1)]):
        x=32+j*267
        K=[k for k in range(3) if (k>=1)==1-u and (k>=2)==v]
        F.box(x,503,254,156,sea if K else warm)
        F.t(x+19,535,f'u = {u}     v = {v}',18,ink,700)
        F.t(x+19,569,f'Required bits   {1-u} {v}',17,gray)
        F.t(x+19,618,'k = '+str(K[0]) if K else 'No such stop',22,teal if K else coral,700)
    F.t(33,696,'Every permitted pair has exactly one extension. The pair (1, 1) would need bits (0, 1).',18,ink,700)
    F.t(33,729,'If the two reads use different edge stops, (1, 1) passes with k = 0 and k′ = 2.',17,coral)
    F.t(33,761,'Reuse at a shifted origin is a declared capability. The equations alone do not install that capability.',16,gray)
    return F.result()
def generate():
    D=read()
    j=json.dumps(D,sort_keys=True,separators=(',',':'))
    app=(root/'page.in').read_text().replace('__DATA__',j).replace('__CODE__',(root/'atlas.js').read_text())
    return {'index.html':app,'wiring.svg':frame(D),'compiler.svg':gadget()}
if __name__=='__main__':
    for k,s in generate().items():(root/k).write_text(s)

from pathlib import Path
import json,sys,shutil,os
D=Path(__file__).resolve().parent
B=json.loads((D/'../../blueprint-derive/contract.json').read_text())['form']
def eta(x,y):return sum(((1<<i|r&((1<<i)-1))&y).bit_count() for i,r in enumerate(B) if x>>i&1)%2
f={k:list(map(int,v.split())) for k,v in zip('EU',(D/'../generated/bases.txt').read_text().splitlines(),strict=True)}
f.update(form=B,q=[eta(i,i) for i in range(256)])
html=(D/'page.html').read_text().replace('=DATA,','='+json.dumps(f)+',')
part=['<svg xmlns="http://www.w3.org/2000/svg" width="1240" height="900" viewBox="0 0 1240 900"><title>One-sided challenge</title><rect width="1240" height="900" fill="#f7f6f0"/>']
navy='#102e41';green='#066957';red='#ad3413'
def text(x,y,t,k=24,c=navy,f='sans-serif'):
    part.append(f'<text x="{x}" y="{y}" font-size="{k}" fill="{c}" font-family="{f}">{t}</text>')
def rect(x,y,w,h,c):part.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="8" fill="{c}"/>')
text(52,54,'OBELISK  /  BLUEPRINT 35   ·   04  ONE-SIDED INTERVENTION',20,green)
text(52,126,'Every one-read solution computes charge',46,navy,'serif')
text(52,178,'Bank E. The left stays fixed only on separate residents with exclusive right access.',24)
rect(52,210,1135,127,navy)
for j in range(4):
    x=100+j*270
    text(x,253,'TURNS '+str(2*j+1)+'–'+str(2*j+2),19,'#81e6c6')
    text(x,304,' → '.join(map(str,f['E'][j*2:j*2+2])),31,'white','monospace')
text(52,393,'Actual input',21,green)
for j in range(4):text(453+j*132,393,'Read '+str(j+1),21,green)
text(990,393,'Four-read OR',21,green)
for i,(v,m,t) in enumerate([(1,1,'Charged 1 · split'),(65,1,'Uncharged 65 · split'),(1,0,'Charged 1 · shared'),(1,0,'Charged 1 · mirrored')]):
    y=456+i*74;z=v;bits=[]
    for a in f['E']:
        if eta(a,z)^eta(z,a):z^=a
        bits.append(m*(eta(v,z)^eta(z,v)))
    text(52,y,t,25)
    for j,h in enumerate(bits[1::2]):
        rect(456+j*132,y-35,68,48,green if h else '#dce6e1')
        text(482+j*132,y,str(h),26,'white' if h else navy,'monospace')
    text(995,y,'Split' if any(bits[1::2]) else 'Silent',24,green if any(bits[1::2]) else navy)
text(52,761,'8 forward turns   /   8 inverse turns   /   16 prepared products in E, 14 in U',26,green)
text(52,815,'At turn 8 the relative bit equals charge on a split. Earlier comparisons prevent cancellation.',22)
text(52,853,'If every write is mirrored, all four comparisons remain silent.',22,red)
svg='\n'.join(part)+'</svg>\n'
for p,t in [('index.html',html),('blind.svg',svg)]:
    if '--build' in sys.argv:(D/p).write_text(t)
    assert (D/p).read_text()==t
if '--browser' in sys.argv:
    from playwright.sync_api import sync_playwright
    with sync_playwright() as ps:
        b=ps.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
        q=b.new_page();errors=[]
        q.on('pageerror',lambda e:errors.append(str(e)))
        q.set_content(html)
        q.evaluate("""()=>{for(let b of ['E','U'])for(let v=0;v<256;v++)for(let m of ['split','alias','mirror']){
            let {states:s,reads:r}=sim(b,m,v)
            if(s[16][0]!==v||s[16][1]!==v||r[3]!==+(m==='split'&&D.q[v])||r.some(Boolean)!==(m==='split'&&v!==0))throw Error('invariant')
        }}""")
        for w in (320,390,768,1280):
            q.set_viewport_size(dict(width=w,height=940));q.click('#cold')
            assert q.locator('#cards b').all_text_contents()==['1','0','0','0']
            q.click('#undo');q.click('#perfect')
            assert 'split' not in q.inner_text('#answer')
            assert q.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
            q.click('#cold')
            if '--build' in sys.argv and w==1280:q.screenshot(path='/tmp/blind-panel.png',full_page=True)
        q.set_viewport_size(dict(width=1240,height=900))
        q.set_content('<style>body{margin:0}</style>'+svg)
        assert q.evaluate('''()=>Array.from(document.querySelectorAll("text")).every(t=>{let r=t.getBoundingClientRect();return r.x>=0&&r.right<=1240&&r.bottom<=900})''')
        if '--build' in sys.argv:q.screenshot(path='/tmp/blind-plate.png')
        assert not errors,errors
        b.close()
        print('1536 blind schedules with return, four viewports and blind plate passed.')

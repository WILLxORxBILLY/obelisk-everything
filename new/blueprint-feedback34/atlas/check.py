"""Deterministic regeneration, algebra and optional local Chromium replay."""
import argparse,os,shutil
from pathlib import Path
from build import home,data,example,charts,lin,syn
parser=argparse.ArgumentParser()
parser.add_argument('--browser',action='store_true')
parser.add_argument('--shots',type=Path)
a=parser.parse_args()
files=charts()
for name,s in files.items():assert (home/name).read_text()==s,name
d=data()
y1,y2,x,k,w=example(d)
for i in range(29):
    received=w^((1<<i)>>1)
    s=syn(d['H'],received)
    j=d['H'].index(s)+1 if s else 0
    assert i==j
    corrected=received^((1<<j)>>1)
    assert lin(d['recv'],corrected)==k|(x<<17)|((x^5)<<20)
print('Atlas and plates match. Sample received history',y2,'all 29 channels correct.')
if a.browser:
    from playwright.sync_api import sync_playwright
    if a.shots:a.shots.mkdir(parents=True,exist_ok=True)
    with sync_playwright() as ps:
        b=ps.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
        p=b.new_page()
        p.set_default_timeout(6000)
        errors=[]
        p.on('pageerror',lambda e:errors.append(str(e)))
        p.on('request',lambda r:errors.append(r.url))
        p.set_content(files['index.html'])
        assert not errors,errors
        p.evaluate('''()=>{
           for(let bank of ['E','U'])for(let x=0;x<8;x++)for(let v=1;v<=7;v++)intervene(bank,x,v)
           for(let key of D.live)for(let x=0;x<8;x++)for(let v=0;v<=7;v++){
             let raw=D20(D15(key+(x<<8))^flip(x))^flip((3*v%21)),u=apply(D.fromRaw,raw)
             let j=u|((v^(u>>17))<<20),w=apply(D.send,j)
             for(let i=0;i<=28;i++){
                let r=decode(w^flip(i))
                require(r.valid&&r.y===raw&&r.j===i&&r.b===(3*v%21)&&r.l===x&&r.q===key+(x<<8)&&(r.x^r.z)===v)
             }
           }
        }''')
        print('112 signed routes and 428,736 decoder cases passed.')
        for width in [320,390,768,1280]:
            p.set_viewport_size(dict(width=width,height=920))
            p.click('#reset')
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
            if a.shots and width in [390,1280]:p.screenshot(path=a.shots/f'page{width}.png',full_page=True)
            for l,total in enumerate([28,31,35,38,41,44,48,54,60,66,72,78,84,90,96],2):
                p.select_option('#nwin',str(l))
                assert p.locator('#cost strong').nth(2).inner_text()==str(total)
                assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
            p.select_option('#bank','U')
            p.select_option('#vector','7')
            p.select_option('#key','1')
            p.select_option('#e2','20')
            p.click('#undo');assert 'after inverse' in p.inner_text('#phase').lower()
            p.click('#again')
            p.click('#clear');p.click('#answers button:last-child')
            assert 'Correct position 28' in p.inner_text('#result')
            responses=[]
            for j in range(4):
                p.locator('#world button').nth(j).click()
                responses.append(p.inner_text('#result'))
            assert responses[:2]==responses[2:] and responses[0]!=responses[1]
            p.click('#bad')
            assert 'verdict has reversed' in p.inner_text('#warn')
            print('Viewport',width,'checked')
        for f in ('price.svg','contact.svg'):
            p.set_viewport_size(dict(width=1240,height=900))
            p.set_content('<style>body{margin:0}</style>'+files[f])
            bad=p.evaluate('''()=>Array.from(document.querySelectorAll("text")).filter(t=>{let r=t.getBoundingClientRect();return r.left<0||r.right>1240||r.top<0||r.bottom>900}).map(t=>t.textContent)''')
            if a.shots:p.screenshot(path=a.shots/(f+'.png'))
            assert not bad,bad
        assert not errors,errors
        b.close()
        print('Both plates and offline execution passed.')


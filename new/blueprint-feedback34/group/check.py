"""Offline, deterministic allocation atlas from the compiled gates and Core classes."""
from pathlib import Path
import os,shutil,json,argparse
root=Path(__file__).resolve().parent
def render():
    def read(name):
        return json.loads((root.parent/'generated'/(name+'.json')).read_text())
    D={}
    for key in ('Near','Clique'):
        data=read(key+'Plan') | read(key+'Run')
        data['m']=data['n']-27
        D[key.lower()]=data
    html=(root/'page.html').read_text().replace('__DATA__',json.dumps(D,separators=(',',':')))
    ink='#102e41';clay='#a33720';sea='#066957'
    out=['<svg xmlns="http://www.w3.org/2000/svg" width="1240" height="900" viewBox="0 0 1240 900"><title>Three labels and one new pair</title><rect width="1240" height="900" fill="#f7f6f0"/>']
    def label(x,y,text,size=23,color=ink,font='sans-serif',anchor='start'):
        out.append(f'<text x="{x}" y="{y}" font-family="{font}" font-size="{size}" fill="{color}" text-anchor="{anchor}">{text}</text>')
    def line(x,y,u,v,c,w=2,extra=''):
        out.append(f'<path d="M{x} {y} L{u} {v}" fill="none" stroke="{c}" stroke-width="{w}" {extra}/>')
    label(54,50,'OBELISK    /    BLUEPRINT 34      +      BOUNDARY ALLOCATION',18,sea,'monospace')
    label(54,121,'One more pair costs two more reads',54,ink,'serif')
    label(54,167,'Nine sites share three labels. Each of two later supports must answer for any site in its label.',23)
    for j,d in enumerate(D.values()):
        x=54+j*585
        out.append(f'<rect x="{x}" y="204" width="548" height="490" rx="16" fill="white" stroke="#b6c8c1"/>')
        label(x+25,247,['Missing pair {2, 3}','All pairs among 0–3'][j],29,ink,'serif')
        pts=[(x+55+120*(i%2),303+104*(i//2)) for i in range(4)]
        for i in range(4):
            for k in range(i+1,4):
                full=(1<<i | 1<<k) in d['supports']
                line(*pts[i],*pts[k],clay if i==2 and full else ('#b6c8c1' if not full else ink),5 if i==2 and full else 3,'' if full else 'stroke-dasharray="8 6"')
        for i,(a,b) in enumerate(pts):
            c=next(k for k,G in enumerate(d['partition']) if i in G)
            out.append(f'<circle cx="{a}" cy="{b}" r="21" fill="{[sea,ink,"#744b79"][c]}"/>')
            label(a,b+7,str(i),21,'white','monospace','middle')
        label(x+245,291,'Sites per label',18,sea)
        for i,g in enumerate(d['partition']):
            label(x+245,332+i*42,'L'+str(i)+'    '+' · '.join(map(str,g)),22,[sea,ink,'#744b79'][i],'monospace')
        line(x+25,457,x+523,457,'#d2ddd7')
        label(x+25,491,'Largest set of required patterns',20)
        label(x+25,538,'000   100   010   001',24,ink,'monospace')
        if j: label(x+384,538,'+ 110',24,clay,'monospace')
        label(x+25,582,['Four patterns fit five bits.','Five patterns require six bits.'][j],22)
        label(x+25,657,['5 + 5 + 5 = 15','5 + 6 + 6 = 17'][j],39,[sea,clay][j],'monospace')
    label(54,749,'Why the lengths jump',32,ink,'serif')
    label(54,794,'A shared label now contains a legal pair. Its joint hit adds a pattern beyond zero and the three singletons.',21)
    label(54,828,'One false reply requires distance three. The receiver recovers the label from the three blocks together.',21)
    label(54,864,'Domains include the empty set, every singleton and all drawn solid edges. Isolated sites 4–8 appear in the labels.',17,sea)
    return {'price.svg':'\n'.join(out+['</svg>','']),'index.html':html}
if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--write',action='store_true')
    parser.add_argument('--browser',action='store_true')
    args=parser.parse_args()
    files=render()
    for n,v in files.items():
        if args.write:(root/n).write_text(v)
        assert (root/n).read_text()==v,n
    if args.browser:
        from playwright.sync_api import sync_playwright
        with sync_playwright() as pw:
            b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
            p=b.new_page();p.set_default_timeout(5000)
            errors=[]
            p.on('pageerror',lambda e:errors.append(str(e)))
            p.on('request',lambda r:errors.append(r.url))
            p.set_content(files['index.html'])
            assert not errors,errors
            assert p.evaluate("""()=>{let n=0;for(let c of Object.values(D))for(let x=0;x<9;x++)for(let u of c.supports)for(let v of c.supports)for(let f=-1;f<c.m;f++){
             let [w,t,s,h,k,e]=run(c,x,u,v,f)
             if(s!==x||e!==f||h!==(u>>x&1)||k!==(v>>x&1)||!c.partition[t].includes(x)) throw Error('gate mismatch')
             n++
            }return n}""")==73872
            for w in [320,390,768,1280]:
                p.set_viewport_size(dict(width=w,height=920))
                for name,m in [('near',15),('clique',17)]:
                    p.click('#'+name)
                    p.select_option('#x','8')
                    p.select_option('#u','256')
                    p.click('#wire div:last-child button:last-child')
                    assert 'at position '+str(m) in p.inner_text('#result')
                    assert '1 / 0' in p.inner_text('#result')
                    assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
                    p.click('#reset')
            p.set_viewport_size(dict(width=1240,height=900))
            p.set_content('<style>body{margin:0}</style>'+files['price.svg'])
            assert p.evaluate('''()=>Array.from(document.querySelectorAll("text")).every(t=>{let b=t.getBoundingClientRect();return b.left>=0&&b.right<=1240&&b.bottom<900})''')
            assert not errors,errors
            b.close()
    print('Allocation atlas regenerated'+(', both circuits passed 73872 cases and four viewports' if args.browser else ''))

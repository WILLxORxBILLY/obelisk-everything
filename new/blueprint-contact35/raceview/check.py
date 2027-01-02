"""Generate standalone relay atlas from the synthesized words and check both charts."""
import json,argparse,os,shutil
from pathlib import Path
here=Path(__file__).resolve().parent
D=json.loads((here.parent/'generated/relay.json').read_text())
def B(x,y):return (((x&5)<<1 | (x&10)>>1)&y).bit_count()&1
def T(x,y):return y^x if B(x,y) else y
def exits(name):
    word=D[name]
    result=[]
    for l in [2,3]:
        row=[]
        for gap in range(len(word)+1):
            v=1
            for j,k in enumerate(word):
                if j==gap:v=T(3,v)
                v=T(k or l,v)
            if gap==len(word):v=T(3,v)
            assert v==D[name+'Exits'][l-2][gap]
            z=T(v,1)
            row.append((B(v,z),B(v,T(3,z))))
        result.append(row)
    assert [sum(not a[t] for row in result for a in row) for t in (0,1)]==([5,0] if name=='stable' else [0,0])
    return result
def plate():
    out=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1240 900" width="1240" height="900"><title>Four-role relay under a moving pulse</title>']
    ink='#102e41';sea='#066957';fire='#a8371b';bg='#f7f6f0';mut='#4b6572'
    def rect(x,y,w,h,c,r=0):out.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{c}" rx="{r}"/>')
    def text(x,y,v,s=20,c=ink,f='sans-serif',w=400,m='start'):out.append(f'<text x="{x}" y="{y}" font-size="{s}" fill="{c}" font-family="{f}" font-weight="{w}" text-anchor="{m}">{v}</text>')
    rect(0,0,1240,900,bg)
    text(54,50,'OBELISK   /   BLUEPRINT 35   ·   03   RELAY',19,sea,w=700)
    rect(54,73,1132,1,'#b6cac2')
    text(54,132,'The cost of reading immediately',50,ink,'serif')
    text(54,175,'Four roles begin at grade 1. Each receives a pulse by grade 3. The final role waits for the last cross.',22)
    rect(54,205,1132,105,ink,10)
    for i,(u,v) in enumerate([('0  →  1','First cross'),('1  →  2','Moving relay'),('2  →  3','Read at gate'),('3  pulses','Read again')]):
        x=91+282*i
        text(x,245,u,23,'#86e6c6','monospace',600)
        text(x,284,v,25,'white')
    for name,y in [('stable',357),('race',552)]:
        n=len(D[name]);R=exits(name)
        text(54,y,str(n)+' interior turns',31,ink,'serif')
        text(398,y-3,('5 misses in 18 schedules' if name=='stable' else '0 misses in 92 schedules'),22,fire if name=='stable' else sea,w=600)
        for j,row in enumerate(R):
            text(54,y+47+j*41,'Left '+str(j+2),19,ink,'monospace')
            for k,(r,s) in enumerate(row):
                x=160+22*k
                rect(x,y+24+j*41,19,31,sea if r else fire,3)
                if n==8 or k%5==0:text(x+9,y+126,k,16,mut,'monospace',400,'middle')
    rect(54,713,1132,1,'#b6cac2')
    rect(54,739,18,20,sea,3);text(82,756,'Positive gate read',19)
    rect(300,739,18,20,fire,3);text(329,756,'Zero gate read',19)
    text(570,756,'Horizontal axis · gap of the incoming pulse on role 2',19)
    text(54,806,'After the last pulse both words detect all tested splits. A fully aligned substitute still gives two zeros.',21)
    text(54,852,'Counts exclude four pulses, two crosses, preparation, readout and reversal. The longer word protects either read.',18,sea,w=600)
    return '\n'.join(out+['</svg>',''])
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--write',action='store_true')
    p.add_argument('--browser',action='store_true')
    p.add_argument('--shots',type=Path)
    args=p.parse_args()
    files={'relay.svg':plate(),'index.html':(here/'page.html').read_text().replace('RELAY_JSON',json.dumps(D,separators=(',',':')))}
    for name,s in files.items():
        if args.write:(here/name).write_text(s)
        assert (here/name).read_text()==s
    print('Relay atlas regenerated. Independent gap sweeps matched both words.')
    if args.browser:
        from playwright.sync_api import sync_playwright
        with sync_playwright() as p:
            b=p.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
            q=b.new_page()
            errors=[]
            q.on('pageerror',lambda e:errors.append(str(e)))
            q.on('request',lambda r:errors.append(r.url))
            q.set_default_timeout(6500)
            q.set_content(files['index.html'])
            assert not errors,errors
            if args.shots:args.shots.mkdir(parents=True,exist_ok=True)
            q.evaluate("""()=>{
             for(let tag of ['E','U'])for(let k of ['stable','race']){
               let W=D[k]
               for(let l of [2,3])for(let g=0;g<=W.length;g++){
                  let r=simulate(tag,W,l,g)
                  require(r.gate[2]===D[k+'Exits'][l-2][g]&&r.de===1)
                  require(r.im===+(k==='race'||(l===2?![6,7].includes(g):![5,6,7].includes(g))))
               }
               for(let mode of ['alias','mirror']){
                   let r=simulate(tag,W,2,0,mode);require(r.im===0&&r.de===0)
               }
             }}""")
            for width in [320,390,768,1280]:
                q.set_viewport_size(dict(width=width,height=940));q.click('#reset')
                assert q.locator('.miss').count()==5
                q.select_option('#bank','U')
                q.click('#heat button[data-l="3"][data-i="5"]')
                assert q.locator('#out .bad').count()==1
                q.select_option('#when','1')
                assert q.locator('.miss').count()==0
                q.select_option('#w','race');q.select_option('#when','0')
                q.click('#heat button[data-l="2"][data-i="45"]')
                q.click('#trail button:last-child')
                q.click('#mirror')
                assert 'Readings 0 and 0' in q.inner_text('#ctrl')
                assert q.locator('.miss').count()==0 and q.locator('#heat button').count()==92
                assert q.evaluate('document.documentElement.scrollWidth<=innerWidth')
                if args.shots and width==1280:q.screenshot(path=args.shots/'relay.png',full_page=True)
            q.set_viewport_size(dict(width=1240,height=900))
            q.set_content('<style>body{margin:0}</style>'+files['relay.svg'])
            assert q.evaluate('''()=>Array.from(document.querySelectorAll("text")).every(t=>{let r=t.getBoundingClientRect();return r.x>=0&&r.right<=1240&&r.bottom<=900})''')
            if args.shots:q.screenshot(path=args.shots/'relay-plate.png')
            assert not errors,errors
            b.close()
            print('220 chart schedules and 8 controls passed, including inverse, charge and four viewport checks.')

"""Cross-check the compiler and inspect the standalone visual outputs."""
from build import build,pdf,HERE
from pathlib import Path
import argparse,subprocess,re,shutil,xml.etree.ElementTree as ET
INSPECT="""()=>{
 let err=[]
 if(document.documentElement.scrollWidth>innerWidth)err.push("page overflow "+innerWidth)
 for(const s of document.querySelectorAll('svg')){
   const els=Array.from(s.querySelectorAll('text')).map(t=>[t.textContent,t.getBBox()])
   for(const [i,[msg,r]] of els.entries()){
      if(r.x<0||r.y<0||r.x+r.width>508||r.y+r.height>412)err.push("overflow "+msg)
      for(const [other,u] of els.slice(i+1)){
        if(r.x<u.x+u.width&&u.x<r.x+r.width&&r.y<u.y+u.height&&u.y<r.y+r.height)
            err.push("overlap "+msg+" + "+other)
      }
   }
 }
 return err
}"""
def browser(html,document,snap):
    from playwright.sync_api import sync_playwright
    errors=set()
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
        q=b.new_page(offline=True,viewport={'width':1210,'height':960})
        q.set_default_timeout(20000)
        q.on('pageerror',lambda e:errors.add(str(e)))
        q.on('request',lambda r:errors.add(r.url))
        q.set_content(html)
        def inspect():errors.update(q.evaluate(INSPECT))
        def pic(name):
            if snap:
                snap.mkdir(exist_ok=True,parents=True)
                q.screenshot(path=snap/(name+'.png'),full_page=True)
        def shown(t):return t in q.locator('#fig').inner_text()
        def click(i):q.click('#'+i);inspect()
        def pick(i,n):q.select_option('#'+i,str(n));inspect()
        inspect()
        assert not errors,errors
        assert shown('roster E')
        pick('roster',1);assert shown('roster U')
        click('turn2');assert shown('Silent write')
        click('mode1');pick('layout',9);assert shown('Counterfactual layout')
        click('next');assert shown('horizon 6')
        click('ex1');assert shown('horizon 1')
        click('ex2');assert shown('No separating')
        click('ex3');assert shown('horizon 0')
        pick('left',0);pick('right',2);assert shown('horizon 1')
        click('view1');assert shown('Minimum 7 probes')
        click('p4');assert shown('Missing')
        click('zero');assert shown('Collision survives')
        pick('purpose',2);assert shown('Minimum 5 probes')
        click('every');click('inspect');assert shown('Shortest separation')
        click('view2');click('compose');assert shown('453') and shown('denied')
        pick('outer',0);pick('post',-1);pick('fb',0);assert shown('164 / open')
        click('closureOnly');click('h3');click('witness');assert shown('horizon 3')
        click('view3');assert shown('inversion bit 0')
        click('flip');assert shown('inversion bit 1')
        click('nextsplit')
        click('view4');assert shown('Recovered C')
        click('net');assert shown('47 output bits')
        click('pop');assert shown('grade   195') or q.evaluate("o.live[0]===195")
        click('terminal');click('net');assert shown('Recovered C')
        for _ in range(9):click('pop')
        assert shown('Root only')
        click('pop');assert shown('Pop denied')
        click('preE');click('send4');assert shown('committed miss')
        click('send4');assert shown('E denied')
        click('pop');assert shown('Pop E')
        pick('g',128);pick('c',58);assert shown('Decoded prefix')
        click('view5');assert shown('2 permitted offers')
        click('forced');assert shown('1 permitted offer')
        click('test');assert shown('ABCD')
        click('view5');click('none');assert shown('0 permitted offers')
        click('view6');click('u0');pick('fault',9);assert shown('entry sign 0')
        click('reset');assert shown('entry sign 1')
        for width in [320,375,430,600,768,854,1040,1440]:
            q.set_viewport_size({'width':width,'height':980})
            for i in range(8):
                q.evaluate('(k)=>{o=defaults(order[k]);paint()}',i)
                inspect()
                if width==1440:pic(str(i+1))
            if width==375:
                q.evaluate('o=defaults(0);paint()')
                pic('mobile')
        errors.update(q.evaluate("""()=>{
          const errors=new Set(),test=()=>{paint();for(const err of ("""+INSPECT+""")())errors.add(err)}
          o=defaults(2);o.slots=true
          for(const v of [[0,0,1,-1],[1,1,3,1],[term[0],4,4,0]]){[o.context,o.f,o.g,o.r]=v;test()}
          o=defaults(4);o.circuit=true
          for(const r of R.slice(0,30)){o.live=[r.g,r.c];test()}
          for(const r of R){
            o=defaults(4);o.live=[r.g,r.c];test()
          }
          for(const n of order){
            o=defaults(n)
            if(n===0)for(let k=-1;k<W.length;k++){pairPick(...splitAt(k));test()}
            if(n===1)for(let k=0;k<3;k++)for(let m of [0,511,...requirements[k].opts]){o.target=k;o.probe=m;test()}
            if(n===2)for(let k=0;k<W.length;k++){o.horizon=k;test()}
            if(n===3)for(const s of slices){o.sign=s[0];test()}
            if(n===5)for(let j=0;j<4;j++){o.open=ix.find(k=>roleCard(k)===j);test()}
            if(n===6)for(const u of [0,1]){o.u=u;test()}
            if(n===7)for(const t of ['E','U'])for(let i=0;i<12;i++)for(let d of [0,1]){
                o.roster=t;o.layout=i;o.mode=d;o.timing=i%8;test()
            }
          }
          return [...errors]
        }"""))
        pdf(q,document)
        b.close()
    assert not errors,sorted(errors)[:10]
    print('Offline Chromium checks passed · eight views, eight screen widths, text bounds, all 231 grades and codes, admission and denial, 8-page PDF.')
if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--browser',action='store_true')
    ap.add_argument('--snapshots',type=Path)
    a=ap.parse_args()
    js,out,document=build()
    for f,v in out.items():
        assert (HERE/f).read_bytes()==v.encode(),f
        if f.endswith('.svg'):ET.fromstring(v)
    assert len(re.findall(rb'/Type\s*/Page\b',(HERE/'plates.pdf').read_bytes()))==8
    subprocess.run(['node'],input=js+(HERE/'check.js').read_text(),text=True,cwd=HERE,check=True)
    if a.browser or a.snapshots:browser(out['index.html'],document,a.snapshots)


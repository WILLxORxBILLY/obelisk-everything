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
        click('u');assert shown('Ordered bank U')
        click('k2');click('next');assert shown('dead after payment')
        click('live');assert shown('ADMIT')
        click('tab2');assert shown('28');click('big')
        click('tab3');click('ex0');assert shown('Recovered B')
        click('ex1');assert shown('Recovered A')
        click('ex2');click('pE');assert shown('E committed with')
        click('pE');assert shown('E denied')
        click('pop');assert shown('Popped E')
        click('tab4');assert shown('Equivalent')
        click('pair1');assert shown('opposite parity')
        click('pair2');assert shown('different start domain')
        click('pair3');assert shown('different histogram')
        click('pair4');assert shown('both impossible')
        click('tab5');click('huge')
        click('tab6');click('impossible');assert shown('0 of 16')
        click('tab7');pick('n',96)
        for width in [320,375,430,600,768,854,1040,1440]:
            q.set_viewport_size({'width':width,'height':980})
            for i in range(8):
                q.evaluate('(k)=>{o=base(k);paint()}',i)
                inspect()
                if width==1440:pic(str(i+1))
        errors.update(q.evaluate("""()=>{
          const errors=new Set(),test=()=>{paint();for(const err of ("""+INSPECT+""")())errors.add(err)}
          o=base(3)
          function travel(s){o.s=s;test();for(let a of alphabet){let t=push(s,a);if(t)travel(t)}}
          travel(start())
          o=base(4)
          for(let x of ['E','ABBA','DDDCBAABC','AAAA','ABC','']){o.x=x;test()}
          return [...errors]
        }"""))
        pdf(q,document)
        b.close()
    assert not errors,sorted(errors)[:10]
    print('Offline Chromium checks passed · eight views, eight screen widths, text bounds, all 231 rank states, joins and denials, 8-page PDF.')
if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--browser',action='store_true')
    ap.add_argument('--snapshots',type=Path)
    a=ap.parse_args()
    js,out,document=build()
    assert subprocess.check_output(["node"],input=js+"\n"+(HERE/"scale.js").read_text(),text=True)==(HERE/"scale.csv").read_text()
    for f,v in out.items():
        assert (HERE/f).read_bytes()==v.encode(),f
        if f.endswith('.svg'):ET.fromstring(v)
    assert len(re.findall(rb'/Type\s*/Page\b',(HERE/'plates.pdf').read_bytes()))==8
    subprocess.run(['node'],input=js+(HERE/'check.js').read_text(),text=True,cwd=HERE,check=True)
    if a.browser or a.snapshots:browser(out['index.html'],document,a.snapshots)


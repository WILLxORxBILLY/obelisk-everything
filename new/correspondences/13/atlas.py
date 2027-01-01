from pathlib import Path
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from repair import *
D={'clean':json.load(open('cleanup.json')),'routes':{}}
for tag in tags:
 V=enter(tag,0)
 for i,j in edges[tag]:born(V,i,j)
 r,_,_,lab,_=build(tag)
 D[tag]={'v':grades(V),'labels':lab,'raw':r}
for w,s in words():
 g=[128]
 for i in w:g.append(g[-1]^H[i])
 D['routes'][label(w)]=[s,g]
p=Path('atlas.html')
payload=json.dumps(D,separators=(',',':'))
s=p.read_text()
if '--write' in sys.argv:
 s=s.replace(s.split('const model=')[1].splitlines()[0],payload)
 p.write_text(s)
assert 'const model='+payload+'\n' in s
print('PASS atlas data')
if '--browser' in sys.argv:
 from playwright.sync_api import sync_playwright
 import shutil
 with sync_playwright() as pw:
    c=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    page=c.new_page();errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(s)
    for i,name in enumerate(['interval','diagnosis','carrier']):
        page.locator('nav button').nth(i).click()
        for a in [380,1110]:
            page.set_viewport_size({'width':a,'height':1200})
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        svg=page.locator('figure svg')
        raw=svg.evaluate('e=>e.outerHTML')+'\n'
        if '--write' in sys.argv:
            Path(name+'.svg').write_text(raw)
            svg.screenshot(path='/tmp/'+name+'13.png')
        assert raw==Path(name+'.svg').read_text()
    for tag in tags:
        page.select_option('#tag',tag)
        for k in (0,1):
            results=page.evaluate("""k=>{ $('small').checked=!!k;show(2);return [...$('route').options].map(o=>{$('route').value=o.value;return [o.value,render()]})}""",k)
            assert len(results)==[44,16][k]
            for w,path in results:
                assert path==next(x for k0,v in D['clean'].items() if k0[0]==str(k) for x,ws in v[1].values() if w in ws)
        results=page.evaluate("""()=>{show(1);$('route').value='ABCDDCBA';return [false,true].flatMap(t=>[...$('error').options].map(o=>{$('error').value=o.value;$('target').checked=t;return render()}))}""")
        assert results==[[a if a>=0 else 7,t] for t in range(2) for a in range(-1,16) if a!=7]
        R=page.evaluate("""()=>{show(0);return [...$('route').options].flatMap(o=>Array.from({length:8},(_,m)=>{$('route').value=o.value;['early','last','late'].forEach((k,i)=>$(k).checked=!!(m>>i&1));return render()}))}""")
        assert R==[[p,p^f,p^f^u,l]for w,p in words()for l,f,u in product(range(2),repeat=3)]
    assert not errors,errors
    c.close()
 print('PASS 704 timings, 64 diagnostics, 120 carrier routes, responsive plates')

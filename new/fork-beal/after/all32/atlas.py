"""Check linked views, all masks and exact replay, render with bundled data offline."""
import csv,hashlib,json,os,sys
from pathlib import Path
from playwright.sync_api import sync_playwright
p=Path('atlas')
p.mkdir(exist_ok=True)
write='--write'in sys.argv
files='witness.json core.json native.json threshold.json sizes.json fraction/witness.json layers/grow.log subgraphs.csv polar/control.json Joint.obl Loop.obl Switches.obl'.split()
d={k:json.loads(Path(k+'.json').read_text())for k in ['witness','core','native','threshold','sizes']}
d['grow']=[list(map(int,r.split()))for r in Path('layers/grow.log').read_text().splitlines()[1:]]
d['sha256']={s:hashlib.sha256(Path(s).read_bytes()).hexdigest()for s in files}
s=Path('view.html').read_text().replace('DATAHERE',json.dumps(d,separators=(',',':'),sort_keys=True))
if write:(p/'index.html').write_text(s)
assert (p/'index.html').read_text()==s
with sync_playwright()as api:
    b=api.chromium.launch(executable_path=os.environ.get('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    page=b.new_page(viewport=dict(width=1152,height=840),device_scale_factor=1)
    page.set_default_timeout(20000)
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.on('request',lambda r:errors.append(r.url))
    page.set_content(s)
    js=page.evaluate
    def snap(k):
        assert not errors,errors
        assert js('document.documentElement.scrollWidth<=innerWidth')
        a=page.screenshot(full_page=True)
        if write:(p/(k+'.png')).write_bytes(a)
        assert (p/(k+'.png')).read_bytes()==a
    assert not errors,errors
    assert js('A(16).every(i=>A(64).every(k=>word(i,k).goal===word(i,k).y))')
    assert js('A(16).every(i=>A(10).every(j=>A(64).filter(k=>word(i,k).goal!=word(i,k,j).y).length===(W.rows[i].pairs[j][0]?16:0)))')
    assert page.locator('.cube button').count()==64
    snap('products')
    page.click('#toggle')
    assert page.locator('.cube .wrong').count()==16
    page.select_option('#kind','0')
    page.locator('.cube button').nth(39).click()
    assert js('point==39&&t==0')
    js('show(1)');snap('threshold')
    page.get_by_text('Smallest strict case').click()
    assert js('classify(graph).bad&&classify(graph).k==12')
    page.get_by_text('Remove 0–1 and 2–3').click()
    assert js('!classify(graph).bad&&classify(graph).pair.join()==="0,9"')
    rows=js("""()=>A(65536).map(m=>{let v=classify(m);return [m,v.g,v.k,v.pair?v.pair.join('/'):'',v.s,v.diag].join(',')})""")
    assert rows==Path('subgraphs.csv').read_text().splitlines()[1:]
    js('grow=8;show(2)');snap('cost')
    assert js("D.grow.every(([t,r,m,b,o,n,c,a,d,l,z])=>r==t*(t-1)/2&&c==9*n&&m==3*n&&l==r+t&&z==l+1)")
    js('show(3)');snap('stars')
    assert page.locator('.heat button').count()==242
    assert js("""D.sizes.every(([k,g,r,m,b,o,t,z],i)=>z>=g&&t>=k-1&&(t==k-1||z-t+1<g)&&+document.querySelectorAll('.heat button')[i].textContent==t)""")
    page.locator('.heat button').last.click()
    assert js('pick==241')
    page.set_viewport_size(dict(width=350,height=800))
    for i in range(4):
        js('show('+str(i)+')')
        assert js('document.documentElement.scrollWidth<=innerWidth'),i
    assert not errors,errors
    b.close()
print('PASS offline Chromium, 4 plates, 350px, 1024 words, 10240 deletions, 65536 masks, 9 lifts and 242 stars')

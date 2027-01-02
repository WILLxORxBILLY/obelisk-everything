"""Offline HTML and browser replay. Re-render every plate without network access."""
from pathlib import Path
import sys,os,hashlib
sys.path.insert(0,str(Path.cwd()))
from ledger import main,C,R,read,one,two,prices,D,support,cell,dump
from playwright.sync_api import sync_playwright
files=['../rigid30/profiles.json','../fives26/native/symbolic.log','routes.csv','rect.csv','core.json',
       'cross.json','Installed.obl','Multiplicity.obl','one/check.csv','two/peel.csv','single/data.json','Crossing.md','Family.md']
p=Path('atlas');p.mkdir(exist_ok=True)
write='--write'in sys.argv
data=dict(list=[dict(route=r,s=support(d))for r,d in zip(main(),D,strict=True)],
    cells=cell,core=C,rect=R,cross=read('cross.json'),one=one,two=two,prices=prices(),
    hashes={f:hashlib.sha256(Path(f).read_bytes()).hexdigest() for f in files})
src=Path('view.html').read_text().replace('DATAHERE',dump(data))
if write:(p/'index.html').write_text(src)
assert (p/'index.html').read_text()==src
with sync_playwright() as api:
    chrom=api.chromium.launch(executable_path=os.environ.get('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    page=chrom.new_page(viewport=dict(width=1152,height=840),device_scale_factor=1)
    page.set_default_timeout(6000)
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.on('request',lambda r:errors.append(r.url))
    page.set_content(src)
    js=page.evaluate
    assert not errors,errors
    def snap(s):
        assert js('document.documentElement.scrollWidth<=innerWidth')
        a=page.screenshot(full_page=True)
        if write:(p/(s+'.png')).write_bytes(a)
        assert (p/(s+'.png')).read_bytes()==a,s
    assert page.locator('.tiles button').count()==125
    snap('ledger')
    assert js('''()=>D.list.every((x,i)=>{choose(i);return document.querySelectorAll('.tiles button').length===125&&x.s.replaceAll('.','').length===x.route[3]&&(!D.core[i]||$('rep').textContent!='No presentation')})''')
    js('choose(3)')
    assert page.input_value('#word')=='9'
    js('word=13;inspect()')
    assert 'answer 0' in page.inner_text('#detail') or 'answer 1' in page.inner_text('#detail')
    js('show(1)')
    assert page.locator('.matrix button').count()==64
    snap('support')
    assert js('''()=>seq(64).every(i=>{point=i;points();return document.querySelector('.matrix .act').textContent==D.cross.witness[i].length})''')
    assert js('''()=>seq(4096).every(x=>D.list[3].s[x]=="."||calc(x)[6]==Number(D.list[3].s[x]))''')
    js('show(2)');snap('cost')
    assert js('''()=>seq(16).filter(i=>{mask=i;price();return document.querySelector('#detail .note').textContent.startsWith('Idempotent')}).join()==='0' ''')
    js('show(3)');snap('endpoints')
    assert js('''()=>D.one.every((x,i)=>{group=i;endpoints();return seq(17).reduce((s,j)=>s+x['forced_'+j],0)==x.extensions})''')
    page.set_viewport_size(dict(width=350,height=800))
    for i in range(4):
        js('show('+str(i)+')')
        assert js('document.documentElement.scrollWidth<=innerWidth'),i
    assert not errors,errors
    chrom.close()
print('PASS offline, four plates, 350px, 125 profiles, 4096 raw words, 64 local fibres, 16 cross polars and nine endpoint distributions')

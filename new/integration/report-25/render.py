import shutil,sys,json
from pathlib import Path
def d(k):
    return json.loads(Path('data/'+k+'.json').read_text(),parse_int=str if k in ('scale','compile')else int)
v=Path('page.in').read_text().replace('__JS__',Path('atlas.js').read_text()).replace('__DATA__',json.dumps({k:d(k)for k in ('fixture','scale','compile','core')},separators=(',',':')))
p=Path('index.html')
if '--write' in sys.argv:p.write_text(v)
assert p.read_text()==v
if '--render' in sys.argv:
    from playwright.sync_api import sync_playwright
    with sync_playwright()as engine:
        chrome=engine.chromium.launch(executable_path=shutil.which('chromium'),headless=True,args=['--no-sandbox'])
        page=chrome.new_page(viewport={'width':1250,'height':1010},device_scale_factor=1.5)
        err=[]
        page.on('pageerror',lambda e:err.append(str(e)))
        page.on('request',lambda r:err.append(r.url) if not r.url.startswith('file:')else None)
        page.set_content(p.read_text())
        assert not err,err
        for j,key in enumerate(['proof','query','loss','scale'],1):
            page.locator('#'+key).screenshot(path=f'figures/{j:02}-{key}.png')
        page.click('#back');assert 'AAC' in page.inner_text('#edge')
        page.click('#next');page.click('#tests button')
        for size in [375,768,1240]:
            page.set_viewport_size({'width':size,'height':900})
            page.evaluate("""()=>{
              function check(){
                if(/undefined|NaN|Infinity/.test(document.body.innerText)||document.documentElement.scrollWidth>innerWidth+1)throw Error('width or value '+innerWidth)
              }
              for(let j=0;j<10;j++){cut(j);$('weight').value=j+1;credit();check()}
              for(let i=0;i<=20;i++){
                 $('b').value=i;$('raw').value=i*32;bill();check()
                 $('factor').value=i*40;show(true);check()
                 $('n').value=i+4;$('mix').selectedIndex=i%5;sizes();check()
              }
              if(innerWidth===375){
                for(let j=0;j<W.length;j++){$('factor').value=j;show(true)}
                for(let i=0;i<=20;i++){
                   $('b').value=i
                   for(let j=0;j<W.length;j+=17){$('raw').value=j;bill()}
                }
              }
            }""")
        assert not err,err
        chrome.close()
        print('Four captures, all 820 menus, widths 375 / 768 / 1240, offline PASS')
print('Standalone HTML matches')

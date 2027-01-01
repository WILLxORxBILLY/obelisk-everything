import sys,shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
out=Path(sys.argv[1])
with sync_playwright()as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox','--enable-unsafe-swiftshader'])
    p=b.new_page(viewport={'width':1420,'height':1010},device_scale_factor=1.6)
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('atlas.html').read_text())
    assert not errors,errors
    assert p.evaluate("inspect18.gl")
    p.screenshot(path=out/'screen.png')
    p.locator('#stage').screenshot(path=out/'braid.png')
    def svg(id,name):
        (out/(name+'.svg')).write_text(p.locator('#'+id).inner_html()+'\n')
    svg('chart','scaling');svg('events','events');svg('clocks','clocks')
    for i in range(3):p.click(f'#modes button[value="{i}"]')
    svg('probes','probes')
    p.click('#flat');p.click('#iso')
    for k in ['csv','png']:
        with p.expect_download() as f:p.click('#'+k)
        assert f.value.path().stat().st_size>100
    count=p.evaluate("""()=>{let n=0
    for(let s=0;s<5;s++){
      const run=(id,k)=>{let e=document.getElementById(id); e.value=k;e.onchange()}
      run('scale',s)
      for(let kind of ['full','relaxed']){
        run('kind',kind)
        for(let m=2;m<5+4*s;m++){
          run('suffix',m)
          let q=document.getElementById('time')
          for(let t of [1,inspect18.k]){q.value=t;q.oninput();n++}
        }
      }
    }
    return n}""")
    p.select_option('#wire','1');p.set_viewport_size({'width':380,'height':860})
    assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert not errors,errors
    print(count,'event endpoints, two exports, probe modes and mobile width passed')
    b.close()

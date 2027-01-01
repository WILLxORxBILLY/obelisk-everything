"""Exercise both renderers with the network disabled."""
import os,shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
assert __debug__
with sync_playwright() as w:
    b=w.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox','--enable-unsafe-swiftshader','--use-angle=swiftshader'])
    for flat in (True,False):
        p=b.new_page(offline=True,device_scale_factor=.55,viewport={'width':390 if flat else 1130,'height':800})
        p.set_default_timeout(150000)
        errs=[]
        p.on('pageerror',lambda e:errs.append(str(e)))
        if flat:p.evaluate("""() => {let f=HTMLCanvasElement.prototype.getContext; HTMLCanvasElement.prototype.getContext=function(t,...args){return t==='webgl2'?null:f.call(this,t,...args)}}""")
        p.set_content(Path('index.html').read_text())
        p.wait_for_function('window.ready===true')
        def click(css,i=0):
            p.locator(css).nth(i).evaluate('e=>e.click()')
        def read(ident):
            return p.locator('#'+ident).inner_text()
        def slide(n):
            p.eval_on_selector('#slider',"(z,i)=>{z.value=i;z.dispatchEvent(new Event('input'))}",n)
        def tab(i):
            click('#nav button',i)
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth+1')
            if i<6: assert p.evaluate("document.querySelector('canvas').toDataURL().length>3000")
        assert ('Canvas' if flat else 'WebGL 2') in read('method')
        assert 'began at B' in read('report')
        click('#ctl button',1)
        assert 'began at A' in read('report')
        for i in ('prev','next','front','iso','xray','tags','zoom'):click('#'+i)
        with p.expect_download() as download:
            click('#snap')
        assert download.value.path().read_bytes()[:8]==bytes.fromhex('89504e470d0a1a0a')
        tab(1)
        slide(1)
        assert '3 · 1 · 4 · 8' in read('report') and '1 · 2 · 12 · 4' in read('report')
        slide(3)
        assert 'Same grades' in read('report')
        tab(2)
        for i in range(4):
            click('#ctl button',i)
            assert ('720' if i<2 else '40,320') in read('report')
            p.locator('select').select_option('4')
            slide(100)
            assert read('step').split(' / ')[0]==read('step').split(' / ')[1]
        tab(3)
        for i in (0,1,2):click('#ctl button',i)
        assert '57 / 57' in read('report') and 'Slot 11' in read('report')
        tab(4)
        click('#ctl button',1)
        assert '36 → 45' in read('report')
        tab(5)
        for i in range(16):
            click('#masks button',i)
            assert 'MASK '+str(i) in read('report').upper()
        tab(6)
        assert '3 final routings' in read('report')
        for i in (0,3,6,1):
            click('#ctl button',i)
        slide(1)
        assert '3 · 1 · 6' in read('report')
        tab(7)
        p.frame_locator('#archive').locator('body').wait_for()
        assert len(p.frame_locator('#archive').locator('body').inner_text())>200
        tab(0)
        assert not errs,errs
        print(read('method').split('  /')[0],'8 panels, orbit presets, scrub, PNG, four banks, switch, shift, 16 masks, work controls, archive OK')
        p.close()
    b.close()

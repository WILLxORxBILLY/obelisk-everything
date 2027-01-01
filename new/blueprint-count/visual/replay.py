"""Read back the artifacts, run arithmetic controls and optionally inspect offline rendering."""
from build import render,root
import subprocess as sp,argparse,shutil
if not __debug__:raise RuntimeError('Enable Python assertions')
parser=argparse.ArgumentParser()
parser.add_argument('--browser',action='store_true')
parser.add_argument('--snapshot')
args=parser.parse_args()
for p,v in render().items():assert (root/p).read_bytes()==v,p
sp.run(['node','verify.js'],cwd=root,check=True)
if args.browser:
    from playwright.sync_api import sync_playwright
    with sync_playwright() as pw:
        browser=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
        pg=browser.new_page(offline=True)
        events=[]
        pg.on('pageerror',lambda e:events.append(str(e)))
        pg.on('request',lambda e:events.append(e.url))
        pg.set_content((root/'index.html').read_text())
        def step(x):
            pg.locator('#'+x).click()
            inspect()
        def inspect():
            assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
            assert pg.evaluate('''Array.from(document.querySelectorAll('svg text')).every(t=>{
              const r=t.getBBox();return r.x>=0 && r.x+r.width<=1030 && r.y>=0 && r.y+r.height<=745;
            })''')
            assert not events,events
        for w in (320,390,630,810,820,915,1024,1360):
            pg.set_viewport_size({'width':w,'height':980})
            inspect()
        if args.snapshot:pg.screenshot(path=args.snapshot,full_page=True)
        def match(s):assert s in pg.locator('#status').inner_text()
        match('180 words')
        step('step1');step('undo');match('180 words')
        step('original');match('44 words')
        step('swap');match('14 words')
        assert 'Swap signs' in pg.locator('#plate').inner_text()
        step('zero');match('0 words')
        step('m0');pg.select_option('#q0','0');inspect()
        pg.evaluate('set(0,[0,0,0,0])');match('1 word')
        browser.close()
        print('Passed offline interaction and SVG bounds at eight widths.')

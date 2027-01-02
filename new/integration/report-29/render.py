from pathlib import Path
import sys,json,os,shutil
data={p.stem:json.loads(p.read_text())for p in sorted(Path('data').glob('*.json'))}
data['cycle']=json.loads(Path('inputs/tour8.json').read_text())
s=Path('web/atlas.html').read_text().replace('@@JS@@',Path('web/app.js').read_text()).replace('@@DATA@@',json.dumps(data,sort_keys=True))
if '--write'in sys.argv:Path('index.html').write_text(s)
assert Path('index.html').read_text()==s
if '--render'not in sys.argv:sys.exit()
from playwright.sync_api import sync_playwright
from PIL import Image
out=Path(os.environ.get('PLATES','figures'));out.mkdir(exist_ok=True)
with sync_playwright()as p:
    b=p.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    issues=[];imgs=[]
    for width in [1400,390,900]:
        a=b.new_page(viewport={'width':width,'height':1750},device_scale_factor=1.65 if width==1400 else 1,offline=True)
        a.on('pageerror',lambda m:issues.append(str(m)))
        a.set_content(s)
        assert a.evaluate("document.documentElement.scrollWidth<=innerWidth") and not issues,issues
        if width==1400:
            a.add_style_tag(content='nav{display:none}')
            for i,e in enumerate(a.locator('article').all()):
                name=out/f'0{i+1}-{e.get_attribute("id")}.png'
                e.screenshot(path=name)
                imgs.append(Image.open(name).convert('RGB'))
        def elem(q):return a.locator('#'+q)
        def click(q):elem(q).click(timeout=4000)
        def has(q,msg):assert msg in elem(q).inner_text(),(q,elem(q).inner_text())
        has('difference','56 of 120');click('even');has('difference','64 of 120')
        click('equal');has('difference','0 of 120')
        a.locator('#turns button').nth(1).click();has('difference','0 of 120')
        click('detach');a.locator('#turns button').nth(1).click();has('difference','56 of 120')
        elem('reader').select_option('128');elem('cloud').press('ArrowRight')
        click('twin');has('difference','56 of 120');click('twin');has('difference','0 of 120')
        elem('tour').fill('119');has('tourtext','120 / 120');elem('tour').fill('1');has('tourtext','2 / 120')
        click('native');has('qr','7.9068905956');has('excess','0.0151144043')
        click('vertex');has('qr','6.9068905956');click('tie');has('excess','0.0000000')
        click('peak');has('hint','Noninteger')
        for i in range(7):elem('frame').select_option(str(i))
        click('sign');has('ablation','6 / 30');click('sign');has('ablation','0 / 30')
        click('seeds');has('guardnote','255');click('three');has('guardnote','1,120')
        elem('horizon').fill('1');elem('payload').select_option('16');has('total','3,840')
        elem('payload').select_option('10920');elem('horizon').fill('24')
        assert elem('total').inner_text()==f'{10920*240**24:,}'
        assert a.evaluate('document.documentElement.scrollWidth<=innerWidth')
        assert not a.evaluate("""/NaN|Infinity|undefined/.test(document.querySelector('main').innerHTML) || Array.from(document.querySelectorAll('svg text')).some(t=>{let b=t.getBBox();return b.x < -2||b.x+b.width>t.ownerSVGElement.viewBox.baseVal.width+2})""")
        a.close()
    b.close()
    assert not issues,issues
    imgs[0].save(out/'Plates.pdf',save_all=True,append_images=imgs[1:],resolution=155)
    print('Offline browser checks passed at 390 / 900 / 1400 px')

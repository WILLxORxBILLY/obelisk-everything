from pathlib import Path
import sys,json,os,shutil
data={p.stem:json.loads(p.read_text())for p in sorted(Path('data').glob('*.json'))}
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
        def has(q,msg):assert msg in elem(q).text_content(),(q,elem(q).text_content())
        has('status','Passes these tests')
        click('corner');has('status','negative certificate')
        click('first');has('status','Passes these tests')
        elem('r').fill('30');click('five');has('pair','32')
        click('d18');has('term','Term 3')
        elem('which').fill('20');has('term','Term 20')
        click('d19');click('t2');click('toggle');has('collision','Free on')
        click('toggle');has('collision','Separated')
        elem('start').select_option(index=4)
        click('real');has('pass','Actual encoder')
        click('bad');has('pass','Excluded by topology')
        for k in (0,1,13,25,29):
            elem('table').select_option(index=k);has('pass','288 of 288')
        click('coord');has('pairtest','All coordinates pass')
        elem('rr').fill('17');click('line');has('pairtest','Fails the real pair')
        has('ver','Targeted')
        click('cap');has('transport','1/896')
        click('margin');has('transport','4.370585e-9')
        assert not a.evaluate("document.querySelector('main').innerHTML.includes('undefined')")
        assert a.evaluate('document.documentElement.scrollWidth<=innerWidth')
        assert not a.evaluate("""/NaN|Infinity|undefined/.test(document.querySelector('main').innerHTML) || Array.from(document.querySelectorAll('svg text')).some(t=>{let b=t.getBBox();return b.x < -2||b.x+b.width>t.ownerSVGElement.viewBox.baseVal.width+2})""")
        a.close()
    b.close()
    assert not issues,issues
    imgs[0].save(out/'Plates.pdf',save_all=True,append_images=imgs[1:],resolution=155)
    print('Offline browser checks passed at 390 / 900 / 1400 px')

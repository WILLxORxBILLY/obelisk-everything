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
        for j,cost in enumerate(['256','512','8,748','4,374','65,536']):
            a.locator('#situations button').nth(j).click()
            assert cost in a.locator('#bill').inner_text()
        for tag,v in [('az','45'),('el','-54'),('T','32')]:a.locator('#'+tag).fill(v)
        assert '18,446,744,073,709,551,616' in a.locator('#bill').inner_text()
        a.locator('#full').click()
        assert '1.00082' in a.locator('#reading').inner_text()
        a.locator('#reset').click()
        assert '1.360964' in a.locator('#reading').inner_text()
        for j,v in enumerate([14,10,13]):
            a.locator('#modes button').nth(j).click()
            assert f'{v} / 14' in a.locator('#test').inner_text()
        a.locator('#event').fill('6')
        a.locator('#again').click()
        for j in range(5):a.locator('#step').click()
        assert a.locator('#step').is_disabled()
        a.locator('#one').click();a.locator('#parent').click()
        assert 'Root' in a.locator('#wordview').inner_text()
        a.locator('#long').click();a.locator('#parent').click()
        assert 'Parent' in a.locator('#wordview').inner_text()
        assert not a.evaluate("""/NaN|Infinity|undefined/.test(document.querySelector('main').innerHTML) || Array.from(document.querySelectorAll('svg text')).some(t=>{let b=t.getBBox();return b.x < -2||b.x+b.width>t.ownerSVGElement.viewBox.baseVal.width+2})""")
        a.close()
    b.close()
    assert not issues,issues
    imgs[0].save(out/'Plates.pdf',save_all=True,append_images=imgs[1:],resolution=155)
    print('Offline browser checks passed at 390 / 900 / 1400 px')

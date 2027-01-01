from pathlib import Path
import sys,json,os,shutil
data={p.stem:json.loads(p.read_text())for p in sorted(Path('data').glob('*.json'))}
s=Path('web/main.html').read_text().replace('@@JS@@',Path('web/app.js').read_text()).replace('@@DATA@@',json.dumps(data,sort_keys=True))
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
        a=b.new_page(viewport={'width':width,'height':1450},device_scale_factor=1.65 if width==1400 else 1,offline=True)
        a.on('pageerror',lambda m:issues.append(str(m)))
        a.set_content(s)
        assert a.evaluate("document.documentElement.scrollWidth<=innerWidth") and not issues,issues
        if width==1400:
            a.add_style_tag(content='nav{display:none}')
            for i,e in enumerate(a.locator('article').all()):
                name=out/f'0{i+1}-{e.get_attribute("id")}.png'
                e.screenshot(path=name)
                imgs.append(Image.open(name).convert('RGB'))
        assert 'Only a' in a.locator('#state').inner_text()
        a.locator('#origins button').nth(1).click()
        assert 'Only c'in a.locator('#state').inner_text()
        a.locator('#letters button').last.click()
        a.select_option('#dest','0')
        a.locator('#origins button').last.click()
        assert 'joint'in a.locator('#state').inner_text()
        a.check('#hide');a.uncheck('#hide')
        a.locator('#matrix svg').press('ArrowRight'); a.locator('#matrix svg').press('ArrowRight')
        assert 'excluded'in a.locator('#cell').inner_text()
        for t in [-24,-18,-1,0]:
            a.locator('#signal').fill(str(t))
            for n in [3,4,5,6]:
                a.select_option('#arity',str(n))
                assert ('optimal'in a.locator('#status').inner_text())==(t==0 or n==3 and t<=-18)
        for tag,v in [('degree','20'),('cut','8'),('err','0.5')]:a.locator('#'+tag).fill(v)
        assert '7.19'in a.locator('#cutinfo').inner_text()
        assert '0.00000'in a.locator('#capacity').inner_text()
        assert not a.evaluate("""/NaN|Infinity/.test(document.querySelector('main').innerHTML) || Array.from(document.querySelectorAll('svg text')).some(t=>{let b=t.getBBox();return b.x < -2||b.x+b.width>t.ownerSVGElement.viewBox.baseVal.width+2})""")
        a.close()
    b.close()
    assert not issues,issues
    imgs[0].save(out/'Plates.pdf',save_all=True,append_images=imgs[1:],resolution=155)
    print('Offline browser checks passed at 390 / 900 / 1400 px')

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
        def has(q,msg):assert msg in elem(q).inner_text(),(q,elem(q).inner_text())
        click('worst');has('result','mismatch');click('pinned')
        elem('left').select_option('3');elem('right').select_option('7')
        a.locator('#lineBtns button').last.click()
        click('witness');has('ending','wrong signs')
        assert not elem('ending').inner_text().startswith('0')
        click('undo');has('ending','0 wrong')
        click('eight');has('ending','0 wrong')
        elem('actor').select_option('8');click('repair');has('erased','100 / 100')
        for k in range(9):
            elem('bits').fill(str(k))
            has('acq',str(data['reference']['cuts'][k]['best'])+' /')
        elem('time').select_option('24');assert elem('price').inner_text()==f'{16*240**24:,}'
        click('vertex');assert elem('price').inner_text()==f'{16*120**24:,}'
        click('pure');has('pay','55.60');click('bell');has('pay','100.0000')
        for z,f,score in data['frontier']['numerical']:
            assert abs(a.evaluate('z=>point(z)[1]',z)-score)<1e-8
        assert a.evaluate("""()=>L.every(l=>l.g.every((g,i)=>{let s=1;for(let x of l.word){if(B(x,g)){s*=(-1)**eta(x,g);g^=x}}return s===l.corr[i]&&g===l.dest[i]}))""")
        assert a.evaluate('document.documentElement.scrollWidth<=innerWidth')
        assert not a.evaluate("""/NaN|Infinity|undefined/.test(document.querySelector('main').innerHTML) || Array.from(document.querySelectorAll('svg text')).some(t=>{let b=t.getBBox();return b.x < -2||b.x+b.width>t.ownerSVGElement.viewBox.baseVal.width+2})""")
        a.close()
    b.close()
    assert not issues,issues
    imgs[0].save(out/'Plates.pdf',save_all=True,append_images=imgs[1:],resolution=155)
    print('Offline browser checks passed at 390 / 900 / 1400 px')

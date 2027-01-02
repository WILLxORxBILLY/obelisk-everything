from pathlib import Path
import sys,json,os,shutil
data={p.stem:json.loads(p.read_text(),parse_int=str if p.stem.startswith("proof-") or p.stem in ("split","fifth") else int)for p in sorted(Path('data').glob('*.json'))}
for k,d in data.items():
    if k.startswith('proof-'):del d['row']
data={k:d for k,d in data.items() if k in ("direct","rates","force","shared")}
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
        has("loss","192");elem("n").fill("0");has("loss","448")
        click("lo");has("trial","dimension");click("hi");has("trial","four copies")
        has("price","31 joint");elem("q").select_option("26");has("price","51 joint")
        click("six");has("plane","No plane");click("seven");has("plane","Five planes")
        click("both");has("answer","Determined");click("only");has("answer","0 and 5")
        for j,v in enumerate(data["shared"]):
            elem("caseid").select_option(str(j));has("cert",str(v["unit"]))
        assert not a.evaluate("document.querySelector('main').innerHTML.includes('undefined')")
        assert a.evaluate('document.documentElement.scrollWidth<=innerWidth')
        assert not a.evaluate("""/NaN|Infinity|undefined/.test(document.querySelector('main').innerHTML) || Array.from(document.querySelectorAll('svg text')).some(t=>{let b=t.getBBox();return b.x < -2||b.x+b.width>t.ownerSVGElement.viewBox.baseVal.width+2})""")
        a.close()
    b.close()
    assert not issues,issues
    imgs[0].save(out/'Plates.pdf',save_all=True,append_images=imgs[1:],resolution=155)
    print('Offline browser checks passed at 390 / 900 / 1400 px')

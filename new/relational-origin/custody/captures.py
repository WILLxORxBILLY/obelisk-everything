from pathlib import Path
from playwright.sync_api import sync_playwright
import os,sys,shutil
base=Path(sys.argv[1]);base.mkdir(exist_ok=True,parents=True)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox','--enable-unsafe-swiftshader'])
    p=b.new_page(viewport=dict(width=1160,height=500),device_scale_factor=1.65,offline=True)
    errs=[];p.on('pageerror',lambda x:errs.append(str(x)))
    p.set_content(Path('../custody.html').read_text(),timeout=90000)
    p.evaluate('document.fonts.ready')
    p.add_style_tag(content="""#view{position:fixed;top:0;left:0;width:1160px;height:500px;z-index:15;min-height:0}.commands,.instruct{display:none}.float{font-size:15px}.viewkey{bottom:15px;font-size:14px}.viewbar{top:14px}.float.date{font-size:13px}""")
    for k,i in [('detour',5),('equal',5),('relay',4),('shift',6),('probe',4),('one',1),('detour',3)]:
        p.evaluate("([k,i])=>{atlas.select('E',k,0,0,i);atlas.view(-.28,-.49)}",[k,i])
        assert p.evaluate('atlas.status().mode')=='iso'
        p.screenshot(path=base/f'{k}{i}.png',timeout=90000)
        print('captured',k,i,flush=True)
    assert not errs,errs
    b.close()

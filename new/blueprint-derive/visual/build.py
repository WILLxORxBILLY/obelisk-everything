"""Recreate the offline atlas and print plates from the compiler outputs."""
from pathlib import Path
import json,subprocess,shutil,re
HERE=Path(__file__).resolve().parent
def build():
    def read(f):return (HERE/f).read_text()
    def data(f):return json.loads(read('../'+f+'.json'))
    bank=dict(data('evidence/atlas'),net=data('generated/circuit'),cfg=data('contract'),inst=data('evidence/installation'))
    js='const bank='+json.dumps(bank,separators=(',',':'))+'\n'+read('derive.js')+'\n'+read('plates.js')+'\n'
    out={'index.html':read('shell.in').replace('@@',js+read('ui.js'))}
    panels=json.loads(subprocess.check_output(['node'],input=js+'console.log(JSON.stringify([...orderedChapters(),composition(defaults(2)),circuit(defaults(4))]))',text=True))
    printout="""<!doctype html><html lang="en"><meta charset="utf-8"><title>Blueprint 25 · Derive the controller</title><style>
@page{size:1160px 860px;margin:0}body{color:#132f42;font:normal 18px/1.46 Arial,sans-serif;margin:0}
*{box-sizing:border-box}section{width:1160px;height:860px;break-after:page;padding:34px 48px}
header{display:flex;justify-content:space-between;color:#00645c;font-weight:700;letter-spacing:2px;font-size:15px}
h1{margin:15px 0 8px;font:normal 40px Georgia,serif;letter-spacing:-.8px}p{color:#445f70;margin:9px 0;font-size:17px}
svg{display:block;border:1px solid #cbdada;margin:21px 0;width:100%;height:auto}strong{display:block;color:#00645c}
</style><body>"""
    for i,d in enumerate(panels,1):
        def part(k,x):
            return f'<g transform="translate({x},0)">'+d[k].split('>',1)[1].rsplit('</svg>',1)[0]+'</g>'
        svg='<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1028 412" role="img"><title>'+d['title']+'</title><rect width="1028" height="412" fill="#edf3f4"/>'+part('first',0)+part('second',520)+'</svg>'
        out[d['name']+'.svg']=svg+'\n'
        if i>8:continue
        printout+=f"""<section><header>OBELISK / BLUEPRINT 25 <span>DERIVE THE CONTROLLER &nbsp; · &nbsp; {i:02} / 08</span></header>
<h1>{d['title']}</h1>{d['sub']}{svg}<strong>{d['cap']}</strong><p>{d['note']}</p></section>"""
    return js,out,printout+'</body></html>'
def pdf(page,src):
    page.set_viewport_size({'width':1160,'height':860})
    page.emulate_media(media='print')
    page.set_content(src)
    assert page.evaluate("Array.from(document.querySelectorAll('section')).every(s=>s.scrollHeight===860&&s.scrollWidth===1160)")
    b=page.pdf(prefer_css_page_size=True,print_background=True)
    assert len(re.findall(rb'/Type\s*/Page\b',b))==8
    return re.sub(rb"D:\d{14}\+00'00'",b"D:20270101000000+00'00'",b)
if __name__=='__main__':
    from playwright.sync_api import sync_playwright
    js,out,printout=build()
    for k,v in out.items():(HERE/k).write_text(v)
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
        (HERE/'plates.pdf').write_bytes(pdf(b.new_page(offline=True),printout))
        b.close()


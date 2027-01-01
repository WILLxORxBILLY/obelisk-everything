"""Blueprint 21. Offline files, standalone diagrams and seven vector plates."""
from pathlib import Path
import json, subprocess, re, shutil
HERE = Path(__file__).resolve().parent
def read(name):
    return (HERE / name).read_text().strip()
def build(source='../evidence/price.json'):
    data=json.loads(read(source))
    js=read('model.js')+'\n'+read('charts.js')+'\nconst data='+json.dumps(data,separators=(',',':'))+'\n'
    output={'index.html':read('shell.in').replace('@@',js+read('ui.js'))+'\n'}
    rec=json.loads(subprocess.check_output(['node'],input=js+'console.log(JSON.stringify(all()))',text=True))
    pdfhtml="""<!doctype html><html lang="en"><meta charset="utf-8"><title>Obelisk Blueprint 21</title>
<style>
@page{size:1160px 805px;margin:0}body{margin:0;color:#112e42;font:18px/1.5 Arial,sans-serif}
section{height:805px;padding:34px 43px;box-sizing:border-box;break-after:page}
header{display:flex;justify-content:space-between;color:#006760;font-weight:bold;letter-spacing:2px;font-size:15px}
h1{font:normal 40px Georgia,serif;margin:17px 0 6px;letter-spacing:-.6px}
svg{display:block;width:100%;height:auto;box-sizing:border-box;margin:24px 0;border:1px solid #c9d7da}
strong{display:block;color:#006760}p{margin:10px 0;color:#415969;font-size:17px}
</style><body>"""
    for i,x in enumerate(rec,1):
        pdfhtml+=f"""<section><header>OBELISK / BLUEPRINT 21 <span>PLATE {i:02d} / 07</span></header>
<h1>{x['title']}</h1>{x['sub']}{x['svg']}<strong>{x['headline']}</strong><p>{x['note']}</p></section>"""
        output[x['key']+'.svg']=x['svg']+'\n'
    return output,pdfhtml+'</body></html>',js
def pdf(page,html):
    page.set_viewport_size({'width':1160,'height':805})
    page.set_content(html)
    page.emulate_media(media='print')
    assert page.evaluate("Array.from(document.querySelectorAll('section')).every(n=>n.scrollHeight<=805)")
    content=page.pdf(prefer_css_page_size=True,print_background=True)
    assert len(re.findall(rb"/Type\s*/Page\b",content))==7
    # Normalize browser metadata without changing PDF object offsets.
    return re.sub(rb"D:\d{14}\+00'00'",b"D:20261231234500+00'00'",content)
if __name__=='__main__':
    from playwright.sync_api import sync_playwright
    files,html,_=build()
    for key,v in files.items():(HERE/key).write_text(v)
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
        (HERE/'plates.pdf').write_bytes(pdf(b.new_page(offline=True),html))
        b.close()

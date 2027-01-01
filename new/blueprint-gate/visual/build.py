"""Build a standalone explorer and print set from the two installation sources."""
from pathlib import Path
import json, subprocess, re, shutil
HERE=Path(__file__).resolve().parent
def read(name):
    return (HERE/name).read_text().strip()
def source(name):
    return json.loads(read('../pins/'+name+'.json'))
def build():
    allseeds=source('all-seeds-shortest-replay')
    fixed=source('simultaneous-axis-replay')['simultaneous']
    schedules=[[tag,p['seed'],p['path'],0] for tag in ['E','U'] for p in allseeds[tag]['paths']]
    schedules.extend([p['tag'],p['h'],p['ops'],1] for p in fixed)
    js='const records='+json.dumps(schedules,separators=(',',':'))+'\n'+read('trace.js')+'\nconst stats=census(records)\n'+read('plates.js')+'\n'
    output={'index.html':read('shell.in').replace('@@',js+read('ui.js'))+'\n'}
    rec=json.loads(subprocess.check_output(['node'],input=js+'console.log(JSON.stringify(plates()))',text=True))
    pdfhtml="""<!doctype html><html lang="en"><meta charset="utf-8"><title>Obelisk Blueprint 22 · Nine-role gate</title>
<style>
@page{size:1160px 845px;margin:0}body{margin:0;color:#112e42;font:18px/1.46 Arial,sans-serif}
section{height:845px;padding:32px 43px;box-sizing:border-box;break-after:page}
header{display:flex;justify-content:space-between;color:#00655c;font-weight:bold;letter-spacing:2px;font-size:15px}
h1{font:normal 40px Georgia,serif;margin:14px 0 6px;letter-spacing:-.6px}
svg{display:block;width:100%;height:auto;box-sizing:border-box;margin:22px 0;border:1px solid #c8d7d9}
strong{display:block;color:#00655c}p{margin:9px 0;color:#435d6c;font-size:17px}
</style><body>"""
    for i,x in enumerate(rec,1):
        pdfhtml+=f"""<section><header>OBELISK / BLUEPRINT 22 <span>PLATE {i:02d} / 08</span></header>
<h1>{x['title']}</h1>{x['sub']}{x['svg']}<strong>{x['summary']}</strong><p>{x['note']}</p></section>"""
        output[x['key']+'.svg']=x['svg']+'\n'
    return output,pdfhtml+'</body></html>',js
def pdf(page,html):
    page.set_viewport_size({'width':1160,'height':845})
    page.set_content(html)
    page.emulate_media(media='print')
    assert page.evaluate("Array.from(document.querySelectorAll('section')).every(n=>n.scrollHeight<=845)")
    content=page.pdf(prefer_css_page_size=True,print_background=True)
    assert len(re.findall(rb"/Type\s*/Page\b",content))==8
    return re.sub(rb"D:\d{14}\+00'00'",b"D:20270101000000+00'00'",content)
if __name__=='__main__':
    from playwright.sync_api import sync_playwright
    files,html,_=build()
    for key,v in files.items():(HERE/key).write_text(v)
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
        (HERE/'plates.pdf').write_bytes(pdf(b.new_page(offline=True),html))
        b.close()

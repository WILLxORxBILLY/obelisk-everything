"""Offline mathematical plates for Blueprint 20. Python 3 and Node, no third-party JS."""
from pathlib import Path
import subprocess,json,shutil,re
HERE=Path(__file__).resolve().parent

def read(name):
    return (HERE/name).read_text().strip()

def run(js):
    return subprocess.run(['node'],input=js,text=True,stdout=subprocess.PIPE,check=True).stdout

def build():
    costs=json.loads(read('../evidence/menu.json'))
    phases=[list(map(int,row.split(','))) for row in read('../entropy/phases.csv').splitlines()[1:]]
    js='\n'.join([read('model.js'),'const costs='+json.dumps(costs,separators=(',',':')),'const phases='+json.dumps(phases,separators=(',',':')),read('plates.js')])+'\n'
    files={'index.html' :read('shell.in').replace('@@',js+read('ui.js'))+'\n'}
    out=json.loads(run(js+'console.log(JSON.stringify([keys,titles,subs,notes,caps,records()]))'))
    pages=['''<!doctype html><html lang="en"><meta charset="utf-8"><style>
    @page {size:1160px 820px;margin:0}*{box-sizing:border-box}body{margin:0;font:17px/1.36 Arial,sans-serif;color:#102c45}
    section{padding:23px 38px;break-after:page;height:820px}
    header{display:flex;justify-content:space-between;font-weight:bold;color:#00695d;letter-spacing:2px}
    h1{font:39px Georgia,serif;margin:14px 0 6px}svg{display:block;width:100%;margin:14px 0;border:1px solid #c8d7dd}
    footer{font:600 17px/1.5 Arial,sans-serif;color:#00695d}p{margin:9px 0;color:#395567}
    </style><body>''']
    for i,(k,title,sub,note,cap,svg) in enumerate(zip(*out),1):
        files[k+'.svg']=svg+'\n'
        pages.append(f'<section><header>OBELISK   /   BLUEPRINT 20 <span>PLATE 0{i}   /   06</span></header><h1>{title}</h1>{sub}{svg}<footer>{cap}</footer><p>{note}</p></section>')
    return files, ''.join(pages)+'</body></html>', js

def pdf(page,html):
    page.set_viewport_size({"width":1160,"height":820})
    page.set_content(html)
    page.emulate_media(media='print')
    content=page.pdf(prefer_css_page_size=True,print_background=True)
    assert len(re.findall(rb"/Type\s*/Page\b",content))==6
    assert page.evaluate("Array.from(document.querySelectorAll('section')).every(el=>el.scrollHeight<=820)")
    return content

if __name__=='__main__':
    from playwright.sync_api import sync_playwright
    files,plates,_=build()
    for key,v in files.items():
        (HERE/key).write_text(v)
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
        page=b.new_page(offline=True)
        (HERE/'plates.pdf').write_bytes(pdf(page,plates))
        b.close()

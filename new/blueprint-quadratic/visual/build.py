"""Offline mathematical plates for Blueprint 18. Python 3 and Node, no third-party JS."""
from pathlib import Path
import subprocess,json,shutil,re
HERE=Path(__file__).resolve().parent

def read(name):
    return (HERE/name).read_text().strip()

def run(js):
    return subprocess.run(['node'],input=js,text=True,capture_output=True,check=True).stdout

def build():
    js=('\n'.join('const '+n+'='+read('../evidence/'+n+'.json') for n in ('traces','walk','paired'))
        +'\n'+read('atlas.js')+'\n'+read('copy.js')+'\n')
    stream=[json.loads(s)[1:] for s in read('../evidence/requests.jsonl').splitlines()]
    third=json.loads(read('../evidence/stochastic.json'))
    js+='const more='+json.dumps([stream[218:1298],stream[1298:],third],separators=(',',':'))+'\n'
    files={'index.html' :read('shell.in').replace('@@',js+read('ui.js'))+'\n'}
    out=json.loads(run(js+'console.log(JSON.stringify([keys,title,sub,note,caps,records()]))'))
    pages=['''<!doctype html><html lang="en"><meta charset="utf-8"><style>
    @page {size:1160px 820px;margin:0}*{box-sizing:border-box}body{margin:0;font:17px/1.45 Arial,sans-serif;color:#102c45}
    section{padding:27px 38px;break-after:page;height:820px}
    header{display:flex;justify-content:space-between;font-weight:bold;color:#00695d;letter-spacing:2px}
    h1{font:39px Georgia,serif;margin:14px 0 6px}svg{display:block;width:100%;margin:14px 0;border:1px solid #c8d7dd}
    footer{font:600 17px/1.5 Arial,sans-serif;color:#00695d}p{margin:9px 0;color:#395567}
    </style><body>''']
    for i,(k,title,sub,note,cap,svg) in enumerate(zip(*out),1):
        files[k+'.svg']=svg+'\n'
        pages.append(f'<section><header>OBELISK   /   BLUEPRINT 18 <span>PLATE 0{i}   /   05</span></header><h1>{title}</h1>{sub}{svg}<footer>{cap}</footer><p>{note}</p></section>')
    return files, ''.join(pages)+'</body></html>', js

def pdf(page,html):
    page.set_content(html)
    page.emulate_media(media='print')
    content=page.pdf(prefer_css_page_size=True,print_background=True)
    assert len(re.findall(rb"/Type\s*/Page\b",content))==5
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

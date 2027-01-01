"""Use the pinned first 512-start orbit. Regenerate the HTML and the static plate."""
from pathlib import Path
import csv,json,re,subprocess,shutil
DIR=Path(__file__).resolve().parent
def read(key):return (DIR/key).read_text().strip()
def build():
    rows=list(csv.DictReader(read('../fixtures/inputs/packet.csv').splitlines()))[286:798]
    assert len(rows)==512 and all(int(r['phase'])==i and r['name']=='286' for i,r in enumerate(rows))
    data=[[int(r['X6']),int(r['X8'])] for r in rows]
    js='const samples='+json.dumps(data,separators=(',',':'))+'\n'+read('model.js')+'\n'
    plate=subprocess.check_output(['node'],text=True,input=js+read('plate.js')+'\nconsole.log(plate())')
    html=read('scope.in').replace('@@SVG@@',plate.strip()).replace('@@JS@@',js+read('ui.js'))+'\n'
    return html,plate,js
def printpage(page,plate):
    page.set_content('<!doctype html><meta charset="utf-8"><title>Blueprint 21 · Alignment</title><style>@page{size:1150px 806px;margin:0}body{margin:0}svg{display:block}</style>'+plate)
    raw=page.pdf(prefer_css_page_size=True,print_background=True)
    assert len(re.findall(rb'/Type\s*/Page\b',raw))==1
    return re.sub(rb"D:\d{14}\+00'00'",b"D:20261231234500+00'00'",raw)
if __name__=='__main__':
    from playwright.sync_api import sync_playwright
    html,plate,_=build()
    (DIR/'index.html').write_text(html)
    (DIR/'alignment.svg').write_text(plate)
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
        (DIR/'alignment.pdf').write_bytes(printpage(b.new_page(offline=True),plate))
        b.close()

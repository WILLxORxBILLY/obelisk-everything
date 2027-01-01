"""Render the exact native and scaling plates on separate pages."""
from pathlib import Path
import shutil,sys,subprocess as sp
from playwright.sync_api import sync_playwright
s=Path(__file__).resolve().parent
assert sp.check_output([sys.executable,'-B',s/'growth.py'])==(s/'growth.svg').read_bytes()
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=shutil.which("chromium"),args=['--no-sandbox'])
    page=b.new_page(offline=True,viewport={'width':1140,'height':800})
    page.set_content('<style>@page {size: 1140px 830px;margin:0} body{margin:0}section{width:1140px;height:830px;display:grid;place-items:center;break-after:page}svg{width:1080px}</style>'+''.join('<section>'+(s/q).read_text()+'</section>' for q in ('count.svg','growth.svg')))
    assert page.evaluate("""[...document.querySelectorAll('svg')].every(s=>[...s.querySelectorAll('text')].every(t=>{const r=t.getBBox();return r.x>=0 && r.x+r.width<=s.viewBox.baseVal.width && r.y>=0 && r.y+r.height<=s.viewBox.baseVal.height;}))""")
    page.pdf(path=sys.argv[1],print_background=True,prefer_css_page_size=True)
    if len(sys.argv)>2:page.locator("svg").last.screenshot(path=sys.argv[2])
    b.close()

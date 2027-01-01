"""Print the three checked vector plates with local Chromium."""
import os,shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parents[1]
with sync_playwright() as ps:
    browser=ps.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    page=browser.new_page(viewport=dict(width=1220,height=932))
    src='<style>section:last-child text{white-space:pre}@page{size:1220px 932px;margin:0}body{margin:0}section{width:1220px;height:932px;display:grid;place-items:center;break-after:page}svg{width:1220px;height:auto;display:block}section:last-child{break-after:auto}</style>'
    for f in ['atlas/addition','atlas/precision','two/memory']:
        src+='<section>'+(root/(f+'.svg')).read_text()+'</section>'
    page.set_content(src)
    assert page.locator('svg').count()==3
    page.pdf(path=str(root/'delivery/Plates.pdf'),prefer_css_page_size=True,print_background=True)
    browser.close()

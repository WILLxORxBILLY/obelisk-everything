"""Run beside atlas.html with Playwright and system Chromium."""
from playwright.sync_api import sync_playwright
from pathlib import Path
import ast, re, shutil
from xml.etree import ElementTree as ET

with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    page=browser.new_page(viewport={'width':1040,'height':920})
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path('atlas.html').read_text())
    cols=[ast.literal_eval(c) for c in re.findall(r'read e\d = (.*)',Path('Path.obl').read_text())]
    rows=page.evaluate('run()')
    assert rows==[''.join(map(str,r)) for r in zip(*cols)]
    assert '6/7' in page.inner_text('#geometryText')
    for name in ['geo','run']:
        s=page.locator('#'+name).inner_html()
        ET.fromstring(s)
        Path(name+'.svg').write_text(s+'\n')
    for i in range(7):
        page.evaluate("i=>{$('step').value=i; run()}",i)
        assert f'{len(set(r[:i+1] for r in rows))} / 16' in page.inner_text('#run')
    page.click('#units')
    assert '6 / 6' in page.inner_text('#run')
    for i in range(9):
        page.evaluate("i=>{$('split').value=i; geo()}",i)
        assert f'U = {8-i}/294' in page.inner_text('#geo')
    page.click('#port')
    assert '−3/16' in page.inner_text('#geometryText')
    page.set_viewport_size({'width':390,'height':740})
    for d,r in ((0,0),(0,100),(100,100),(50,75)):
        page.evaluate('([d,r])=>manual(d,r)',[d,r])
        assert 'NaN' not in page.inner_html('#geo')
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert not errors, errors
    browser.close()
print('Two SVGs, 112 native readings, seven prefixes, nine splits and mobile bounds passed.')

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
python3 -B - <<'PY'
import os,json
from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfReader
from replay import P,read,gram,starts,step
folder=Path(os.environ.get('FIGDIR','.'))
folder.mkdir(exist_ok=True,parents=True)
name=folder/('anonymous.pdf' if 'FIGDIR'in os.environ else 'plate.pdf')
with sync_playwright()as pw:
    browser=pw.chromium.launch(executable_path=os.environ.get('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    page=browser.new_context(offline=True,viewport=dict(width=1430,height=1050)).new_page()
    page.set_default_timeout(3500)
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path('index.html').read_text())
    run=page.evaluate
    assert not errors,errors
    for n in ['E','U']:
        page.locator('[data-bank='+n+']').click()
        g=gram(starts[n]);data=run('counts(s.bank)');ordered=[divmod(x,10)for x in data['order']]
        assert set(ordered)==set(P)
        assert data['d']==[[2*read(step(g,a))+read(step(step(g,a),b))for b in ordered]for a in ordered]
        assert data['pass']==(24 if n=='E' else 32)
        for key,ans,restored in [('honest','Accept','Yes'),('reverse','Accept','Yes'),('swap','Reject','No'),('skip','Reject','No'),('empty','Reject','Yes'),('fault','Accept','No')]:
            page.locator('[data-case='+key+']').click()
            assert page.locator('.read b').all_inner_texts()[2:]==[ans,restored]
        assert 'False acceptance' in page.locator('#note').inner_text()
        page.locator('[data-fake="0"]').click()
        assert 'Reject' in page.locator('.read').inner_text()
        before=run("document.querySelector('#chart').innerHTML")
        page.keyboard.press('s')
        assert run("document.querySelector('#chart').innerHTML")!=before
        page.keyboard.press('a')
        assert 'audit only' in page.locator('#legend').inner_text().lower()
        page.keyboard.press('a');page.keyboard.press('2')
        page.locator('#grid').click(position={'x':2,'y':2})
        assert 'Accept' in page.locator('.read').inner_text()
        page.keyboard.press('ArrowRight')
        assert 'Reject' in page.locator('.read').inner_text()
        page.keyboard.press('1')
    for w in [320,390,535,555,768,816,940,1160,1440]:
        page.set_viewport_size(dict(width=w,height=1010))
        for i in [1,2]:
            page.keyboard.press(str(i))
            assert run('document.documentElement.scrollWidth')<=w,w
            over=run("""()=>{let s=document.querySelector('svg'),v=s.viewBox.baseVal;return [...s.querySelectorAll('text')].filter(t=>{let a=t.getBoundingClientRect(),b=s.getBoundingClientRect();return a.left<b.left-1||a.right>b.right+1||a.top<b.top-1||a.bottom>b.bottom+1}).map(t=>t.textContent)}""")
            assert not over,(w,i,over)
    page.locator('#reset').click()
    for el in ['vector','save']:
        with page.expect_download()as f:page.locator('#'+el).click()
        data=f.value.path().read_text()
        if el=='save':
            z=json.loads(data)
            assert 'order'not in z and 'first' not in z and len(z['routes'])==56
        else:assert data.startswith('<svg') and '<desc>' in data
    page.emulate_media(media='print')
    page.pdf(path=str(name),prefer_css_page_size=True,print_background=True)
    doc=PdfReader(name);assert len(doc.pages)==1
    assert 'OBELISK' in ''.join(doc.pages[0].extract_text().split())
    assert not errors,errors
    browser.close()
print('Anonymous pulse. All 6,272 matrix cells agree with Python, both banks, 18 layouts, adversarial controls, keyboard, exports and one vector plate passed.')
PY

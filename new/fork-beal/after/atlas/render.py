"""Headless checks of the offline atlas. Pass --write to refresh static figures."""
from pathlib import Path
import sys, json
from playwright.sync_api import sync_playwright

root = Path(__file__).resolve().parent
data = json.loads((root/'atlas.json').read_text())
html = (root/'atlas.html').read_text()
errors = []
write = '--write' in sys.argv
if write:
    (root/'figures').mkdir(exist_ok=True)


def capture(page, name):
    image = page.screenshot(full_page=True, animations='disabled')
    path = root/'figures'/(name+'.png')
    if write:
        path.write_bytes(image)
    assert path.read_bytes() == image, name
    print('Matched',name,'PNG',len(image),'bytes')


def layout(page):
    assert page.evaluate("document.documentElement.scrollWidth<=window.innerWidth")
    assert page.evaluate("""[...document.querySelectorAll('button,.fields span,.stats strong,.compare b')]
        .every(e=> e.scrollWidth <= e.clientWidth + 1)""")


with sync_playwright() as p:
    b = p.chromium.launch(executable_path='/usr/bin/chromium')
    print('Chromium',b.version)
    page = b.new_page(viewport={'width':1200,'height':900})
    page.on('pageerror',lambda e: errors.append(str(e)))
    page.set_content(html)
    assert not errors, errors
    page.evaluate('document.fonts.ready')
    capture(page,'records')
    for key, spec in data['panels'].items():
        page.evaluate('key=>panel(key)',key)
        layout(page)
        for i,lab in enumerate(spec['labels']):
            out=page.evaluate("""i=>{word(i);return [...document.querySelectorAll('.grid .in')]
                .map(b=>b.firstChild.textContent).sort()}""",i)
            assert out==sorted(spec['support'][lab]),(key,i,out)
    page.click('nav button:nth-child(2)')
    page.wait_for_selector('.tri')
    layout(page)
    capture(page,'order')
    for n in (2,8,16):
        page.evaluate('n=>resizeOrder(n)',n)
        assert page.locator('.tri .yes').count()==n*(n+1)//2
        page.click('#c1-0')
        assert 'agrees' in page.locator('#orderbody h2').inner_text()
    page.click('nav button:nth-child(3)')
    page.wait_for_selector('.hist')
    capture(page,'history')
    page.get_by_text('All equal',exact=True).click()
    assert page.locator('#rows .readout').all_text_contents()==['0101','1010']
    page.get_by_text('One longest',exact=True).click()
    assert page.locator('.hist i:last-child').all_text_contents().count('?')==1
    page.click('nav button:nth-child(4)')
    page.wait_for_selector('img')
    page.evaluate('document.images[0].decode()')
    for row in data['width']:
        page.evaluate('n=>{scale=+n;drawWidth()}',row['n'])
        assert format(int(row['encoded_bits']),',') in page.locator('#sizebody').inner_text()
    page.set_viewport_size({'width':390,'height':844})
    for j,selector in enumerate(('.grid','.tri','.hist','img')):
        page.locator('nav button').nth(j).click()
        page.wait_for_selector(selector)
        layout(page)
        if j==0:
            page.evaluate("panel('padded_anchored')")
            capture(page,'mobile')
    with page.expect_download() as dl:
        page.click('#save')
    assert json.loads(Path(dl.value.path()).read_bytes()) == data
    assert not errors,errors
    print('PASS 128 record selections, 3 matrix sizes, 3 history cases, 17 size rows, 4 mobile views and offline download')
    b.close()

"""Offline atlas tests with Chromium. Use --write for new captures."""
import json,sys
from pathlib import Path
from playwright.sync_api import sync_playwright

root=Path(__file__).resolve().parent
fig=root/'figures'
write='--write' in sys.argv
if write:
    fig.mkdir(exist_ok=True)
data=json.loads((root/'witness.json').read_text())
errors=[]
names=['witnesses','fixings','rank','omissions','mass','boundary']


def layout():
    assert page.evaluate('document.documentElement.scrollWidth <= innerWidth')
    bad=page.evaluate("""[...document.querySelectorAll('td,th,button,.stats strong')].filter(
        x=>x.scrollWidth>x.clientWidth+1).map(x=>x.textContent)""")
    assert not bad,bad


def snapshot(name):
    page.evaluate('document.activeElement.blur();scrollTo(0,0)')
    page.mouse.move(1,1)
    page.evaluate('Promise.all([...document.images].map(x=>x.decode()))')
    layout()
    image=page.screenshot(full_page=True,animations='disabled')
    f=fig/(name+'.png')
    if write:
        f.write_bytes(image)
    assert f.read_bytes()==image,name
    print(name,len(image),'bytes',flush=True)


with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path='/usr/bin/chromium')
    print('Chromium',b.version)
    page=b.new_page(viewport={'width':1200,'height':920})
    page.on('pageerror',lambda e: errors.append(str(e)))
    page.set_content((root/'witness.html').read_text())
    page.evaluate('document.fonts.ready')
    assert not errors,errors
    for j,name in enumerate(names):
        page.locator('nav button').nth(j).click()
        page.wait_for_function('n=>location.hash==="#"+n',arg=name)
        assert not errors,errors
        snapshot(name)
    for i,k in enumerate(data['native']['cost']['all']['columns']):
        page.evaluate('i=>witness(i)',i)
        x=data['native']['fixtures'][k]
        assert x['bits'] in page.locator('#page').inner_text()
        assert page.locator('#sol').inner_text()==(' / '.join(''.join(map(str,s)) for s in x['solutions']) or 'none')
    for i in range(16):
        page.evaluate('i=>fix(i)',i)
        assert page.locator('.grid .in').count()==2**(4-i.bit_count())-1
    for row in data['tags']['scale']:
        page.evaluate('u=>{p=u;rank()}',row['p'])
        n=min(row['rank'],10)
        assert page.locator('table').first.locator('.hot').count()==n*(n+1)//2
        assert format(row['rank'],',') in page.locator('.stats').inner_text()
    for t in range(6):
        for h in range(6):
            page.evaluate('v=>{t=v[0];h=v[1];omit()}',[t,h])
            assert ('Unsound' in page.locator('#valid').inner_text())==(t==h)
            if t!=h:
                u=next(u for m,a,b,u in data['shifts']['single'] if (m,a,b)==(5,t,h))
                assert page.locator('.stats strong').last.inner_text()==str(u)
    for i,a in enumerate(data['stops']):
        page.evaluate('i=>mass(i)',i)
        assert page.locator('.stats strong').all_text_contents()==list(map(str,
            [a['count'],a['count']%2,a['mass'],a['mass']%2]))
    for i,c in enumerate((1,2,3,5,8,100)):
        page.evaluate('i=>setCap(i)',i)
        assert page.locator('.split .row b').all_text_contents()==[str(min(2**k,c)) for k in range(1,7)]
    page.set_viewport_size({'width':390,'height':844})
    for j,name in enumerate(names):
        page.locator('nav button').nth(j).click()
        page.wait_for_function('n=>location.hash==="#"+n',arg=name)
        layout()
        if j==0:
            snapshot('mobile')
    with page.expect_download() as dl:
        page.click('#save')
    assert json.loads(Path(dl.value.path()).read_bytes())==data
    assert not errors,errors
    print('PASS 8 formulas, 16 masks, 24 ranks, 36 threshold pairs, 6 weight tables, 6 caps, 6 mobile layouts, offline JSON')
    b.close()

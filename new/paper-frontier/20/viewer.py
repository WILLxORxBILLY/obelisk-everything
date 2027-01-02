"""Generate the offline lab and export vector plates with system Chromium."""
from pathlib import Path
import sys,shutil
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path(__file__).resolve().parent))
from experiment import *
out=Path(sys.argv[1]).resolve()
R=evidence()
assert R==json.load(open('relation.json'))
edges=sorted({i for j in weights for i in coeff(fs[j])})
for row in R:row.append([[edges.index(k),n]for k,n in coeff(fs[row[0]]).items()])
book=[]
for (a,b,y),s in zip(cases(),Path('solver.log').read_text().splitlines()[1:],strict=True):
    status,i,n=s.split()
    assert status=='closed' and int(i)==len(book)
    book.append([a,b,y,int(n)])
payload=dict(relation=R,cases=book,paths=roots,data=data,edges=[E[i]for i in edges])
html=Path('studio.html').read_text().replace('INPUT20',json.dumps(payload))+Path('panels.js').read_text()+'</script></html>'
Path('Lab.html').write_text(html)
with sync_playwright()as w:
    browser=w.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox','--disable-webgl'])
    p=browser.new_page(viewport={'width':1240,'height':900});p.set_default_timeout(7000)
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)));p.set_content(html)
    assert not errors,errors
    assert p.evaluate('check()')
    for i,name in enumerate(['Projection','Cylinder','Stripe']):
        p.locator('nav button').nth(i).click()
        svg=p.locator('svg')
        Path(name+'.svg').write_text(svg.evaluate('e=>e.outerHTML'))
        svg.screenshot(path=out/(name+'.png'))
        for sel in ['save','csv']:
            with p.expect_download()as z:p.locator('#'+sel).click()
            v=z.value.path().read_text()
            if sel=='csv':assert len(v.splitlines())==[83,293,255][i]
            else:assert v.startswith('<svg')
        if i==0:
            p.locator('rect[data-i="81"]').click()
            assert 'Case 81' in svg.text_content()
        if i==1:
            p.select_option('#face','0');p.select_option('#omit','1')
            assert '4 exposed' in svg.text_content()
            p.fill('#mask','1048575');p.press('#mask','Tab');p.select_option('#omit','0')
            assert 'Every angle' in svg.text_content()
        if i==2:
            p.select_option('#record','0');p.select_option('#stage','0')
            assert 'possible   ·   3' in svg.text_content()
            p.select_option('#record','232');p.select_option('#stage','1')
            assert 'possible   ·   1' in svg.text_content()
        p.set_viewport_size({'width':380,'height':840})
        assert p.evaluate('document.body.scrollWidth<=380')
        p.set_viewport_size({'width':1240,'height':900})
    assert not errors,errors
    browser.close()
print('All three views, all six exports, mobile layout and controls passed.')

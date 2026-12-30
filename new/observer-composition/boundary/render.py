"""Load standalone HTML offline. Assert controls against exact enumerations."""
from playwright.sync_api import sync_playwright
from pathlib import Path
from itertools import product
import json
from positive import table
data=json.loads(Path('evidence/positive.json').read_text())['examples'][1]
P=json.loads(Path('evidence/summaries.json').read_text())[2]
assert P['stable']==2
with sync_playwright() as engine:
    b=engine.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    page=b.new_page(viewport={'width':1280,'height':960},reduced_motion='reduce')
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.route('**/*',lambda route:route.abort())
    def reset():
        page.goto("about:blank")
        page.set_content(Path('index.html').read_text())
    def click(x):
        page.locator('#'+x).click()
    def get(x):return page.locator('#'+x).inner_text()
    def width(n):
        page.set_viewport_size({'width':n,'height':900})
    def fits():
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    reset()
    assert get('target')=='1 0 0 0 1 1'
    for mode in ('prod','xor'):
        click(mode)
        for i in range(6):
            click('leaf'+str(i))
            if mode=='prod':
                can=any(not S>>i&1 for S,w in data['cases']['49'])
            else:
                r=table(6,data['edges'])
                can=any(x==49 and not m>>i&1 for m,x in enumerate(r))
            assert get('possible').startswith('Still possible')==can
    assert get('stable')=='11 predictive states'
    click('testword')
    assert get('live')=='a'
    click('menuOne')
    assert get('stable')=='2 predictive states'
    assert page.locator('#step1').is_disabled()
    click('menuAll')
    # Compare every prefix tape up to length four using independent row indices.
    names=['0','a','b','c','d','ab','bc','cd','abc','bcd','abcd']
    codes=page.evaluate('codes')
    for n in range(5):
        for word in product(range(4),repeat=n):
            expected={}
            for name,x in zip(names,codes):
                j=P['states'].index(x)
                key=str(x&1)
                for i in word:
                    j=P['actions'][i][j]
                    key+=str(P['states'][j]&1)
                expected.setdefault(key,[]).append(name)
            actual=page.evaluate("""seq=>{w=seq;predict(); return Object.fromEntries([...document.querySelectorAll('#groups .formula')].map(x=>[x.textContent,[...x.nextElementSibling.children].map(y=>y.textContent)]))}""",word)
            assert expected==actual
    click('reset')
    for widthpx in (1280,850,731,730,390,320):
        width(widthpx)
        for kind,roles,n in product(('orig','fresh'),(True,False),range(1,6)):
            click(kind)
            page.locator('#numLines').select_option(str(n))
            page.locator('#roles').set_checked(roles)
            expect='Infinitely' if n==1 else 'One' if roles or (kind=='orig' and n>2) else 'Two'
            assert get('roots').startswith(expect),(widthpx,kind,roles,n,expect,get('roots'),errors)
            fits()
        if widthpx in (1280,390):
            reset()
            page.mouse.move(1,1)
            page.screenshot(path=f'evidence/boundary-{widthpx}.png',full_page=True)
            click('testword')
            click('fresh')
            page.mouse.move(1,1)
            page.locator('#port').screenshot(path=f'evidence/port-{widthpx}.png')
            fits()
    assert not errors,errors
    print(b.version,'offline, no page errors. 12 deletion tests, 341 production words, 120 projective settings across 6 widths. Rendered at 1280 and 390.')
    b.close()

"""Exercise the self-contained button reader against the Python verifier."""
from itertools import product
from pathlib import Path
from playwright.sync_api import sync_playwright
from ground_trial import ticket,plan

assert __debug__
with sync_playwright() as api:
    browser=api.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path(__file__).with_name('buttons.html').read_text())
    assert not errors,errors
    assert page.evaluate('m')=={k:plan[k] for k in ['alice','pullback','terminal']}
    words=[''.join(w) for i in range(4) for w in product('ac',repeat=i)]
    rows=page.evaluate('''W=>W.flatMap(w=>m.alice.flatMap((setting,j)=>setting.table.map((v,r)=>{
       const {mask,flip,suffix}=path(w,j,r);return [w,j,r,mask,flip,w+suffix]
    })))''',words)
    for w,j,r,mask,flip,seq in rows:
        t=ticket(w,j,r)
        assert (t['mask'],t['flip'],t['word'])==(mask,flip,seq)
    assert len(rows)==6300
    for width in [1260,375]:
        page.set_viewport_size({'width':width,'height':880})
        def fit():
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        for k in ['aa','cc']:
            page.click('#'+k)
            before=page.inner_text('#predict')
            page.fill('#scrub','1')
            assert 'Step 1 of' in page.inner_text('#position')
            fit()
            page.click('#reset')
            assert before!=page.inner_text('#predict')
        page.select_option('#j','13')
        page.select_option('#r','29')
        page.click('#bits .in')
        page.click('#c')
        page.click('#a')
        page.click('#undo')
        page.select_option('#flip','2')
        assert 'Lost' in page.inner_text('#out')
        fit()
    assert not errors,errors
    browser.close()
print('buttons: 6300 exact script comparisons, signed interventions, both viewports')

"""Offline interaction and containment checks on the standalone atlas."""
from pathlib import Path
import os
from playwright.sync_api import sync_playwright
from verify import gap, F, min_bits
out=Path(os.environ.get('CAPTURE_DIR','.'))
with sync_playwright() as api:
    b=api.chromium.launch(executable_path=os.environ.get('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    print('Chromium',b.version)
    page=b.new_page(viewport={'width':1120,'height':930},offline=True)
    page.set_default_timeout(3000)
    errors=[]
    page.on('pageerror',lambda err:errors.append(str(err)))
    page.set_content(Path(__file__).with_name('index.html').read_text())
    def setval(id,val):
        page.locator('#'+id).evaluate('(e,v)=>{e.value=v;e.dispatchEvent(new Event("input"))}',str(val))
    def tab(s): page.locator(f'button[data-tab={s}]').click()
    def txt(s): return page.locator('#'+s).inner_text()
    for w in (320,380,740,812,1120):
        for theme in ('light','dark'):
            page.emulate_media(color_scheme=theme)
            page.set_viewport_size({'width':w,'height':930})
            for nm in ('gap','seam','arms'):
                tab(nm)
                page.evaluate('()=>new Promise(r=>requestAnimationFrame(()=>requestAnimationFrame(r)))')
                assert page.evaluate('document.documentElement.scrollWidth<=innerWidth'),(w,nm)
                assert page.evaluate('''()=>[...document.querySelectorAll('section:not([hidden]) svg text')].every(e=>{
                    let r=e.getBoundingClientRect(),s=e.ownerSVGElement.getBoundingClientRect();
                    return r.left>=s.left-2&&r.right<=s.right+2&&r.top>=s.top-2&&r.bottom<=s.bottom+2
                })'''),(w,nm)
                if 'CAPTURE_DIR' in os.environ and w in [320,1120] and theme=='light':
                    page.screenshot(path=str(out/f'{nm}{w}.png'),full_page=True)
    tab('gap')
    for axis in ('depth','label'):
        page.select_option('#axis',axis)
        for h in range(9):
            setval('level',h)
            for i in range(3):
                page.select_option('#pick',index=i)
                D,K=2+h,2+h
                if i==1 and axis=='label': D=K=2*2**h
                if i==2: K=2*2**h
                p=min_bits(gap(F(1,2**D),F(1,2**K)))
                assert f'{p} bits' in txt('verdict')
                page.locator('#less').evaluate('e=>e.click()')
                assert txt('bitnum')==str(p-1) and 'Ambiguous' in txt('verdict')
                page.locator('#fit').evaluate('e=>e.click()')
                assert txt('bitnum')==str(p) and 'Separated' in txt('verdict')
    tab('seam')
    for law in ('00','01','10','11'):
        for chip in (0,1):
            for x in (0,1):
                setval('law',law);setval('access',chip);setval('probe',x)
                assert ('Feasible' in txt('lawinfo'))==bool(chip or law[0]==law[1])
                assert [int(v) for v in page.locator('#laws tr td:last-child').all_text_contents()]==[x^int(v) for v in law]
    tab('arms')
    for i in range(4):
        page.select_option('#view',index=i)
        assert f'{i+1} → {i+1+int(i<2)}' in txt('armout')
    assert not errors,errors[:2]
    print('30 layouts, 54 thresholds checked on both sides, 16 release tests, 4 closure tests. No script errors.')
    b.close()

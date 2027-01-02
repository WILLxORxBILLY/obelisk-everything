from pathlib import Path
from shutil import which
from playwright.sync_api import sync_playwright
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=which('chromium'))
    p=b.new_page()
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path(__file__).with_name('atlas.html').read_text())
    assert 'Rank 89 of 90' in p.inner_text('#rank')
    assert 'exactly 2' in p.inner_text('#binary')
    p.click('[data-n="15"]')
    assert 'order 16' in p.inner_text('#scope') and 'order 13' in p.inner_text('#scope')
    assert '10 required' in p.inner_text('#contradiction')
    p.select_option('#divisor','5')
    assert '12 required' in p.inner_text('#contradiction')
    p.click('[data-n="31"]')
    assert 'order 32' in p.inner_text('#scope')
    assert 'bound is 1' in p.inner_text('#binary')
    assert 'Rank 991 of 992' in p.inner_text('#rank')
    p.select_option('#primeN','127')
    assert '16256' in p.inner_text('#total')
    first=p.inner_html('#read11')
    p.locator('#eleven button').last.click()
    assert first==p.inner_html('#read11')
    p.press('#time11','End')
    assert '1 possibility' in p.inner_text('#fibres')
    signal=p.inner_html('#read11')
    p.locator('#eleven button').last.click()
    assert signal!=p.inner_html('#read11')
    p.press('#time11','Home')
    assert '2048 possibilities' in p.inner_text('#fibres')
    p.click('[data-n="64"]')
    assert 'order 62' in p.inner_text('#scope')
    assert 'No odd' in p.inner_text('#contradiction')
    for el in ['rings','order','row','arrival']:
        for key in ['Home','End']:
            p.press('#'+el,key)
            assert 'NaN' not in p.inner_html('main')
    for i in range(8):
        p.locator('#cases button').nth(i).click()
        assert format(i,'03b') in p.inner_text('#seen')
    p.select_option('#precision','32')
    assert '64 possible' in p.inner_text('#classSize')
    p.select_option('#precision','64')
    p.press('#horizon','ArrowLeft')
    assert '64 possible' in p.inner_text('#classSize')
    p.press('#horizon','End')
    assert '1 possible' in p.inner_text('#classSize')
    p.press('#prep','Home')
    seen=set()
    for j in range(64):
        seen.add(p.text_content('#digits'))
        p.press('#prep','ArrowRight')
    assert len(seen)==64
    for n in p.locator('#carryN option').all_text_contents():
        p.select_option('#carryN',n)
        p.press('#bits','End')
        assert '1 independent direction left' in p.inner_text('#left')
        assert str(int(n)*(int(n)+1)-1) in p.inner_text('#path')
    for m in ['256','512']:
        p.select_option('#mod25',m)
        p.press('#until25','Home')
        for j,expected in enumerate([1,2,8]):
            assert str(expected if m=='512' else 1)+' distinct' in p.inner_text('#count25')
            p.press('#until25','ArrowRight')
    assert 'NaN' not in p.inner_html('main')
    p.click('[data-n="57"]')
    assert 'Rank 3305 of 3306' in p.inner_text('#rank')
    p.press('#order','End')
    assert 'Rank 3306 of 3306' in p.inner_text('#rank')
    assert '59291' in p.inner_text('#pivots')
    p.select_option('#resN','33')
    for i in range(3):
        assert str(int(i==2))+' of 1 pivots' in p.inner_text('#pivots')
        p.press('#resBits','ArrowRight')
    for n in p.locator('#resN option').all_text_contents():
        p.select_option('#resN',n)
        p.press('#resBits','End')
        assert 'one-dimensional' in p.inner_text('#pivots')
    for m in ['2048','4096']:
        p.select_option('#pulseMod',m)
        p.press('#pulseWord','Home')
        for j in range(8):
            p.press('#pulseK','Home')
            assert format(j,'03b')==p.inner_text('#word27')
            for k in range(3):
                assert str(8 if m=='2048' else 4>>k)+' possible' in p.inner_text('#pulseRead')
                p.press('#pulseK','ArrowRight')
            p.press('#pulseWord','ArrowRight')
    assert not p.evaluate("document.body.innerText.includes('NaN')")
    p.press('#lateBits','Home')
    for j in range(5):
        p.locator('#lateGrid button').nth(j).click()
        assert str(1<<j)+' distinct residues' in p.inner_text('#tied')
        assert p.locator('#lateGrid [aria-pressed="true"]').count()==16>>j
        p.press('#lateBits','ArrowRight')
    for n in p.locator('#tailN option').all_text_contents():
        p.select_option('#tailN',n)
        p.press('#tailBits','Home')
        for j in range(7,15):
            count=int(p.inner_text('#survive').split()[0])
            assert count-int(n)//(1<<(j-4)) in (0,1)
            p.press('#tailBits','ArrowRight')
    for w in [360,768,1280]:
        p.set_viewport_size({'width':w,'height':900})
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert not errors,errors
    b.close()
print('Passive atlas passed prime, composite and power of two, endpoints, 8 cases and three widths')

"""Offline check of the anchor laboratory in Chromium."""
from pathlib import Path
from playwright.sync_api import sync_playwright
from fractions import Fraction as F
from math import log2,isclose,isqrt
from bank import profile,V

assert __debug__
with sync_playwright() as api:
    browser=api.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path(__file__).with_name('anchor.html').read_text())
    assert not errors,errors
    assert page.evaluate('profiles')==[profile(i) for i in V]
    scores=page.evaluate('range(257).map(z=>range(31).map(j=>eraseScore(z,j+1,true)))')
    for z,a in enumerate(scores):
        for m,datum in enumerate(a,1):
            lo=1+isqrt(z-1) if z else 2
            assert datum['min']==lo
            p=datum['p']
            if m==16 and z>225:
                assert isclose(p,F(255+(z-1)**2,255*256))
            elif z==256 and m>16:
                assert isclose(p,F(257,m*m))
            else:assert p is None
    assert page.evaluate('range(257).every(z=>eraseScore(z,1,false).min===1)')
    tokens=page.evaluate('range(16).map(i=>range(5).map(q=>{const {N}=resource(i+1,q);return [N,range(161).map(j=>limit(N,j/20))]}))')
    for c,data in enumerate(tokens,1):
        for q,(N,curve) in enumerate(data):
            k=2**q
            assert N==k*min(c*k,16)
            assert curve==sorted(curve)
            for j,t in enumerate(curve):
                b=j/20
                if b>=log2(N):assert t==1
                elif not b:assert isclose(t,1/N)
                else:
                    assert 1/N<t<1
                    h=t*log2(t*N)+(1-t)*log2((1-t)*N/(N-1))
                    assert isclose(h,b,abs_tol=1e-10)
    rates=page.evaluate('range(10).map(c=>range(257).map(z=>causal(c,z)))')
    for c,table in enumerate(rates):
        for z,result in enumerate(table):
            assert result['top']==min(256,2**c)
            expected=z==1 if c==0 else z<=2**c
            assert result['ok']==expected and (result['req']<=c)==expected
    for width in (1260,375):
        page.set_viewport_size({'width':width,'height':900})
        def fit():
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        page.click('[data-page=erase]')
        for id_,expected in [('equal',16),('copied',1),('edge',15),('extra',16)]:
            page.click('#'+id_)
            assert int(page.inner_text('#need'))==expected
            assert page.locator('#residues i.on').count()==(1 if id_=='copied' else 256)
            fit()
        assert '257/289' in page.inner_text('#overtext')
        page.fill('#m','15')
        assert 'Incompatible' in page.inner_text('#eraseNote')
        page.click('[data-page=retain]')
        for id_,threshold in [('full',8),('oneBit',1),('oneQubit',2)]:
            page.click('#'+id_)
            assert int(page.inner_text('#sat').split()[0])==threshold
            page.click('#leak')
            assert page.inner_text('#false')=='100%'
            fit()
        page.click('[data-page=region]')
        for c in range(10):
            page.fill('#cap',str(c))
            assert page.locator('#reachable i.on').count()==min(256,2**c)
        page.click('#gone')
        page.fill('#score','0')
        assert 'necessary' in page.inner_text('#result')
        page.fill('#score','1')
        assert 'bypass can' in page.inner_text('#result')
        fit()
    assert not errors,errors
    browser.close()
print('7967 erasure limits, 12880 retained-correlation budgets, 2570 bypass scores, two widths passed')

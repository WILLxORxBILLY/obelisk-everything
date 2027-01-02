"""Offline browser test with no network or device inputs."""
from math import sqrt
from pathlib import Path
from playwright.sync_api import sync_playwright
from bank import V,q,B
from finite_cut import book
assert __debug__
with sync_playwright() as api:
    b=api.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    p=b.new_page()
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path(__file__).with_name('cut.html').read_text())
    assert not errors,errors
    assert p.evaluate('pts')==[x for x in V if x and not q(x)]
    assert p.evaluate('Array.from({length:65536},(_,i)=>encode(i))')==book()
    assert p.evaluate('Array.from({length:65536},(_,i)=>comp(i>>8,i&255))')==[B(i,j) for i in V for j in V]
    for width in [375,1260]:
        p.set_viewport_size(dict(width=width,height=900))
        p.click('#yes')
        initial=p.text_content('#middle')
        p.click('#flip')
        assert initial!=p.text_content('#middle')
        assert p.locator('#script .a').count()==22
        assert p.locator('#script .c').count()==17
        p.select_option('#slot','1')
        assert p.locator('#matrix .picked').count()==1
        p.click('#no')
        assert 'Reverse' in p.inner_text('#front')
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        p.click('#yes')
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        for k in range(17):
            v=p.evaluate('''k=>{$('cap').value=k;costs();return $('bound').textContent}''',k)
            assert abs(float(v[:-1])-50*(1+sqrt(1-128/270*(1-2**(k-16)))))<.000051
        for j,s in enumerate(['Impossible','90','18','10','2','2','2','2','1']):
            assert p.evaluate('''k=>{$('q').value=k;costs();return $('alphabet').textContent}''',j)==s
    assert not errors,errors
    b.close()
    print('front lab 65536 scripts, 65536 signs, 135 questions per slot, 17 capacities and 9 alphabet minima, desktop and mobile passed')

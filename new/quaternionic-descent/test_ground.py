"""Offline Obelisk clock and grounding lab, verified against signed bank.py."""
from fractions import Fraction as F
from math import isclose
from pathlib import Path
from playwright.sync_api import sync_playwright
from bank import profile, actors, layers, eta, B, V

assert __debug__

def close(x,y):
    assert isclose(x,y,rel_tol=1e-12,abs_tol=1e-16),(x,y)

def dyadic(L):
    # Exact all-block sum for any L. The start residue 2^k mod L
    # eventually cycles. A whole block contributes floor(2^k/L)
    # copies to each phase plus one on the initial remainder arc.
    out=[F(4,7*L)]*L
    out[0]+=F(3,7)
    j,w,history=1,F(3,7),{}
    corrections=[]
    while j not in history:
        history[j]=len(corrections)
        corrections.append([w*(int((i-j)%L<j)-F(j,L)) for i in range(L)])
        w/=8
        j=2*j%L
    cycle=history[j]
    ratio=F(1,8)**(len(corrections)-cycle)
    for i in range(L):
        out[i]+=sum(v[i] for v in corrections[:cycle])+sum(v[i] for v in corrections[cycle:])/(1-ratio)
    assert sum(out)==1
    return out

with sync_playwright() as api:
    browser=api.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.on('request',lambda r:errors.append(r.url))
    page.set_content(Path(__file__).with_name('ground.html').read_text())
    assert not errors,errors
    assert page.evaluate('profiles')==list(map(profile,V))
    assert page.evaluate('actors')==actors and page.evaluate('sizes')==[sum(map(len,layers[:n])) for n in range(1,len(layers)+1)]
    assert page.evaluate('partners')==[[b for b in actors if B(a,b)] if a in actors else [] for a in V]
    for i,(a,b,s) in enumerate(page.evaluate('pairs.map(([x,y])=>[x,y,eta(x,y)])')):
        assert a==next(u for u in actors if (u^i) in actors) and b==a^i and s==eta(a,b)
    assert page.evaluate('signs')==[[(-1)**B(i,j) for j in V] for i in V]
    for L,block in enumerate(page.evaluate('seq(63).map(i=>stats(i+2,"tail",0,0))'),2):
        p=dyadic(L)
        for x,y in zip(block['p'],p):close(x,y)
        close(block['reject'],sum(p[-2:])*F(255,256))
        assert block['mean']==3
    for L,row in enumerate(page.evaluate('seq(63).map(i=>seq(128).map(K=>stats(i+2,"flat",0,K).hit))'),2):
        n=0
        for K,hit in enumerate(row):
            n+=int(K%L>=L-2)
            close(hit,F(n,K+1))
            assert (hit==0)==(K<L-2)
    data=page.evaluate('seq(63).map(i=>seq(95).map(j=>{const {hit,mean}=stats(i+2,"geo",(j+5)/100,0);return [hit,mean]}))')
    for L,row in enumerate(data,2):
        for j,(hit,mean) in enumerate(row,5):
            r=F(j,100)
            target=(1-r*r)*r**(L-2)/(1-r**L)
            assert isclose(hit,target,rel_tol=1e-12) and hit>0
            close(mean,2+r/(1-r))
    for width in (1260,375):
        page.set_viewport_size({'width':width,'height':900})
        def fit():
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
            assert page.evaluate('[...document.querySelectorAll("section:not([hidden]) article")].every(a=>a.scrollWidth<=a.clientWidth+1)')
        page.click('[data-tab=clock]')
        page.click('#blind')
        assert page.inner_text('#miss')=='0%' and 'Blind spot' in page.inner_text('#conclusion')
        page.click('#hit')
        assert page.input_value('#depth')=='30' and '1/256' in page.text_content('#dial')
        page.click('#step');assert 'first call' in page.inner_text('#action')
        page.click('#step');assert 'Both calls' in page.inner_text('#action')
        page.click('#more')
        assert page.inner_text('#miss')!='0%' and page.inner_text('#calls')=='3'
        page.fill('#length','64');page.fill('#ratio','5')
        fit()
        page.click('#slow');fit()
        page.fill('#length','2')
        assert page.inner_text('#miss')=='99.609%' and page.inner_text('#calls')=='3'
        page.click('[data-tab=mask]')
        page.click('#first')
        assert page.locator('#signs i.neg').count()==128
        assert '−1' in page.inner_text('#effect')
        page.click('#identity')
        assert 'Negative' in page.inner_text('#maskSign')
        page.click('#constant')
        assert page.locator('#signs i.neg').count()==0
        fit()
        page.click('[data-tab=pair]')
        page.select_option('#actor',str(actors[-1]))
        assert page.locator('#friends i.live').count()==56
        page.click('#local');assert 'compatible' in page.inner_text('#violation')
        page.click('#cross');assert 'exceeds' in page.inner_text('#violation')
        page.click('#ideal')
        assert page.inner_text('#chsh')=='2.8284' and page.inner_text('#count')=='6,720'
        fit()
    assert not errors,errors
    browser.close()
print('63 clocks, 5985 geometric and 8064 cutoff scores, 63 exact heavy tails, 65536 signs, 6720 hot pairs, desktop and mobile passed')

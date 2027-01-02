from pathlib import Path
from playwright.sync_api import sync_playwright
from math import comb
with sync_playwright() as api:
    browser=api.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    for width in (1280,375):
        p=browser.new_page(viewport=dict(width=width,height=860))
        errors=[]
        p.on('pageerror',lambda e:errors.append(str(e)))
        p.set_content(Path('paths.html').read_text())
        for i in range(32):
            p.evaluate('i=>{document.querySelector("#clear").click();document.querySelectorAll("#mask button").forEach((b,j)=>{if(i>>j&1)b.click()})}',i)
            r=i.bit_count()
            assert p.inner_text('#cost')==str(4*r)
            assert p.inner_text('#index')==format(729**r,',')
            assert p.inner_text('#number')==str(comb(5,r))
            assert p.evaluate("document.documentElement.scrollWidth<=innerWidth")
        def check(x,y,z):
            assert [int(p.inner_text('#'+k)) for k in ('base','meet','joins')]==[x,y,z]
        check(15,17,1)
        p.click('#full')
        check(4095,4131,18)
        p.click('#blocked')
        check(2048,2048,0)
        p.click('#square')
        p.select_option('#charge','free')
        check(16,16,0)
        p.select_option('#charge','tau')
        for j in (1,2,5,6):
            for _ in range(2): p.click(f'#grid button:nth-child({j})')
        check(0,0,0)
        assert 'No τ output' in p.inner_text('#result')
        counts=p.evaluate("""()=>{let n=[0,0,0]; for(const item of document.querySelector('#actor').options){
            document.querySelector('#actor').value=item.value; actor();
            const answer=document.querySelector('#outcome').textContent;
            n[answer.startsWith('Executable')?0:answer.startsWith('Fixed')?1:2]++}return n}""")
        assert counts==[6,14,100]
        assert p.evaluate("document.documentElement.scrollWidth<=innerWidth")
        assert not errors,errors
        p.close()
    browser.close()
print('Paths explorer: desktop and phone, all 32 masks, flexible, forced, empty, free outputs and all 120 turns passed.')

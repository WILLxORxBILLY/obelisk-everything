"""Exercise the offline visualization and compare with direct enumeration."""
from itertools import product
from collections import Counter
from pathlib import Path
from playwright.sync_api import sync_playwright
import sys,shutil

def play(a,b,w):
    for i in w:
        a,b = (6-a-b,a) if i=='F' else (b,6-a-b)
    return a,b

def label(x):
    return '('+', '.join('0abp'[i] for i in x)+')'

with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    errors=[]
    for width in [360,1100]:
        page=browser.new_page(offline=True, viewport={'width':width,'height':1050})
        page.on('pageerror',lambda error:errors.append(str(error)))
        page.set_content(Path(__file__).with_name('index.html').read_text())
        page.set_default_timeout(4000)
        if len(sys.argv)>1:
            page.screenshot(path=str(Path(sys.argv[1])/f'orientation-{width}.png'),full_page=True)
        for a,b in [(1,2),(2,1)]:
            for depth in range(6):
                dist=Counter(play(a,b,path) for path in product('FR',repeat=depth))
                for path in product('FR',repeat=depth):
                    result=page.evaluate("""path=>{
                       document.getElementById('clear').click()
                       for(const k of path)document.getElementById(k).click()
                       return ['current','left','right','total','collision','stop','bit'].map(k=>document.getElementById(k).textContent)
                    }""",list(path))
                    now=play(a,b,path)
                    assert result[:5]==[label(now), label(play(*now,'F')),label(play(*now,'R')),
                        str(2**depth),str(dist[now])]
                    assert result[5].startswith('Yes')==(len(set(path))<=1 and depth<=2)
                    assert result[6].endswith(str(a-1))
                    assert page.evaluate('document.documentElement.scrollWidth<=window.innerWidth')
            page.click('#swap')
        page.click('#F')
        page.click('#undo')
        assert page.inner_text('#current')=='(a, b)'
        page.evaluate("()=>{for(let i=0;i<41;i++)document.getElementById('R').click()}")
        assert page.is_disabled('#F') and page.is_disabled('#R') and page.locator('li').count()==41
        assert page.evaluate('document.documentElement.scrollWidth<=window.innerWidth')
        page.close()
        print(width,'PASS · 126 paths, swap, undo and limit')
    browser.close()
    assert not errors,errors
    print('PASS')

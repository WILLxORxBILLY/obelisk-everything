"""Offline responsive rendering and functional tests. No network or user browser."""
import os
from pathlib import Path
from fractions import Fraction as F
from playwright.sync_api import sync_playwright
from importlib.metadata import version
assert __debug__
with sync_playwright() as api:
    b=api.chromium.launch(executable_path=os.environ.get('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    print('Chromium',b.version,'Playwright',version('playwright'))
    page=b.new_page(viewport={'width':1080,'height':940},offline=True)
    page.set_default_timeout(4000)
    errors=[]
    page.on('pageerror',lambda err:errors.append(str(err)))
    page.set_content(Path('index.html').read_text())
    def tab(name):page.locator('[data-for='+name+']').click()
    def txt(s):return page.locator('#'+s).inner_text()
    def click(s):page.locator('#'+s).click()
    def pick(s,n):page.select_option('#'+s,str(n))
    def stats(s):return [int(x) for x in page.locator('#'+s+' .big').all_inner_texts()]
    for w in (320,380,740,790,1080):
        page.set_viewport_size({'width':w,'height':940})
        for mode in ['light','dark']:
            page.emulate_media(color_scheme=mode)
            for name in ['book','full','read']:
                tab(name)
                assert page.evaluate('document.documentElement.scrollWidth<=innerWidth'),(w,name)
                assert page.evaluate('''()=>[...document.querySelectorAll("section:not([hidden]) svg text")].every(el=>{
                    let r=el.getBoundingClientRect(),s=el.ownerSVGElement.getBoundingClientRect();
                    return r.left>=s.left-1&&r.right<=s.right+1&&r.top>=s.top-1&&r.bottom<=s.bottom+1})'''),(w,name)
                if os.getenv('CAPTURE_DIR') and mode=='light' and w in (320,1080):
                    page.screenshot(path=str(Path(os.environ['CAPTURE_DIR'])/f'net-{name}{w}.png'),full_page=True)
    tab('book')
    for n in range(1,8):
        pick('m',n)
        assert stats('bstats')==[n,n+1,0]
        before=txt('groups');pic=page.locator('#pic').inner_html()
        click('flip')
        assert txt('groups')==before and pic!=page.locator('#pic').inner_html()
        for j in range(n+1):
            page.select_option('#choice',index=j)
            assert page.locator('.chosen').inner_text()==str(j)
        click('spine')
        assert stats('bstats')==[n-1,1 if n==1 else 2 if n==2 else n+1,int(n<3)]
        click('spine')
        for j in range(1,n+1):
            page.locator(f'[data-key=A{j}]').click()
            assert stats('bstats')==[n-j,n-j+1,j.bit_length()]
    click('example');assert stats('bstats')==[2,4,0]
    click('collision');assert stats('bstats')==[1,2,1]
    tab('full')
    for x,count in enumerate([1,2,4,8]):
        pick('leaves',x)
        assert stats('sstats')==[3+x,[1,2,4,7][x],2]
        assert page.locator('#tris button').count()==count
        for i in range(count):
            page.locator('#tris button').nth(i).click()
            initial=txt('walk')
            click('dual')
            assert ('Identity' in initial)!=('Identity' in txt('walk'))
    tab('read')
    for mask in range(8):
        for j,x in enumerate((4,2,1)):
            z=page.locator('#digits button').nth(j)
            if bool(mask&x)!=(z.get_attribute('aria-pressed')=='true'):z.click()
        sizes=[sum(i&mask==j for i in range(6)) for j in range(8)]
        k=sum(bool(a) for a in sizes)
        assert stats('rstats')==[k,k-1,(max(sizes)-1).bit_length()]
    for f in ['regular','flat']:
        pick('approach',f)
        for h in range(2,13):
            page.locator('#depth').evaluate('(e,h)=>{e.value=h;e.dispatchEvent(new Event("input"))}',h)
            d=F(1,2**h)
            u=d if f=='regular' else F(1,2**(2**(h-1)))
            a=2*u/(1-u*u);c=2*u*u/(1-u**4)
            gap=d*((1+a*a)/(1-a*a)-(1+c*c)/(1-c*c))
            click('enough');p=int(txt('pvalue'))
            assert F(1,2**p)<gap<=F(1,2**(p-1)) and 'Separable' in txt('decision')
            click('less');assert int(txt('pvalue'))==p-1 and 'Ambiguous' in txt('decision')
    click('reset');assert int(txt('pvalue'))==24
    assert not errors,errors
    print('5 viewports x 2 themes x 3 panels. Books 1..7, 15 dual triangle checks, 8 rail masks, 44 threshold checks. No page errors.')
    b.close()

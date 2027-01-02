"""Optional offline Chromium checks for boundary.html. No hosted page required."""
from pathlib import Path
from fractions import Fraction as F
from playwright.sync_api import sync_playwright
from bank import rows, B
from locator import images, apply, menus, bases

with sync_playwright() as run:
    browser=run.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda err:errors.append(str(err)))
    page.set_content(Path(__file__).with_name('boundary.html').read_text())
    assert not errors, errors
    assert page.evaluate('rows')==rows
    assert page.evaluate('menus')==menus and page.evaluate('bases')==bases
    routes=0
    for h in range(3):
        cols,m=images(h,17)
        expected={0:0}
        for j in range(17):
            for x in menus[h]:
                code=apply(cols[j],sum(B(x,t)<<i for i,t in enumerate(bases[h])))
                assert expected.setdefault(code,j+1)==j+1
                routes+=1
        assert dict(page.evaluate('h=>Array.from(owners[h])',h))==expected
        actual=page.evaluate('h=>int(101).map(a=>[1,2,4,8,16].map(k=>stats(h,a,k)))',h)
        for step,data in enumerate(actual):
            a=F(800+step,900)
            for k,row in zip((1,2,4,8,16),data):
                w=F(1,2)+F(k-1,30)
                assert F(*row['r'])==[1-a/16,F(31,32),F(17,32)][h]
                assert F(*row['s'])==[1-a*k/16-(1-a)*w,1-F(k,16),1-w][h]
    for k in (0,1,2,4,8,16):
        trial=page.evaluate('k=>int(256).map(i=>memscore(i+1,k===0,k))',k)
        for j,val in enumerate(trial,1):
            mean=min(1,F(j*k,16) if k else F(j,256))
            assert val['s']==mean and val['p']==(1+mean)/2
    for h,minimum in enumerate([1.0304805583,1.0297724209,.9971803989]):
        data=page.evaluate('h=>int(1001).map(i=>envelope(h,i/1000).bits)',h)
        assert abs(data[0]-minimum)<1e-9 and data[-1]==0
        assert all(x>=y for x,y in zip(data,data[1:]))
    def fit():
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    for width in (1260,375):
        page.set_viewport_size({'width':width,'height':960})
        for i in range(4):
            page.locator('nav button').nth(i).click()
            fit()
            if i==0:
                for h,label in enumerate(['17/18','31/32','17/32']):
                    page.locator('#motion button').nth(h).click()
                    assert label in page.inner_text('#twobars')
                    fit()
                page.locator('#motion button').first.click()
                page.fill('#blend','100')
                assert '15/16' in page.inner_text('#twobars')
                page.fill('#blend','0')
            if i==1:
                for h in range(3):
                    page.locator('#menu button').nth(h).click()
                    page.locator('#sockets button').nth(16).click()
                    page.click('#another')
                    assert page.inner_text('#answer')=='Site 17'
                    fit()
                    page.locator('#sockets button').nth(17).click()
                    assert page.inner_text('#answer')=='Idle'
                    page.locator('#sockets button').first.click()
                page.uncheck('#attached')
                assert page.inner_text('#answer')=='Site unresolved'
                page.check('#attached')
            if i==2:
                page.select_option('#model','flat')
                page.fill('#memory','64')
                assert page.inner_text('#pfrac')=='5/8'
                page.select_option('#model','rank')
                page.select_option('#k','8')
                page.fill('#memory','2')
                assert page.inner_text('#pfrac')=='1'
            if i==3:
                page.select_option('#send','16')
                page.fill('#duration','4')
                assert '36.15%' in page.inner_text('#timing')
                page.fill('#duration','2')
                assert 'speed bound alone' in page.inner_text('#status')
            fit()
            if __import__('os').environ.get('BOUNDARY_SCREENSHOTS'):
                page.screenshot(path=f'/tmp/boundary-{width}-{i}.png',full_page=True)
    browser.close()
    assert not errors, errors
    print(routes,'physical routes, 1515 two-use settings, 1536 memory bounds, 3003 entropy values and two viewport widths passed')

"""Test the offline document in Chromium. Pass --write to regenerate figures."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import json, sys
root = Path(__file__).resolve().parent
data = json.loads((root/'bridge.json').read_bytes())
names = ['guards','escape','anchors','tails','scale','word']
err = []
fig = root/'figures'
write = '--write' in sys.argv
if write:
    fig.mkdir(exist_ok=True)

def layout():
    assert not err,err
    assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    bad = page.evaluate("""[...document.querySelectorAll('button, td, th, .box, .stat')].filter(
    x=>x.scrollWidth>x.clientWidth+1).map(x=>x.textContent.slice(0,55))""")
    assert not bad,bad

def click(i):
    page.locator('nav button').nth(i).click()
    page.wait_for_function('n=>location.hash==="#"+n',arg=names[i])
    layout()

def stats():
    return page.locator('.stat strong').all_text_contents()

def setview(i,fields):
    page.evaluate('()=>{section='+str(i)+';'+fields+';paint()}')
    assert not err,err
    if i!=2 or page.evaluate('x===0 && label===0'):
        layout()

with sync_playwright() as pw:
    browser = pw.chromium.launch(executable_path='/usr/bin/chromium')
    print('Chromium',browser.version)
    page = browser.new_page(viewport={'width':1200,'height':850})
    page.on('pageerror',lambda e:err.append(str(e)))
    page.set_content((root/'bridge.html').read_text())
    page.evaluate('document.fonts.ready')
    layout()
    for i,name in enumerate(names):
        click(i)
        page.evaluate('document.activeElement.blur();scrollTo(0,0)')
        page.mouse.move(1,1)
        png=page.screenshot(full_page=True,animations='disabled')
        path=fig/(name+'.png')
        if write:
            path.write_bytes(png)
        assert path.read_bytes()==png,name
        print(name,len(png),'bytes')
    for t,a in enumerate(data['native']['pairs']):
        for b in range(3):
            setview(0,f't={t};stage={b}')
            assert int(stats()[2])==[a['independent_before'],4,a['independent_after']][b]
    for live,c in enumerate(data['cuts']):
        for m in range(1,7):
            for i,r in enumerate(q for q in c['rows'] if q['m']==m):
                setview(1,f'live={live};m={m};pair={i}')
                assert stats()[0]==str(r['rank']) and stats()[3]==str(r['size'][1])+' bits'
    assert page.evaluate('''()=>{
        section=2
        let verified=0
        D.families.forEach((d,f)=>{
            fam=f
            d.tests.forEach((item,i)=>{
                const xb=Math.floor(i/d.n)
                anchor=i%d.n; x=Math.floor(xb/2);label=xb%2
                paint()
                let result=document.querySelectorAll('.stat strong')[3].textContent
                if ((result==='Pass')!==Boolean(item[2])) throw Error('block '+f+' '+i)
                verified++
            })
        })
        return verified
    }''')==sum(len(d['tests']) for d in data['families'])
    layout()
    for r in data['tails']:
        setview(3,f"jlen={r['m']};level={r['t']}")
        assert int(stats()[0])==r['m']-r['t']
    for i,r in enumerate(data['scale']):
        k=i%len(data['width'])
        setview(4,f"p={r['p']};cap={i%5};chart={k}")
        assert stats()[1]==format(r['rank'],',')
        assert ['unary panel','intermediate minimum','intermediate minimum','intermediate minimum','full cube'][i%5] in page.locator('.note').first.inner_text()
        assert stats()[2]==format(data['width'][k]['clauses'],',')
        n=min(7,r['rank'])
        assert page.locator('table.matrix .hot').count()==n*(n+1)//2
    for i,s in enumerate(data['stops']):
        for j,r in enumerate(s['views']):
            setview(5,f'caseId={i};filter={j}')
            assert stats()[2:]==[r['force'],' / '.join(map(str,r['ratio'])) if r['ratio'] else 'Undefined']
    page.set_viewport_size({'width':390,'height':860})
    for i in range(len(names)):
        click(i)
        for item in page.locator('select').all():
            item.select_option(index=0)
            layout()
    click(0)
    page.locator('#page button').first.click()
    assert stats()[2]=='0'
    browser.close()
assert not err,err
print('PASS six views, mobile layout, fixed encodings, ranks, covers, tails, parity and Force')

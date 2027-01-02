from playwright.sync_api import sync_playwright
import shutil,pathlib,sys
with sync_playwright()as engine:
    b=engine.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    p=b.new_page(viewport={'width':1120,'height':1080})
    errors=[]
    p.on('pageerror',lambda e:errors.append(e))
    p.set_content(pathlib.Path('Atlas.html').read_text())
    assert p.locator('svg').evaluate('e=>[...e.querySelectorAll("text")].every(t=>t.getBBox().x+t.getBBox().width<1120)')
    if len(sys.argv)>1:p.screenshot(path=sys.argv[1])
    p.evaluate("""()=>{for(let a=0;a<28;a++)for(let b=0;b<28;b++){el('a').value=a;el('b').value=b;el('basis').value=b;charges()}}""")
    for n in range(1,13):
        p.locator('#n').fill(str(n))
        for id in ('one','pairs','all'):
            p.locator('#'+id).click()
            r=3**n if id!='one' or n<3 else 26 if n==3 else 4*2**n
            assert 'rank '+str(r)+' of '+str(3**n)+'.' in p.locator('#out').inner_text()
    p.locator('#cuts input').first.uncheck()
    p.locator('#cuts input').nth(1).uncheck()
    assert 'rank '+str(26*3**9)+' of' in p.locator('#out').inner_text()
    for j in range(4):
        p.select_option('#mode',index=j)
        score=p.locator('#score').inner_text()
        if j==0:assert score=='28 / 28 exact triples · 4 entries changed'
        elif j==1:assert score=='25 / 28 exact triples · 0 entries changed'
        else:assert not score.startswith('28 /')
    assert not errors,errors
    b.close()
print('PASS 784 label pairs and 37 partition states and four decoders')

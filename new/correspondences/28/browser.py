from playwright.sync_api import sync_playwright
import shutil,pathlib
with sync_playwright()as engine:
    b=engine.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    p=b.new_page(viewport={'width':1120,'height':850})
    p.set_content(pathlib.Path('Atlas.html').read_text())
    assert p.locator('svg').evaluate('e=>[...e.querySelectorAll("text")].every(t=>t.getBBox().x+t.getBBox().width<1120)')
    for j in range(3):
        p.select_option('#op',index=j)
        for n in range(1,13):
            p.locator('#n').fill(str(n))
            assert 'rank '+str((4 if j==1 else 3)**n)+' of' in p.locator('#out').inner_text()
    b.close()
print('PASS 36 atlas states')

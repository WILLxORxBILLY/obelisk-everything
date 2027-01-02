from playwright.sync_api import sync_playwright
import json,pathlib,sys
with sync_playwright() as p:
 b=p.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
 t=b.new_page()
 t.on('pageerror',lambda e:print(e))
 t.set_content(pathlib.Path("atlas.html").read_text())
 assert t.evaluate('witnesses')==json.load(open(sys.argv[1]))
 assert t.evaluate('pairs.length')==6720
 for w in (1260,375):
  t.set_viewport_size({'width':w,'height':930})
  for j in range(4):
   t.locator('nav button').nth(j).click()
   assert t.evaluate('document.documentElement.scrollWidth<=innerWidth')
   if j==0:
    t.locator('#actors button').first.click()
    assert t.inner_text('#coverage')!='100 / 100'
    t.locator('#actors button').first.click()
    t.locator('#cell25').click()
   if j==1:
    t.select_option('#contract','8')
    t.click('#clear')
    t.locator('#commands button').first.dblclick()
    assert '−J(0)' in t.inner_text('#total') and 'home' in t.inner_text('#displacement')
   if j==2:
    t.click('#resetGauge')
    t.select_option('#pair','6679')
    t.locator('#pivots button').first.click()
    assert '−1' in t.inner_text('#answer')
    t.click('#bypass')
    assert '+1' in t.inner_text('#answer')
   if j==3:
    t.click('#home')
    t.locator('#ops button').first.dblclick()
    assert t.inner_text('#overlap')=='0 / 72'
    t.locator('#views button').last.click()
    assert t.locator('#signs .pos,#signs .neg').count()==100
    t.locator('#ops button').first.dblclick()
    assert t.inner_text('#overlap')=='72 / 72'
   if len(sys.argv)>2 and w==1260 and j==0:t.screenshot(path=sys.argv[2],full_page=True)
 b.close()
print('Desktop and mobile controls passed, all native witnesses match')

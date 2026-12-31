from pathlib import Path
from playwright.sync_api import sync_playwright
with sync_playwright() as p:
 b=p.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
 page=b.new_page(viewport={'width':1060,'height':1600})
 errors=[]
 page.on('pageerror',lambda err: errors.append(str(err)))
 page.set_content(Path('atlas.html').read_text())
 for name in ['walk','spin']:
  svg=page.locator('#'+name+' svg')
  Path(name+'.svg').write_text(svg.evaluate('e=>e.outerHTML')+'\n')
  assert svg.is_visible()
 assert '1/512, 1/128' in page.locator('#gap').inner_text()
 import json, fractions
 s=json.load(open('six.json'))
 for k,c in enumerate(s['six_bin_controls']):
  page.select_option('#cell',index=k)
  assert page.evaluate('k=>rows.slice(0,5).map(r=>r.map(x=>x[k]))',k)==[[int(fractions.Fraction(x)*2*4**t) for x in row] for t,row in enumerate(c['gap'])]
 for i,t in enumerate([4,4,5,11]):
  page.select_option('#bank',index=i)
  page.locator('#tick').press('End')
  assert '10 of 10' in page.locator('#gap').inner_text()
  page.locator('#tick').press('ArrowLeft')
  assert '10 of 10' not in page.locator('#gap').inner_text()
 page.click('#dec')
 assert '0.027211' in page.locator('#delta').inner_text()
 for w in [375,1060]:
  page.set_viewport_size({'width':w,'height':900})
  assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
 assert not errors,errors
 b.close()
 print('PASS two plates, four deadlines, December preset, 375 and 1060 CSS px')

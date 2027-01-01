from playwright.sync_api import sync_playwright
from pathlib import Path
import json
E=json.load(open('data/energy.json'))
D=json.load(open('data/drive.json'))
with sync_playwright() as playwright:
 b=playwright.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
 page=b.new_page(viewport=dict(width=1440,height=1080),device_scale_factor=1.25)
 errors=[];page.on('pageerror',lambda e:errors.append(str(e)))
 page.set_content(Path('Act.html').read_text())
 page.screenshot(path='Plate.png',full_page=True)
 for key in ['pos','neg']:
  page.click('#'+key)
  R=page.evaluate('routes')
  assert len(R)==8
  for i,r in enumerate(R):
   v=next(d for d in D['run'] if d['word']==r['h'])
   assert v['sign']==('Plus' if key=='pos' else 'Minus')
   assert all((c['x'],c['w'],c['r'],c['p'],c['m'])==(t['x'],t['w'],t['mark'],t['p'],t['menu']) for c,t in zip(r['cuts'],v['trace']))
   saved=E['Plus' if key=='pos' else 'Minus']
   assert len(r['cuts'])==10
   for j,c in enumerate(r['cuts']):
    assert 2*c['e']==saved['origin']-2*j
    assert [[a,d] for z,a,t,ok,d in saved['edges'] if z==[c['x'],c['w']]]==[[a,d*2] for a,d in c['entries']]
   page.select_option('#path',index=i);page.click('#finish')
   assert 'certifying' in page.inner_text('#hit')
 for k,n in [('eq',8),('off',0),('over',9),('jump',5)]:
  page.click('#'+k);assert int(page.input_value('#cut'))==n
 page.set_viewport_size(dict(width=390,height=950))
 assert page.evaluate('document.documentElement.scrollWidth<=innerWidth') and not errors
 b.close()
print('16 complete routes, 160 displayed states, four drive controls and mobile width passed.')

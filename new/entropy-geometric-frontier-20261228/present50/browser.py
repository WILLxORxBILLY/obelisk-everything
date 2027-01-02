from pathlib import Path
import hashlib,os
from playwright.sync_api import sync_playwright
assert __debug__
with sync_playwright()as w:
 b=w.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),headless=True,args=['--no-sandbox'])
 for width in [1280,375]:
  p=b.new_page(viewport={'width':width,'height':920},offline=True);errors=[]
  p.on('pageerror',lambda e:errors.append(str(e)));p.on('console',lambda e:errors.append(e.text)if e.type=='error'else None)
  p.set_content(Path('atlas/Atlas.html').read_text())
  try:p.wait_for_selector('#files table',state='attached',timeout=5500)
  except:print(errors);raise
  for k,h in p.evaluate("Object.entries(checkData.source).map(([k,v])=>[k,v[0]])"):
   assert hashlib.sha256(Path(k).read_bytes()).hexdigest()==h
  for k,(h,s) in p.evaluate("checkData.source").items():
   assert hashlib.sha256(s.encode()).hexdigest()==h,k
  for name in ['live','reset','law','face','privacy','work','cone','data']:
   p.click(f'[data-tab={name}]')
   assert p.evaluate('document.documentElement.scrollWidth')==width,name
   assert not p.evaluate("""()=>[...document.querySelectorAll('section:not([hidden]) svg text')].some(t=>{
    let r=t.getBBox(),v=t.ownerSVGElement.viewBox.baseVal.width;return r.x<0||r.y<0||r.x+r.width>v||r.y+r.height>t.ownerSVGElement.viewBox.baseVal.height})"""),name
   if os.getenv('PROOFS'):p.screenshot(path=os.environ['PROOFS']+f'/ui{width}{name}.png',full_page=True)
  assert p.evaluate("Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)&&document.images.length===8")
  p.click('[data-tab=live]')
  assert p.locator('#sr button').count()==36
  p.click('#rev');assert 'Refused' in p.inner_text('#liveScore')
  p.click('#meet');assert 'Refused' not in p.inner_text('#liveScore')
  p.click('[data-tab=law]')
  assert 'Exact' in p.inner_text('#fs')
  p.click('#third');assert '1361/5556915' in p.inner_text('#fs')
  p.click('#adapt');assert '1/4095' in p.inner_text('#fs')
  assert p.evaluate("document.documentElement.scrollWidth")==width
  p.click('[data-tab=face]');p.click('#linked')
  assert 'Outside' in p.inner_text('#fscore')
  p.eval_on_selector('#lost',"(e)=>{e.value=2;e.dispatchEvent(new Event('input'))}")
  assert 'Inside' in p.inner_text('#fscore')
  p.click('[data-tab=reset]')
  p.select_option('#wk','2');p.select_option('#wa','2');assert 'direct' in p.inner_text('#wc')
  p.click('[data-tab=privacy]')
  assert p.evaluate("""()=>{let {put,priv,O,H}=checkData;return Object.keys(O).filter(k=>O[k].tree).map(k=>{put('policy',k);return H.S.filter(i=>{put('grade',i);priv();return document.getElementById("pool").innerText.includes('Possible grades')}).length})}""")==[135]*3
  p.click('[data-tab=work]');p.click('#next');assert '[]' not in p.inner_text('#witness')
  p.click('[data-tab=cone]');p.click('#mixed');assert p.locator('#rows tbody tr').count()==512
  p.click('#flat');assert p.locator('#rows tbody tr').count()==1
  assert p.evaluate('checkData.D.requests.length===180&&checkData.J.modes.length===4320&&checkData.csv.length===4383&&checkData.E.planes.length===240')
  assert not errors,errors
  print(width,'eight offline tabs, eight plates, 405 opening paths, thresholds, adverse controls, source hashes passed')
 b.close()

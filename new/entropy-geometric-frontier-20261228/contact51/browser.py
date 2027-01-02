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
  for name in ['live','pool','monitor','census','stock','cost','phase','cone','data']:
   p.click(f'[data-tab={name}]')
   assert p.evaluate('document.documentElement.scrollWidth')==width,name
   assert not p.evaluate("""()=>[...document.querySelectorAll('section:not([hidden]) svg text')].some(t=>{
    let r=t.getBBox(),v=t.ownerSVGElement.viewBox.baseVal.width;return r.x<0||r.y<0||r.x+r.width>v||r.y+r.height>t.ownerSVGElement.viewBox.baseVal.height})"""),name
   if os.getenv('PROOFS'):p.screenshot(path=os.environ['PROOFS']+f'/ui{width}{name}.png',full_page=True)
  p.wait_for_function('Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)&&document.images.length===8')
  p.click('[data-tab=live]');p.click('#risk')
  assert p.locator('[data-g="0"]').is_disabled()
  p.uncheck('#guard');p.click('[data-g="0"]');assert 'Trapped' in p.inner_text('#decision')
  p.click('#stuck');assert 'Deadlocked' in p.inner_text('#decision')
  p.click('#zero')
  for i in range(36):p.locator(f'[data-g="{i}"]').evaluate('(e)=>{if(e.disabled)throw Error("bad path");e.click()}')
  assert 'Complete' in p.inner_text('#decision') and '46' in p.inner_text('#liveScore')
  p.click('[data-tab=pool]');p.click('#swap');assert '6 of 6' in p.inner_text('#why')
  p.click('[data-tab=stock]');assert '4,000,043' in p.inner_text('#walk')
  p.click('[data-tab=monitor]');p.select_option('#res','2');assert 'Start veto · 1' in p.inner_text('#turns')
  p.click('[data-tab=phase]');assert '25/4096' in p.inner_text('#defect')
  assert p.evaluate("""()=>{let {P,put,phase}=checkData;
  for(let s of ['original','four_slide'])for(let r of P.stats[s]){
    put('target',s);put('mod',r.q);phase();
    for(let i of [0,r.q-1]){put('rem',i);phase();if(document.querySelectorAll('#lineset tbody tr').length*r.q!==512)return false}
  }return true}""")
  p.click('[data-tab=cone]');p.click('#mixed');assert p.locator('#rows tbody tr').count()==512
  p.click('#flat');assert p.locator('#rows tbody tr').count()==1
  assert p.evaluate('checkData.csv.length===4383&&checkData.S.deadlocks===8&&checkData.W.rows.length===64')
  assert not errors,errors
  print(width,'nine offline tabs, eight plates, route switch, trap, 36 calls, veto, stationary receipt, 20 sign partitions, raw words and file hashes passed')
 b.close()

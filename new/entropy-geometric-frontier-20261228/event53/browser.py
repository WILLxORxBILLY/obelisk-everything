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
  for name in ['live','twin','stock','words','lags','cone','data']:
   p.click(f'[data-tab={name}]')
   assert p.evaluate('document.documentElement.scrollWidth')==width,name
   assert not p.evaluate("""()=>[...document.querySelectorAll('section:not([hidden]) svg text')].some(t=>{
    let r=t.getBBox(),v=t.ownerSVGElement.viewBox.baseVal.width;return r.x<0||r.y<0||r.x+r.width>v||r.y+r.height>t.ownerSVGElement.viewBox.baseVal.height})"""),name
   if os.getenv('PROOFS'):p.screenshot(path=os.environ['PROOFS']+f'/ui{width}{name}.png',full_page=True)
  p.wait_for_function('Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)&&document.images.length===9')
  # Keep each assertion in both layouts.
  p.click('[data-tab=live]');p.click('[data-job="3"]');assert 'await' in p.inner_text('#decision')
  p.click('[data-job="0"]');p.click('#again');assert 'spent' in p.inner_text('#decision')
  p.click('#preset')
  for name in ['fixed','adaptive']:
   p.select_option('#plan',name)
   assert p.evaluate("""()=>{let {P,D,play,H}=checkData
    return H.every((h,i)=>{let s=0;for(let g of h.order)if(++s===12&&i===0){
     let t=play(D.plans[document.getElementById('plan').value])
     if(String(t.regs)!==String(P.paths[document.getElementById('plan').value][0][12]))return false}return true})}""")
  p.click('[data-tab=twin]');assert 'Wrong grade' in p.inner_text('#tmsg')
  p.click('#b15');assert 'Wrong grade' in p.inner_text('#tmsg')
  p.click('#b36');assert 'agree' in p.inner_text('#tmsg')
  p.click('[data-tab=stock]');assert 'Identical' in p.inner_text('#smsg')
  p.select_option('#sample','4');assert 'differ' in p.inner_text('#smsg')
  p.click('[data-tab=words]');assert p.locator('#testtbl tbody tr').count()==72
  for i,num in enumerate([1,59,132,52,243]):
   p.select_option('#filter',index=i);assert p.locator('#word option').count()==num
  p.click('[data-tab=lags]')
  assert p.evaluate("""()=>{let {csv,P,which}=checkData;return P.lags.every(z=>{
    let a=[0,0,0,0],b=[0,0,0,0]
    for (let r of csv.slice(287,799)){let h=which(+r[5],z.k);a[h]++;b[h]+=+r[6]}
    return String(a)===String(z.n)&&String(b)===String(z.z)})}""")
  for tag,x in [('single','1/256'),('safe','16/21'),('joint','25/4096')]:
   p.click('#'+tag);assert x in p.inner_text('#losses')
  p.locator('[data-order]').first.click();assert p.is_visible('#tmsg')
  p.click('[data-tab=cone]');assert p.locator('#rows tbody tr').count()==512
  p.click('#flat');assert p.locator('#rows tbody tr').count()==1
  assert p.evaluate('checkData.csv.length===4383')
  assert not errors,errors
  print(width,'seven offline views, nine plates, both services, shadow controls, 243 variants, 512 partitions and source hashes passed')
 b.close()

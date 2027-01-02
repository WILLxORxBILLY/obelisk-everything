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
  for name in ['live','motion','writes','pool','lags','cone','data']:
   p.click(f'[data-tab={name}]')
   assert p.evaluate('document.documentElement.scrollWidth')==width,name
   assert not p.evaluate("""()=>[...document.querySelectorAll('section:not([hidden]) svg text')].some(t=>{
    let r=t.getBBox(),v=t.ownerSVGElement.viewBox.baseVal.width;return r.x<0||r.y<0||r.x+r.width>v||r.y+r.height>t.ownerSVGElement.viewBox.baseVal.height})"""),name
   if os.getenv('PROOFS'):p.screenshot(path=os.environ['PROOFS']+f'/ui{width}{name}.png',full_page=True)
  p.wait_for_function('Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)&&document.images.length===9')
  p.click('[data-tab=live]');p.click('#b15');assert '46 or 138' in p.inner_text('#counts')
  p.check('#expose');p.click('[data-path="3"]');assert p.locator('#fullorder code').count()==36
  p.click('#b36');assert '46' in p.inner_text('#counts')
  p.click('[data-tab=motion]')
  for bank in ('full','cheap','mini','soft','strict'):
   p.select_option('#policy',bank)
   assert p.evaluate("""()=>{let {M,put,reset}=checkData;return M.cases.every((c,j)=>{
     put('change',j);reset(); for(let i=0;i<4;i++){let b=document.querySelector('#actors button:enabled');if(!b)break;b.click()}
     return !document.querySelector('#actors button:enabled')&&document.querySelector('#steps code:last-child').innerText==c.y})}""")
  p.select_option('#change','4');p.click('#actors button:enabled');p.click('#stale')
  assert 'undo' in p.inner_text('#staleRead')
  p.click('[data-tab=writes]')
  assert p.evaluate("""()=>{let {S,put,writes}=checkData;return S.paths.every((z,j)=>{
    put('gate',z.gate);put('order',j%6);return z.states.every(([c,q],k)=>{
      put('part',k);writes();let b=document.querySelectorAll('#delta b');return parseInt(b[0].textContent,2)==c&&+b[1].textContent==q&&b[2].textContent==(k===1||k===2?'wait':'clear')
    })})}""")
  p.click('#link');assert p.is_visible('#actors')
  p.click('[data-tab=pool]');p.select_option('#alias','4');assert 'refuse' in p.inner_text('#evidence')
  p.click('[data-tab=lags]')
  assert p.evaluate("""()=>{let {csv,L,which}=checkData;return L.every(z=>{let a=Array(4).fill(0),b=[...a]
    for (let r of csv.slice(287,799)){let h=which(+r[5],z.k);a[h]++;b[h]+=+r[6]}
    return String(a)===String(z.n)&&String(b)===String(z.z)})}""")
  for tag,v in [('loss','2389/3136'),('equal','16/21'),('high','37/1015'),('low','1/16383')]:
   p.click('#'+tag);assert v in p.inner_text('#cost')
  p.click('#openrecord');assert p.is_visible('#history')
  p.click('[data-tab=cone]');assert p.locator('#rows tbody tr').count()==512
  p.click('#flat');assert p.locator('#rows tbody tr').count()==1
  assert p.evaluate('checkData.csv.length===4383')
  assert not errors,errors
  print(width,'seven offline views, nine plates, 80 repairs, stale turn, 864 snapshots, 512 lag partitions and source hashes passed')
 b.close()

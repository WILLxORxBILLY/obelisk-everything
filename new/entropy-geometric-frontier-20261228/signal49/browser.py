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
  for name in ['live','panel','price','laws','cone','data']:
   p.click(f'[data-tab={name}]')
   assert p.evaluate('document.documentElement.scrollWidth')==width,name
   assert not p.evaluate("""()=>[...document.querySelectorAll('section:not([hidden]) svg text')].some(t=>{
    let r=t.getBBox(),v=t.ownerSVGElement.viewBox.baseVal.width;return r.x<0||r.y<0||r.x+r.width>v||r.y+r.height>t.ownerSVGElement.viewBox.baseVal.height})"""),name
   if os.getenv('PROOFS'):p.screenshot(path=os.environ['PROOFS']+f'/ui{width}{name}.png',full_page=True)
  assert p.evaluate("Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)&&document.images.length===8")
  assert not errors,errors
  p.click('[data-tab=live]');p.click('#heavy')
  assert ' = 210.' in p.inner_text('#bill')
  p.click('#last');assert '383' in p.inner_text('#scanN')
  p.click('[data-tab=panel]');p.select_option('#act','2')
  y=p.eval_on_selector('#grade',"e=>checkData.turn(2,+e.value)")
  p.click('#follow');assert p.input_value('#grade')==str(y)
  p.click('[data-tab=price]');p.click('#safe');assert 'no copies' in p.inner_text('#compare')
  p.click('#unsafe');assert '173 copies' in p.inner_text('#compare')
  p.click('#fail');assert 'Fails' in p.inner_text('#test')
  p.click('#pass');assert 'Passes' in p.inner_text('#test')
  p.click('[data-tab=laws]');p.select_option('#law','complete')
  p.click('#worst');assert '120 / 120' in p.inner_text('#detail')
  p.select_option('#law','redraw')
  p.eval_on_selector('#round',"e=>{e.value=11;e.dispatchEvent(new Event('input'))}")
  assert '0.06170' in p.inner_text('#detail')
  p.click('[data-tab=cone]');p.click('#flat');assert p.locator('#rows tbody tr').count()==1
  p.click('#mixed');assert p.locator('#rows tbody tr').count()==512
  assert not errors,errors
  print('Offline Chromium',width,'px. Sources, bounds, interaction tests and 8 plates passed.')
  if width==1280:print(p.evaluate("""()=>{let {D,H,S,E,tag,hit,turn,csv,work}=checkData
   let calls=0;for(let [j,k,p,q,u,v,a,b,w,bill,list]of D.steps){
     if(list.length>400||bill>230||v[0]!=(u[0]+5)%6)throw Error('scan')
     for(let [l,r,i,x,y] of list){
      calls++;if((i===-2)!==((l+6-r)%6!==2))throw Error('direction')
      if(i>=0&&(i!==(l+5)%6||BigInt(x)<=2n**74n||BigInt(y)>2n**80n||BigInt(y)<BigInt(x)))throw Error('cap')
     }}
   if(calls!==60997||work.length!==384||D.lap.length!==120)throw Error('count')
   let count=0;for(let row of S.spread)for(let x of row.slice(1)){
     let bits=0;for(let a=1;a<256;a*=2){let y=turn(a,x);if((tag[y]!==tag[x])!==!!hit(a,x))throw Error('address')
       bits|=hit(a,x)*a;count++}
     let z=0;for(let i=0;i<8;i++)if(bits>>i&1)z^=H.J[i];if(z!==x)throw Error('inverse')
   }
   if(count!==1080||csv.length!==4383||E.means.length!==294)throw Error('dimensions')
   let pairs=Array(256).fill(0)
   for(let x of Object.keys(H.hidden))for(let y of Object.keys(H.hidden)){pairs[x^y]++;if(H.charge[x^y]!==hit(x,y))throw Error('q')}
   if(String(pairs)!==String(H.mult))throw Error('multiplicity')
   for(let rows of [E.redraw,E.complete])for(let [N,p,s] of rows){
     if(s.length!==255||p.length!==120||p.reduce((a,b)=>a+BigInt(b),0n)!==BigInt(N))throw Error('round')
     if(s.some(z=>BigInt(z)>BigInt(N)||BigInt(z)< -BigInt(N)))throw Error('range')}
   return '60997 attempts, 1080 label transitions, 10000 pairs, 4382 rows, 22 populations passed.'
  }"""))
  p.close()
 b.close()

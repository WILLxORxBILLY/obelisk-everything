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
  for name in ['orbit','detector','phase','height','noise','lens','data']:
   p.click(f'[data-tab={name}]')
   assert p.evaluate('document.documentElement.scrollWidth')==width,name
   assert not p.evaluate("""()=>[...document.querySelectorAll('section:not([hidden]) svg text')].some(t=>{
    let r=t.getBBox(),v=t.ownerSVGElement.viewBox.baseVal.width;return r.x<0||r.y<0||r.x+r.width>v||r.y+r.height>t.ownerSVGElement.viewBox.baseVal.height})"""),name
   if os.getenv('PROOFS'):p.screenshot(path=os.environ['PROOFS']+f'/ui{width}{name}.png',full_page=True)
  assert p.evaluate("Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)&&document.images.length===8")
  assert not errors,errors
  p.click('[data-tab=orbit]');p.click('#repair')
  assert '8 / 120' in p.inner_text('#totals')
  p.click('#inspect');assert 'Receiver radius' in p.inner_text('#sensor')
  p.click("[data-tab=noise]");p.click("#evict");assert "No match" in p.inner_text("#decision");p.click("#back");assert "still contains" in p.inner_text("#decision")
  p.click('[data-tab=phase]');p.click('#bad');assert 'refused' in p.inner_text('#reason')
  p.click('#allowed');assert 'retained sums' in p.inner_text('#reason')
  p.click('[data-tab=lens]');p.select_option('#gain','0');assert 'no inverse' in p.inner_text('#bars')
  if width==1280:print(p.evaluate("""()=>{let {D,H,S,C,hit}=checkData;let m=0
   for(let [i,v] of H.signals.entries())for(let [j,x] of D.short.entries()){if(v[j]!== (hit(x,i+1)?'-':'+'))throw Error('sign');m++}
   for(let [i,path] of [D.pure,D.short,D.succ].entries())for(let k=1;k<256;k++){
    let score=path.reduce((s,x)=>s+1-2*hit(x,k),0)*(D.M.includes(k)?1:-1)
    if(score/path.length<-.06||score/path.length>.15||score!==D.scores[i][k-1])throw Error('panel')}
   for(let s of S.stages)for(let [i,j,p,k,rows]of s.trials){
    if(((i-j+6)%6===2)!==(p>=0)||rows.filter(x=>x[5]).length!==(p>=0?3:0))throw Error('trials')}
   return [m,'readings',765,'scores',216,'product trials',C.inv.length,'inverse rows']
  }"""))
  assert not errors,errors
  print(width,'seven views, eight plates, local source hashes, actor and inverse controls passed')
  p.close()
 b.close()

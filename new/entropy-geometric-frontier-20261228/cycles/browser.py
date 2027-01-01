"""Audit the actual single-file build without network access."""
import os,hashlib
from pathlib import Path
from playwright.sync_api import sync_playwright
assert __debug__
checks=r"""()=>{
 function test(b,k){if(!b)throw Error(k)}
 const close=(u,w)=>Math.abs(u-w)<1e-10;
 test(rows.length===4383&&new Set(rows.slice(1).map(r=>r[0])).size===294,'source');
 for(let j=287;j<4383;j++){
   let p=(j-287)%512,r=rows[j];test(+r[5]===p&&D.X[p]===+r[7]&&D.S[p]===+r[6]&&+r[0]===286+Math.floor((j-287)/512),'taps')
 }
 let total=0,edges=0,contracts=0;
 for(let [k,z] of Object.entries(FL.cases)){
  put('mode',k);init();
  test(z.freedom===512-new Set(A[k].H.map(String)).size,'dimension');
  for(let [t,[r,w]]of Object.entries(z.views)){
   put('published',t);flowbox();contracts++;
   test($('basis').querySelectorAll('button').length===z.freedom,'basis');
   if(w){
    $('loadedge').click();test($('edge').querySelector('.good')&&$('tour').children.length===w[1],'legal return');
    let net=0,l=t==='boundary'?FL.boundary:A[t].F;
    for(let a=0;a<w[1];a++){let j=(w[0]+a)%512;if(l[j]===w[2])net+=D.S[j]}
    test(net===w[3]&&net!==0,'public failure')
   }else test($('loadedge').hidden&&r[1]===0,'forced')
  }
 }
 for(let [key,a] of Object.entries(A)){
  put('mode',key);init();
  let h=a.end.map(()=>0),hist=[h];for(let j of I){
   test(eq(h,a.H[j]),'height');h=h.map((x,i)=>x+a.delta[j][i]);hist.push(h)
  }
  test(eq(h,a.end)&&!!a.legal===h.every(x=>!x),'end');
  if(a.legal){
   let count=0;
   for(let i of I)for(let j of I){
    let ok=hist[i+1].every((x,k)=>x===hist[j][k]);
    count+=ok;edges++;
   }
   test(count===a.legal,'arcs');
   for(let j of [0,101,511]){
    pick(j);test($('edge').querySelector('.good'),'success');
    $('fail').click();test($('edge').querySelector('.bad'),'failure');
    let t=[...$('tour').children].map(b=>+b.textContent);
    let net=a.end.map((_,k)=>sum(t.map(i=>a.delta[i][k])));
    test(net.some(Boolean)&&$('edge').textContent.includes('['+net+']'),'cycle charge')
   }
  }else test($('to').disabled,'failing panel');
  for(let [k,z]of Object.entries(a.stats)){
   put('see',k);draw();total++;
   let c=new Map();labels(a,k).forEach((x,j)=>{if(!c.has(x))c.set(x,[0,0]);c.get(x)[D.S[j]<0?0:1]++});
   let u=0,b=0,m=0;
   for(let [p,q] of c.values()){
    u+=4*p*q/(p+q)/512;if(p*q)m++;
    if(p*q)b-=(p*Math.log2(p/(p+q))+q*Math.log2(q/(p+q)))/512
   }
   test(c.size===z.n&&m===z.mixed&&close(u,rat(z.U))&&close(36/49+4*u/147,rat(z.r2)),'cell');
   test(b>=rat(z.interval[0])-1e-12&&b<=rat(z.interval[1])+1e-12,'bits');
   for(let named of [0,1]){
    put('cal',named);geometry();
    let dot=$('cone').querySelector('circle:last-of-type');
    test(close(+dot.getAttribute('cx'),55+360*Math.sqrt(named?rat(z.r2):u))&&close(+dot.getAttribute('cy'),26+360*(named?6/7:0)),'plot mark')
   }
  }
 }
 for(let [z,L] of G.bad.entries()){
  let bad=[];
  G.edges.forEach(([i,j,a,b],k)=>{
   let t=walk(2*i,a+a);test(t[1]===2*j+b&&t[2]===2*i,'return');
   if(((z>>i^z>>j^b)&1)===0)bad.push(k)
  });test(eq(bad,L),'convention')
 }
 let best=[0,0];
 for(let w of T.words)for(let t of T.words){
  let a=walk(2,w+t);test(a[12]===3&&a[24]===2,'lap');
  let x=a.slice(0,24),y=x.filter((s,i)=>s!==a[i+1]);
  best[0]=Math.max(best[0],Math.abs(sum(x.map(sign)))/24);
  best[1]=Math.max(best[1],Math.abs(sum(y.map(sign)))/y.length)
 }
 test(eq(best,[.75,.625]),'extrema');
 function grade(c){
  if(!c[0].length)return null;
  if(c.some(t=>sum(t.map(sign))))return 0;
  return c.some(t=>range(10).some(i=>sum(t.filter(s=>(s>>1)===i).map(sign))))?1:2
 }
 for(let [i,q]of M.rows.entries()){
  test(eq(q.cycles.flat().sort((a,b)=>a-b),range(20)),'partition');
  let inside=q.cycles.map(t=>t.flatMap((x,j)=>{
   let z=walk(x,q.w);test(z.at(-1)===t[(j+1)%t.length]&&z.at(-1)===q.perm[x],'orbit');return z.slice(0,-1)
  }));
  test(grade(q.cycles)===q.end&&grade(inside)===q.issue,'classification')
 }
 for(let r of M.frontier){
  let a=menus.valid.filter(x=>x.length===r.width);
  test(a.length===r.count&&Math.min(...a.map(x=>Math.max(...x.map(i=>M.rows[i].w.length))))===r.cap,'menu')
 }
 for(let q of M.precision){
  let h={},w=q.word.repeat(2);
  q.states.forEach((x,j)=>{
   let k=x+w[j];h[k]=(h[k]||0)+1;
   test(walk(x,w[j])[1]===q.states[(j+1)%w.length],'contact')
  });
  test(Object.keys(h).length===2*q.E&&close(sum(Object.values(h).map(z=>Math.abs(z/w.length-.5/q.E)))/2,rat(q.tv)),'discrepancy')
 }
 for(let [i,L]of HZ.entries())for(let [j,[r,x,y,u,t]]of L.entries()){
    test(r===Math.min(i,j+1)&&r+x+y===j+1&&x-y>=0&&x-y<=1,'prefix');
    test(close(rat(u),(x*y?4*x*y/(x+y):0)/(j+1))&&close(Math.log2(rat(t)),(x+y)*Math.log2(x+y||1)-x*Math.log2(x||1)-y*Math.log2(y||1)),'attainment')
 }
 for(let a of B){
  let y=Math.log2(2*Math.cos(Math.PI/(a.K+1)))*1e9;
  test(y>=a.C[0]-.00001&&y<=a.C[1]+.00001&&a.flow.every(Number.isSafeInteger)&&a.v.every(Number.isSafeInteger),'certificate')
 }
 return [rows.length-1,total,edges,G.bad.length,T.words.length**2,M.rows.length,menus.valid.length,M.precision.length,B.length,HZ.flat().length,contracts]
}"""
with sync_playwright()as w:
    b=w.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),headless=True,args=['--no-sandbox'])
    for width in (1280,375):
        p=b.new_page(viewport={'width':width,'height':920},offline=True);err=[]
        p.on('pageerror',lambda e:err.append(str(e)))
        p.set_content(Path('atlas/Atlas.html').read_text())
        for name in ['lap','geometry','gauge','switch','menu','limits','evidence']:
            p.click(f'[data-tab={name}]')
            if os.getenv('PROOFS'):p.screenshot(path=os.environ['PROOFS']+f'/ui{width}{name}.png',full_page=True)
            assert p.evaluate('document.documentElement.scrollWidth')==width
            assert not p.evaluate("""()=>[...document.querySelectorAll('section:not([hidden]) svg text')].some(t=>{
              let r=t.getBBox(),v=t.ownerSVGElement.viewBox.baseVal;return r.x<0||r.y<0||r.x+r.width>v.width||r.y+r.height>v.height})"""),name
        assert p.evaluate("Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)&&document.images.length===11")
        for k,s in p.evaluate("Object.entries(source).map(([p,a])=>[p,a[0]])"):
            assert hashlib.sha256(Path(k).read_bytes()).hexdigest()==s
        p.fill('#rid','4382');p.click('#inspect')
        assert p.evaluate("n('ph')===511&&n('name')===293&&$('phaseRaw').textContent.includes('4382')")
        p.click('[data-tab=gauge]');p.click('#best')
        assert p.evaluate("n('mask')===30&&$('tests').querySelectorAll('strong').length===2")
        p.click('#flips button');assert p.evaluate("n('mask')===31")
        p.click('[data-tab=switch]');p.click('#max');assert '−18/24' in p.inner_text('#st').replace('-','−')
        p.select_option('#credit','hit');assert '-10/16' in p.inner_text('#st')
        p.select_option('#credit','end');assert '0/2' in p.inner_text('#st')
        p.click('[data-tab=menu]');p.click('#fam button')
        assert p.evaluate("n('program')===M.frontier[11].ids[0]")
        p.click('[data-tab=limits]');p.select_option('#E','40')
        assert p.evaluate("$('contacts').querySelectorAll('tbody tr').length===40")
        print('Viewport',width,'seven views, eleven plates, source hashes and interactions checked')
        if width==1280:
            print('Rows, record panels, arcs, calibrations, word pairs, actions, menus, tours, budgets, prefix optima, public tests',p.evaluate(checks))
        assert not err,err
        p.close()
    b.close()

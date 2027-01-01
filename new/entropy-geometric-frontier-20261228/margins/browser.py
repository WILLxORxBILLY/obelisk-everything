"""Test the rendered offline atlas and recompute every family in the page."""
import os,hashlib
from pathlib import Path
from playwright.sync_api import sync_playwright
assert __debug__
checks=r"""()=>{
 const check=(p,k)=>{if(!p)throw Error(k)}
 check(rows.length===4383&&new Set(rows.slice(1).map(r=>r[0])).size===294,'packet');
 for(let i=287;i<=4382;i++){
  let r=rows[i],q=+r[1],p=+r[5],e=D.archive.history[p];
  check(idRow(q,+r[0])===i&&+r[6]===decode(e).S&&+r[7]===sum([0,2,1,4,3,5].map((t,j)=>(e>>t&1)<<j)),'phase')
 }
 for(let [k,t]of Object.entries(D)){
  put('model',k);
  check(eq(I.map(i=>tap(t.bits,i)),t.history),'taps');
  for(let key of ['Q','R','joint']){
   put('rec',key);lap();let r=t[key],a=r.stock.map(()=>[0,0]);
   for(let e of t.history){let d=decode(e);a[d[key]][+(d.S<0)]++}
   check(eq(r.stock,a.map(x=>sum(x)))&&eq(r.net,a.map(x=>x[0]-x[1])),'counts');
   let u=0,c=0;
   for(let [p,m]of a){
    u+=4*p*m/(p+m)/512;for(let b of [p,m])if(b)c-=b*Math.log2(b/(p+m))/512
   }
   check(Math.abs(u-rat(r.U))<1e-11&&c>=rat(r.C[0])-1e-12&&c<=rat(r.C[1])+1e-12,'bounds');
   check(Math.abs(rat(r.r2)-rat(r.depth)**2-4*u/147)<1e-10,'radius');
   check($('hist').querySelectorAll('rect').length===2*a.length&&Math.max(...a.flat())<=160,'bars');
  }
 }
 for(let x=0;x<1024;x++){
  let t=traverse(x,i=>A.nxt[i]),g=A.groups[A.roots[x]];
  check(t.length===A.distance[x]+g.nodes.length&&A.nxt[x]===(x>>1)+512*A.g[x%512]&&g.nodes.includes(t.at(-1)),'cycle');
 }
 for(let k of ['census','stocks']){
  put('population',k);
  O[k].forEach(([t,c,n,h],i)=>{
   let w=realize(h);orders(i);
   check(w.length===512&&profile(w).at(-1)===t,'switch');
   if(k==='stocks')for(let j of 'QR')check(eq(cover(w,j)[0],D.archive[j].stock),'stocks');
  })
 }
 for(let L of Object.values(F))for(let x of L){
  let p=x.phase,d=decode(D.archive.history[p]);
  check(+rows[287+p][7]===x.x&&x.Q===d.Q&&x.R===d.R&&x.S===d.S&&x.g[4]===x.g[5]&&x.z[4]===x.z[5]&&x.word[4]==='E','route')
 }
 for(let g of [...V.samples,{rule:V.sharp,S:4,Q:-4,R:-4},{S:0,Q:0,R:0}]){
  let w=g.rule?via(g.rule):V.eleven;
  check(w.length===(g.rule?1024:2048),'length');
  for(let k of 'QR'){
    let [l,u]=cover(w,k);check(u.every(x=>x*4===g.S)&&l[0]+l[3]-l[1]-l[2]===g[k],'span')
  }
 }
 for(let [i,m]of M.menus.entries()){
  put('choice',i);menu();check(m.E.length===$('edges').querySelectorAll('tbody tr').length,'edges')
 }
 for(let [i,j] of tr.pairs)check(tr.state[i]===tr.state[j]&&eq(height[i],height[j]),'ident');
 return [rows.length-1,Object.keys(D).length,A.nxt.length,O.census.length+O.stocks.length,V.samples.length,M.menus.length]
}"""

with sync_playwright()as w:
    b=w.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),headless=True,args=['--no-sandbox'])
    for width in (1280,375):
        p=b.new_page(viewport={'width':width,'height':920},offline=True);err=[]
        p.on('pageerror',lambda e:err.append(str(e)))
        p.set_content(Path('atlas/Atlas.html').read_text())
        for name in ['lap','orbit','orders','gates','size','menu','evidence']:
            p.click(f'[data-tab={name}]')
            if os.getenv('PROOFS'):p.screenshot(path=os.environ['PROOFS']+f'/ui{width}{name}.png',full_page=True)
            assert p.evaluate('document.documentElement.scrollWidth')==width
            assert not p.evaluate("""()=>[...document.querySelectorAll('section:not([hidden]) svg text')].some(t=>{
              let r=t.getBBox(),v=t.ownerSVGElement.viewBox.baseVal;return r.x<0||r.y<0||r.x+r.width>v.width||r.y+r.height>v.height})"""),name
        assert p.evaluate("Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)&&document.images.length===7")
        for k,s in p.evaluate("Object.entries(source).map(([p,a])=>[p,a[0]])"):
            assert hashlib.sha256(Path(k).read_bytes()).hexdigest()==s
        p.fill('#raw','4382');p.click('#sourceRow button')
        assert p.evaluate("n('phase')===511&&n('name')===293")
        p.click('#endpt');assert '32/39' in p.inner_text('#reading')
        p.click('#cells button');p.click('#locate');p.click('#except')
        assert 'period 8' in p.inner_text('#orbitdetail')
        p.click('#long');assert 'period 512' in p.inner_text('#orbitdetail')
        p.click('[data-tab=size]');p.select_option('#width','11')
        assert '2048' in p.inner_text('#sz')
        p.click('[data-tab=menu]');p.click('#opt2')
        assert '30 contexts' in p.inner_text('#menuInfo')
        print('Viewport',width,'seven views, seven plates, source hashes and interactions checked')
        if width==1280:print('Rows, histories, starts, witness orders, ten-bit totals, menus',p.evaluate(checks))
        assert not err,err
        p.close()
    b.close()

"""Test the rendered offline atlas and recompute every family in the page."""
import os,hashlib
from pathlib import Path
from playwright.sync_api import sync_playwright
assert __debug__
checks=r"""()=>{

 const check=(p,k)=>{if(!p)throw Error(k)}
 check(rows.length===4383&&new Set(rows.slice(1).map(r=>r[0])).size===294,'packet');
 for(let i=287;i<=4382;i++){
   let r=rows[i],q=+r[1],p=+r[5];
   check(rowID(q,+r[0])===i&&+r[6]===decode(D.archive.history[p]).S,'row');
 }
 for(let [k,m]of Object.entries(T.models)){
   check(new Set(m.phase).size===512,'phase');
   for(let q of I)check((par(q&261)^m.J10[q])===m.g[q]&&(m.phase[q]-T.models.archive.phase[q])%16===0,'delayed');
   put('model',k);
   for(let r of ['Q','R','joint']){
    put('rec',r);packet();let f=D[k][r],a=f.stock.map(()=>[0,0]);
    for(let e of D[k].history){let d=decode(e);a[d[r]][+(d.S<0)]++}
    check(eq(f.stock,a.map(x=>sum(x)))&&eq(f.net,a.map(x=>x[0]-x[1])),'charges');
    let u=0,c=0;
    for(let [p,m] of a){
     u+=4*p*m/(p+m)/512;for(let b of [p,m])if(b)c-=b*Math.log2(b/(p+m))/512
    }
    check(Math.abs(u-rat(f.U))<1e-11&&c>=rat(f.C[0])-1e-12&&c<=rat(f.C[1])+1e-12,'bounds');
    check(Math.abs(rat(f.r2)-rat(f.depth)**2-4*u/147)<1e-10,'radius');
    check($('bars').querySelectorAll('rect').length===2*a.length&&Math.max(...a.flat())<=128,'bars');
   }
 }
 let total=0;
 for(let [key,k] of [['counted',4/Math.sqrt(3)],['raw',4]]){
  let g=G[key];
  for(let j=0;j<=32;j++)for(let i=1;i<=64;i++){
   let r=i/64,t=j/32,w=Math.sqrt(1-t*t),c=2*t/(1+Math.sqrt(1+8*t*t)),
   u=1/(2*k**3*Math.sqrt(1-c*c)*(1+t*c)),yes=r+1e-13>=u,
   a=t?Math.min(1,Math.max(-c,(1+t*t-1/(k*r)**2)/(2*t))):0,
   leaf=(t>0||k*r<=1)&&2*k**3*r*Math.sqrt(1-a*a)*(1-t*a)>=1-1e-13,
   E=r*t,b=t?2*t/(E+Math.sqrt(E*E+8*t*t)):0,z=Math.min(E>=w?1:w*E+t*Math.sqrt(1-E*E),Math.sqrt(1-b*b)),
   h=2*k**3*r*z*(E+t*Math.sqrt(1-z*z))>1+1e-13;
   check(eq(g.samples[j][i-1],[2-yes-leaf,+h])&&Math.abs(mid(g.threshold[j])-u)<3e-8,'sample '+[key,i,j]);
   total++
  }
  check(eq(A[key].X.r2,A[key].return.r2)&&A[key].illegalBC.r2[0]>2**24,'shortcut');
 }
 let edges=0;
 for(let [key,b]of Object.entries(B)){
  let p=b.points.map(a=>a.map(frac));
  for(let [i,j,l,h,d,x,z,r]of b.edges){
   let [u,v]=p[i],[U,V]=p[j];
   check(Math.abs(4*(v*U-u*V)-frac(d))<1e-12&&frac(r)<=1&&h===+(frac(d)<=.5)&&l===+b.orders.some(a=>a[i]===j),'edge');
   edges++
  }
 }
 check(eq(T.changes,I.filter(i=>T.models.archive.g[i]!==T.models.fourSteps.g[i])),'changes');
 for(let m of [104,208]){let u=m===104?J.short:J,seq=m===104?u.rows:u.runs[2].rows;
   for(let h of range(52)){let avg=sum(seq.map(([i,a,b])=>frac(J.gains[(i+h)%52][2*(a-1)+b-1])))/m;
    check(Math.abs(avg-frac(u.means[h]))<1e-12,"mean")}}
 return [rows.length-1,total,edges,T.changes.length,M.listener.subspaces.length];
}"""

with sync_playwright()as w:
    b=w.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),headless=True,args=['--no-sandbox'])
    for width in (1280,375):
        p=b.new_page(viewport={'width':width,'height':920},offline=True);err=[]
        p.on('pageerror',lambda e:err.append(str(e)))
        p.set_content(Path('atlas/Atlas.html').read_text())
        for name in ["region","walks","terms","support","packet","listener","evidence"]:
            p.click(f'[data-tab={name}]')
            if os.getenv('PROOFS'):p.screenshot(path=os.environ['PROOFS']+f'/ui{width}{name}.png',full_page=True)
            assert p.evaluate('document.documentElement.scrollWidth')==width
            assert not p.evaluate("""()=>[...document.querySelectorAll('section:not([hidden]) svg text')].some(t=>{
              let r=t.getBBox(),v=t.ownerSVGElement.viewBox.baseVal;return r.x<0||r.y<0||r.x+r.width>v.width||r.y+r.height>v.height})"""),name
        assert p.evaluate("Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)&&document.images.length===10")
        for k,s in p.evaluate("Object.entries(source).map(([p,a])=>[p,a[0]])"):
            assert hashlib.sha256(Path(k).read_bytes()).hexdigest()==s
        assert not err,err
        p.click('[data-tab=region]');p.click('#disk')
        assert 'extension' in p.inner_text('#budget')
        p.click("[data-tab=walks]");p.click("#move")
        assert "Offset 13 · Lower" in p.inner_text("#step")
        p.select_option("#dur","208");p.click("#viewEdge")
        assert p.is_visible("#contact")
        p.click('[data-tab=terms]');p.select_option('#term','illegalBC')
        assert 'Rejected' in p.inner_text('#recipe')
        p.click('[data-tab=support]');p.select_option('#bank','50')
        p.select_option('#edge','1')
        assert 'cannot serve' in p.inner_text('#contact')
        p.click('[data-tab=packet]');p.select_option('#rec','joint')
        p.select_option('#addr','293');p.click('#ranks button')
        assert p.is_visible('#call')
        p.fill('#raw','4382');p.click('#original button')
        assert p.evaluate("n('rank')===329&&n('addr')===293")
        assert 'differs' in p.inner_text('#call')
        p.select_option('#probe','base')
        assert p.locator('#spans tbody tr').count()==5
        if width==1280:print('Rows, samples, contacts, differences, spans',p.evaluate(checks))
        assert not err,err
        print('Viewport',width,'seven views, ten plates, source hashes and interactions checked')
        p.close()
    b.close()

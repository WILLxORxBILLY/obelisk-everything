"""Test the rendered offline atlas and recompute every family in the page."""
import os,hashlib
from pathlib import Path
from playwright.sync_api import sync_playwright
assert __debug__
checks=r"""()=>{

 const check=(p,t)=>{if(!p)throw Error(t)}
 check(R.length===1536&&A.length===96&&rows.length===10&&M.rows.length===144,'length');
 check(read('../marked/packet.csv').trim().split('\n').length===4383,'raw');
 let m=0;
 for(let [i,r] of R.entries()){
   let [x,y,g,h,t]=D.path[i],j=i%3;
   check(w*b**j<r&&r<b**j&&x-4*y+j===Math.floor(i/3),'bands')
   let legal=rows.filter(a=>mid(a)*scale(D.path[i])<=1&&r*rat(a[8])<=1);
   check(legal.length>0&&Math.max(...legal.map(a=>rat(a[8])))===rat(ga[g]),'last');
   m+=Math.log2(legal.filter(a=>a[8]===ga[g]).length)
   check(m===t&&Math.abs(r*rat(ga[g])-(R[i+1]??r*rat(ga[g])))<1e-11,'next')
 }
 check(m===1767,'receipts');
 check(D.gaps.every(([p,q,r,s],i)=>q*r-p*s===1&&q+s>i+1&&q<=i+1&&s<=i+1&&p/q<theta&&theta<r/s),'fraction');
 check(sample.length===160&&sample.every(([x,y])=>x>0&&Math.hypot(x,y)<=1),'tangent');
 for(let [x,k,v,e]of V.targets){
   let j=cart(x.slice(0,3).map(i=>i/x[3])),t=coordinates(v),d=Math.hypot(...j.map((z,i)=>z-t[i]));
   check(d<.01&&Math.abs(d*d-num(e))<1e-12,'target')
 }
 check(H.pairs.length===36&&H.pairs.every(([i,j,d,r,k])=>((i-j+6)%6===2)===(k>=0))&&hb.length===513&&Math.max(...hb.map(v=>Math.log10(v)))<64,"hex");
 return [R.length,M.rows.length,m,sample.length,V.targets.length,D.gaps.length]
}"""
with sync_playwright()as w:
    b=w.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),headless=True,args=['--no-sandbox'])
    for width in (1280,375):
        p=b.new_page(viewport={'width':width,'height':920},offline=True);err=[]
        p.on('pageerror',lambda e:err.append(str(e)))
        p.set_content(Path('atlas/Atlas.html').read_text())
        for name in ["orbit","process","density","display","loss","six","evidence"]:
            p.click(f'[data-tab={name}]')
            if os.getenv('PROOFS'):p.screenshot(path=os.environ['PROOFS']+f'/ui{width}{name}.png',full_page=True)
            assert p.evaluate('document.documentElement.scrollWidth')==width
            assert not p.evaluate("""()=>[...document.querySelectorAll('section:not([hidden]) svg text')].some(t=>{
              let r=t.getBBox(),v=t.ownerSVGElement.viewBox.baseVal;return r.x<0||r.y<0||r.x+r.width>v.width||r.y+r.height>v.height})"""),name
        assert p.evaluate("Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)&&document.images.length===9")
        for k,s in p.evaluate("Object.entries(source).map(([p,a])=>[p,a[0]])"):
            assert hashlib.sha256(Path(k).read_bytes()).hexdigest()==s
        assert not err,err
        p.click('[data-tab=orbit]');p.click('#inspect')
        assert p.is_visible('#tree')
        p.click('#start');p.click('#safe')
        assert 'Input lost' in p.inner_text('#tree')
        p.click('#long');assert 'gain 8' in p.inner_text('#tree')
        p.click('#short');assert 'Intermediate lost' in p.inner_text('#tree')
        p.click('#scripts button');assert '8/21' in p.inner_text('#script')
        p.click('[data-tab=density]');p.select_option('#mode','join')
        assert 'Distance' in p.inner_text('#word')
        p.click('[data-tab=display]');assert '623' in p.inner_text('#price')
        p.click('[data-tab=six]');p.fill('#hx','512');p.select_option('#hy','2')
        assert 'accepted' in p.inner_text('#hxgate') and '73122330' in p.inner_text('#hxexact')
        p.click('[data-tab=loss]');p.click('#opt')
        assert p.evaluate('Math.abs(d*d+4*eta*n("p")*(1-n("p"))-star)<1e-8')
        if width==1280:print('Returns, scripts, bits, tangent samples, joins, horizons',p.evaluate(checks))
        print('Viewport',width,'seven views, nine plates, source hashes and interactions checked')
        assert not err,err
        p.close()
    b.close()

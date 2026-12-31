"""Render and exercise the offline experiment at desktop and phone widths."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil
with sync_playwright() as s:
    b=s.chromium.launch(executable_path=shutil.which('chromium'),headless=True,args=['--no-sandbox'])
    p=b.new_page(viewport={'width':1280,'height':1120},device_scale_factor=1.5)
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.on('request',lambda r:errors.append(r.url) if not r.url.startswith(('blob:','file:')) else None)
    p.set_content(Path('index.html').read_text())
    assert not errors,errors
    def snap(j,name):p.locator('#'+name).screenshot(path=f'figures/{j:02}-{name}.png')
    for j,k in enumerate('pilot borrow price leak modes'.split(),1):snap(j,k)
    snap(9,'roots')
    p.select_option('#arm','1')
    p.select_option('#rank','6')
    p.select_option('#route','copy')
    snap(6,'pilot')
    p.select_option('#fork','1');snap(7,'borrow')
    p.locator('#jump').click();snap(8,'price')
    assert p.evaluate("""()=>{
      for(let i=0;i<2;i++)for(let j=0;j<2;j++){
        $('rn').value=i;$('rf').value=j;
        if(!rootreset(1)||!rootreset(2)||!rootreset(0))return false;
        for(let s=0;s<data.adaptive[i].n;s++)for(let t=0;t<data.adaptive[i].n;t++)if(!flip(s,t)||!flip(s,t))return false;
      }
      for(let a of data.echo)for(let row of a.details){
       $('rank').value=a.n;$('arm').value=row.arm
       for(let [i,r] of ['ok','swap','blank','copy'].entries()){
        $('route').value=r
        for(let j=0;j<a.n;j++){
         $('direction').value=j;let [v,d]=pilot()
         if((d===0)!==(i===0||i===3)||((i===0||i===3)&&v!==row.arm))return false
        }
       }
      }
      for(let i=0;i<4;i++)for(let k=0;k<3;k++){$('name').value=i;$('input').value=k;if(mode()>1e-10)return false}
      for(let i=0;i<2;i++)for(let j=1;j<=4;j++){$('depth').value=j;$('fork').value=i;fork()}
      for(let m=1;m<=8;m++)for(let b=1;b<=24;b++){
        let T=table(m,b);
        for(let j=0;j<T.length;j++){
           let [c,d,z]=charge(m,b,T,T[j]);
           if(d>2*m*b-j-1||c<d||z!==null&&z<d)return false;
        }
        $('m').value=m;$('b').value=b;seterr(T[0])
      }
      for(let j=1;j<=12;j++)for(let k=1;k<=12;k++){
          $('chain').value=j;$('lim').value=k;$('noise').value=j*k%301;reference()
      }
      $('base').click()
      return price().join()==='12,8,9'&&!/NaN|undefined|Infinity/.test(document.body.innerText)
    }""")
    for w in [1280,900,831,760,412,360,320]:
        p.set_viewport_size({'width':w,'height':1140})
        assert p.evaluate("document.documentElement.scrollWidth<=innerWidth"),w
        assert p.evaluate("[...document.querySelectorAll('.card')].every(a=>a.scrollWidth<=a.clientWidth+1)"),w
        assert p.evaluate("""()=>[...document.querySelectorAll('svg text')].every(t=>{
          let b=t.getBBox();return b.x>=-1&&b.x+b.width<=501&&b.y>=-1&&b.y+b.height<t.ownerSVGElement.viewBox.baseVal.height+1
        })"""),w
    assert not errors,errors
    b.close()
print('Offline render · nine plates, seven viewport widths and SVG bounds')
print('112 pilot settings, eight propagation steps, 10800 price thresholds, 144 chains, 12 mode vectors, 412 root settings')

from pathlib import Path
from html import escape
from playwright.sync_api import sync_playwright
import shutil,math,xml.etree.ElementTree as ET
assert __debug__
parts=''
for k,name in [('quantum/spin','chirality'),('sensors/access','loop')]:
    doc=Path(k+'.html').read_text()
    parts+=f'<iframe id="{name}" title="{name}" srcdoc="{escape(doc)}" style="height:980px"></iframe>'
parts+='''<script>
for(let e of document.querySelectorAll("iframe")){
 document.querySelector("nav").insertAdjacentHTML("beforeend",'<a href="#'+e.id+'">'+e.id+'</a>')
 function size(){e.style.height=(e.contentDocument.body.offsetHeight+125)+'px'}
 e.addEventListener('load',()=>{size();new ResizeObserver(size).observe(e.contentDocument.body)})
}
</script>'''
doc=Path('template.html').read_text().replace('<!--EXTRAS-->',parts)
Path('atlas.html').write_text(doc)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    pg=b.new_page(viewport={'width':1100,'height':940})
    errors=[]
    pg.on('pageerror',lambda e:errors.append(str(e)))
    pg.set_content(doc)
    assert not errors,errors
    assert len(pg.frames)==3
    for frame in pg.frames[1:]:assert frame.locator('svg').count()==1
    for name in ['triple','stability','area','channel']:
        svg=pg.locator('#'+name).inner_html()
        ET.fromstring(svg)
        with pg.expect_download() as dl:pg.locator('#'+name+'save').click()
        assert dl.value.path().read_text()==svg
        Path(name+'.svg').write_text(svg+'\n')
    pg.set_viewport_size({'width':360,'height':730})
    assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
    print(pg.evaluate('''()=>{
    let counts=[0,0,0,0]
    function chk(ok){if(!ok)throw Error("check failed "+counts)}
    function fit(){chk([...document.querySelectorAll('svg text')].every(t=>{let q=t.getBBox();return q.x>=0&&q.y>=0&&q.x+q.width<=960&&q.y+q.height<=446}))}
    fit()
    for(let a=1;a<=15;a++)for(let b=0;b<=a;b++)for(let c=0;c<=b;c++){
        $('a').value=a;$('b').value=b;$('c').value=c;let [i,v]=draw.triple()
        chk(v===Math.max((a*a+b*b+c*c)**3,(a**3+b**3+c**3+3*a*b*c)**2,(a**3+a*b*b+a*b*c+a*c*c+b*b*c+b*c*c)**2));counts[0]++
    }
    for(let u=1;u<=65;u++){
        $('u').value=u;let [m,g,c]=draw.stability()
        chk(m>0&&m<u/100&&g>0&&g<=c&&Math.abs(Math.atanh(m)-u/(100+u*m))<1e-14);counts[1]++
    }
    for(let r=0;r<=100;r+=5)for(let j=0;j<=100;j+=5){
        $('bias').value=r;$('fill').value=j
        let [C,v,F,t]=draw.area();chk(C>=F-1e-12&&Math.abs(t-v)<1e-10);counts[2]++
        $('lam').value=r;$('gain').value=j
        let [x,y,m,l]=draw.channel();chk(1-3*x+2*y>=-1e-13&&l>=m-1e-13);counts[3]++
    }
    fit();return counts}'''))
    assert not errors,errors
    b.close()

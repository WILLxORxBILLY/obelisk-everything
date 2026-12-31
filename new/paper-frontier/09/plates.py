from pathlib import Path
import contextlib,io,json,shutil,sys,xml.etree.ElementTree as ET
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path.cwd()))
import certify
with contextlib.redirect_stdout(io.StringIO()):
    U,M=certify.checks()
data=[[t/certify.Q for t in (*v,*h)] for v,h in U+M]
doc=Path('template.html').read_text().replace('__DATA__',json.dumps(data))
Path('atlas.html').write_text(doc)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    pg=b.new_page(viewport={'width':1100,'height':940})
    errors=[]
    pg.on('pageerror',lambda e:errors.append(str(e)))
    pg.set_content(doc)
    assert not errors,errors
    for name in ['price','graph','table','outside','gap','repair']:
        svg=pg.locator('#'+name).inner_html()
        ET.fromstring(svg)
        with pg.expect_download() as dl:pg.evaluate('save("'+name+'")')
        assert dl.value.path().read_text()==svg
        Path(name+'.svg').write_text(svg+'\n')
    pg.set_viewport_size({'width':360,'height':730})
    assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
    print(pg.evaluate("""()=>{
      let counts=[0,0,0,0,0,0]
      function ck(v){if(!v)throw Error('failed '+counts)}
      function fit(){ck([...document.querySelectorAll('svg text')].every(t=>{let q=t.getBBox();return q.x>=0&&q.y>=0&&q.x+q.width<=940&&q.y+q.height<=432}))}
      fit()
      for(let i=0;i<3;i++)for(let j=0;j<3;j++){$('triple').selectedIndex=i;$('align').selectedIndex=j
        let [p,d,R]=price();ck(p>4.418&&d<=p+1e-10&&R>p);fit();counts[0]++}
      for(let i=0;i<2;i++)for(let j=0;j<2;j++)for(let d=0;d<=5;d++){
        $('i').selectedIndex=i;$('j').selectedIndex=j;$('blend').value=d
        let [c,r]=graph();ck(c==(i==j?18:27)&&(d!=5||r>c));counts[1]++}
      for(let u of T)for(let v of T){ck(test(u,v)[2]<=4.41);counts[2]++}
      for(let i of [1,25,69,70,73,76]){setpair(i,77-i);fit()}
      for(let i=0;i<3;i++)for(let j=1;j<=6;j++)for(let w=0;w<=8;w+=.5){
        $('profile').selectedIndex=i;$('ex').value=j;$('weight').value=w;ck(outside().every(x=>x>=-1e-9));counts[3]++}
      for(let t=-40;t<=40;t++){$('tau').value=t/10;ck((closure()>0)==(t!=0));counts[4]++}
      for(let l=0;l<4;l++)for(let a=0;a<3;a++)for(let b=0;b<3;b++)for(let c=0;c<3;c++){
        $('link').selectedIndex=l;$('amode').selectedIndex=a;$('bmode').selectedIndex=b;$('cmode').selectedIndex=c
        let [d,r,u]=repair(),packs=Math.max(+(!a)+(!c),b?0:1+(!a&&!(l&1))+(!c&&!(l&2)))
        ck(d==6-2*packs&&r>=0&&r<=u+1e-12&&((Math.abs(r-1)<1e-10)==(d==0)));counts[5]++}
      fit();return counts
    }"""))
    assert not errors,errors
    b.close()

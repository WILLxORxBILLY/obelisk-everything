from pathlib import Path
import contextlib,io,json,shutil,sys,xml.etree.ElementTree as ET
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path.cwd()))
data={k:json.loads(Path(k+'.json').read_text()) for k in ['cut','fixtures','signed']}
from fixtures import store
data['fixtures']['seeds']=[store(i//2,i%2) for i in range(4)]
doc=Path('template.html').read_text().replace('__DATA__',json.dumps(data))
Path('atlas.html').write_text(doc)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    pg=b.new_page(viewport={'width':1100,'height':940})
    errors=[]
    pg.on('pageerror',lambda e:errors.append(str(e)))
    pg.set_content(doc)
    assert not errors,errors
    for name in ['map','six','phase','cross','square','mass','fold']:
        svg=pg.locator('#'+name).inner_html()
        ET.fromstring(svg)
        with pg.expect_download() as dl:pg.evaluate('save("'+name+'")')
        assert dl.value.path().read_text()==svg
        Path(name+'.svg').write_text(svg+'\n')
    pg.set_viewport_size({'width':360,'height':730})
    assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
    print(pg.evaluate("""()=>{
      let counts=[0,0,0,0,0,0,0,0]
      function ck(v){if(!v)throw Error('failed '+counts)}
      function fit(){for(let t of document.querySelectorAll('svg text')){
       let q=t.getBBox();if(q.x<0||q.y<0||q.x+q.width>940||q.y+q.height>432)throw Error('overflow '+t.textContent)}}
      fit()
      for(let i=0;i<3;i++)for(let j=0;j<(i==2?8:16);j++){
        $('rank').selectedIndex=i;cross();$('mask').value=j
        ck(cross()==(i==2?[0,3,5,6,9,10,12,15][j]:j));counts[0]++;fit()}
      for(let a=0;a<2;a++)for(let e=0;e<8;e++)for(let x=0;x<64;x++){
        $('an').selectedIndex=a;$('edge').selectedIndex=e;$('input').value=x
        let X=six()
        if(e==1&&x==T.cut[a].bad.path[0])ck(X.join()==T.cut[a].bad.path.map(t=>t&63).join())
        if(![1,2,3].includes(e))ck(X.every(v=>Q(v)==Q(x)))
        ck(X.slice(0,6).every(v=>Q(v)==Q(x)));counts[1]++}
      for(let i=0;i<4;i++)for(let j=0;j<4;j++)for(let d=0;d<2;d++){
        $('size').selectedIndex=i;$('swap').selectedIndex=j;$('sector').selectedIndex=d;phase()
        for(let t=0;t<=4+2*i;t++){
          $('pref').value=t
          let [p,g,z]=phase()
          if(t==4+2*i)ck(p&&((g==0)==(j!=2))&&(j!=0||z==(1<<t)-1))
          counts[2]++}fit()}
      for(let i=0;i<2;i++)for(let j=0;j<3;j++)for(let t=0;t<4;t++){
        $('bank').selectedIndex=i;$('issue').selectedIndex=j;$('at').value=t
        ck(square().join()==(t%2?32:64));counts[3]++}
      for(let i=0;i<512;i++){
        $('lag').value=i;$('start').value=i
        let n=mass();ck(n>=256&&n<=512&&(i!=0||n==256)&&(i!=1||n==276));counts[4]++}
      for(let i=0;i<2;i++)for(let j=0;j<2;j++)for(let t=0;t<2;t++){
        $('u6').selectedIndex=i;$('u8').selectedIndex=j;$('age').selectedIndex=t
        ck(fold()==F.walk[2*i+j][t]);counts[5]++}
      fit();return counts.slice(0,6)
    }"""))
    assert not errors,errors
    b.close()

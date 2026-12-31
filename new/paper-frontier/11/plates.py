from pathlib import Path
import contextlib,io,json,shutil,sys,xml.etree.ElementTree as ET
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path.cwd()))
data={k:json.loads(Path(k+'.json').read_text()) for k in ['ring','bounds','charts']}
doc=Path('template.html').read_text().replace('__DATA__',json.dumps(data))
Path('atlas.html').write_text(doc)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    pg=b.new_page(viewport={'width':1100,'height':940})
    errors=[]
    pg.on('pageerror',lambda e:errors.append(str(e)))
    pg.set_content(doc)
    assert not errors,errors
    for name in ['map','charts','overlap','ring','front','audit','table','survive','instrument']:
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
      for(let h=0;h<4;h++){$('focus').selectedIndex=h;dependency()}
      for(let h=0;h<6;h++)for(let i=0;i<7;i++){
        $('wanted').selectedIndex=i;$('view').selectedIndex=h;ck(charts()==[3,3,1,3,1,1,0][i]);counts[0]++}
      for(let i=0;i<3;i++)for(let j=0;j<=6;j+=2){
        $('second').selectedIndex=i;$('pad').value=j;ck(overlap()==(i==2?9:5));counts[1]++}
      for(let k=0;k<3;k++)for(let i=7;i<=21;i++){
        $('repair').selectedIndex=k;$('n').value=i;ck(ring()[0]);counts[2]++}
      for(let i=7;i<=9;i++)for(let b=1;b<=12;b++)for(let c=1;c<=20;c++){
        $('size').selectedIndex=i-7;$('bt').value=b;$('ct').value=c
        let z=front();ck(z==(i==7?Math.min(b,2*c):Math.min(i*b,b+c,2*c)))
        if(b==1||c==20){$('n').value=i;$('repair').selectedIndex=0;$('b').value=b;$('c').value=c;ck(ring()[1]==z)}
        counts[3]++}
      for(let t=0;t<=9;t++)for(let m=0;m<=9;m++)for(let h=1;h<=8;h++){
        $('tr').value=t;$('br').value=m;$('steps').value=h;ck(audit()==t+2*m);counts[4]++}
      for(let i=0;i<2;i++){
        $('source').selectedIndex=i;$('experiment').selectedIndex=i
        for(let j=0;j<6;j++){$('history').selectedIndex=j;ck(table()==(i?'011223':'044466'));counts[5]++}
        for(let j=0;j<2;j++){$('metric').selectedIndex=j;let l=survive();ck(l.every((x,k)=>!k||x<l[k-1]));counts[6]++}
      }
      for(let i=0;i<3;i++)for(let j=0;j<3;j++)for(let t=-200;t<=200;t+=5){
        $('q').selectedIndex=i;$('p').selectedIndex=j;$('tilt').value=t
        let [u,v,w]=instrument();ck(w<1e-12&&((i==j)==(v<1e-12))&&((t==0)==(u<=.200000000001)));counts[7]++
      }
      fit();return counts
    }"""))
    assert not errors,errors
    b.close()

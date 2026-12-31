from pathlib import Path
import contextlib,io,json,shutil,sys,xml.etree.ElementTree as ET
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path.cwd()))
data={k:json.loads(Path(k+'.json').read_text()) for k in ['census','machine','context','wide']}
doc=Path('template.html').read_text().replace('__DATA__',json.dumps(data))
Path('atlas.html').write_text(doc)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    pg=b.new_page(viewport={'width':1100,'height':940})
    errors=[]
    pg.on('pageerror',lambda e:errors.append(str(e)))
    pg.set_content(doc)
    assert not errors,errors
    for name in ['map','joint','trace','mass','delay','meter','conflict']:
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
      for(let i=0;i<4;i++){$('focus').selectedIndex=i;deps();fit()}
      for(let k=0;k<3;k++)for(let i=0;i<3;i++)for(let j=0;j<3;j++){
        $('fixture').selectedIndex=k;$('ix').selectedIndex=i;$('jx').selectedIndex=j
        ck(joint()==[6,8,8][k]);fit();counts[0]++}
      for(let k=0;k<2;k++)for(let i=0;i<27;i++)for(let x=0;x<64;x++){
        $('scenario').selectedIndex=k;$('word').selectedIndex=i;$('seed').value=x
        let F=trace();if(!k)ck(F.every(y=>par(y)==par(x)))
        if(k&&x==5&&$('word').value=='BAC')ck(F.join()==c.path.join())
        if(x==63)fit();counts[1]++}
      for(let i=0;i<18;i++){$('rec').selectedIndex=i;mass();fit();counts[2]++}
      for(let i=0;i<4;i++)for(let j=0;j<2;j++)for(let l=0;l<2;l++){
        $('stream').selectedIndex=i;$('which').selectedIndex=j;$('lost').selectedIndex=l;meter()
        for(let t=0;t<=m.words[i].length;t++){
          $('tick').value=t;let [x,v,r]=meter()
          ck(x==5&&v==m.words[i].slice(0,t).reduce((z,i)=>i==6?z:z^(1<<i),0)&&r==t%4)
          counts[3]++}fit()}
      for(let i=0;i<2;i++)for(let j=0;j<5;j++)for(let k=0;k<13;k++){
        $('mode').selectedIndex=i;$('depth').value=j;$('vertex').selectedIndex=k
        ck(conflict()==(i?78:[24,46,62,72,78][j]));counts[4]++}
      for(let i=0;i<17;i++)for(let a=0;a<2;a++)for(let x=0;x<64;x++){
         $('first').selectedIndex=a;$('start').value=x;$('whichLabel').selectedIndex=i
         let F=delay()
         if(i==4){ck(F.slice(0,6).every(u=>c.labels[i].labels[u&63]==c.labels[i].labels[x]))
            if(x==19&&!a)ck(F.join()==T.wide.late.trace.join())}
         if(x==63)fit();counts[5]++}
      fit();return counts.slice(0,6)
    }"""))
    assert not errors,errors
    b.close()

"""Offline atlas acceptance and standalone exports. Pass a destination directory."""
from pathlib import Path
import sys,shutil,struct,json,xml.etree.ElementTree as xml
from playwright.sync_api import sync_playwright
out=Path(sys.argv[1])
out.mkdir(exist_ok=True)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox','--enable-unsafe-swiftshader'])
    pg=b.new_page(viewport={'width':1430,'height':1080},device_scale_factor=2)
    errors=[]
    pg.on('pageerror',lambda e:errors.append(str(e)))
    pg.set_content(Path('atlas.html').read_text())
    assert not errors,errors
    assert pg.evaluate('inspect16.gl')
    def picture(key,f):
        s=pg.locator('#'+key).inner_html()
        xml.fromstring(s)
        (out/(f+'.svg')).write_text(s+'\n')
        assert not pg.evaluate("""id=>[...document.querySelectorAll('#'+id+' svg text')].some(e=>{
            let r=e.getBBox();return r.x<0||r.x+r.width>e.ownerSVGElement.viewBox.baseVal.width+1})""",key)
    picture('cut','complete')
    picture('fdisplay','sign')
    picture('rdisplay','ranks')
    for j,f in enumerate(['uniform','maxima','bill']):
        pg.select_option('#chart',index=j)
        picture('ldisplay',f)
    pg.locator('#instrument').screenshot(path=out/'rails.png')
    for id in ['csv','glb','sv','fsave','lsave','rsave','png']:
        with pg.expect_download(timeout=30000) as dl:pg.evaluate("document.getElementById('"+id+"').click()")
        z=dl.value.path().read_bytes()
        if id=='csv':assert len(z.splitlines())==37
        elif id=='glb':
            assert z[:4]==b'glTF'
            data=json.loads(z[20:20+struct.unpack('<I',z[12:16])[0]])
            assert len(data['meshes'])==9
            (out/'K9.glb').write_bytes(z)
        elif id=='png':assert z[:4]==b'\x89PNG'
        else:xml.fromstring(z)
    for u in range(3):
        pg.select_option('#view',index=u)
    for id in ['side','end','home','prev','next']:
        pg.evaluate("document.getElementById('"+id+"').click()")
    pg.set_viewport_size({'width':364,'height':720})
    assert pg.evaluate("document.documentElement.scrollWidth<=innerWidth")
    pg.evaluate("document.getElementById('toggle').click()")
    pg.frames[-1].wait_for_selector('#probe svg')
    # High-DPI export above. Use a small viewport for the combinatorial checks.
    print(pg.evaluate("""()=>{
      const q=id=>document.getElementById(id),cab=inspect16
      let counts=[0,0]
      const check=x=>{if(!x)throw Error(counts.toString())}
      for(let j=0;j<288;j++){q("panelindex").value=j;check(cab.fiber()[2]==1)}
      q("panelindex").value=0
      for(let i=0;i<=55;i++){
        q('depth').value=i;let [r,m,a]=cab.fiber()
        if(i==55)check(r==63&&m==28&&a==1)
        counts[0]++
      }
      cab.names.forEach((name,i)=>{
        q('which').selectedIndex=i;cab.data()
        let [t,k,f]=cab.step()
        if(i<12)check(k===DATA.stars[f].edges&&t===DATA.stars[f].length)
        if(i==12)check(!k&&t===24)
        if(i>12)check(k==4)
        counts[1]++
      })
      return counts
    }"""))
    assert not errors,errors
    b.close()

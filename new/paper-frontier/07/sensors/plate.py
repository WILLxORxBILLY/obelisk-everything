from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil
import xml.etree.ElementTree as ET
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    page=b.new_page(viewport={'width':1100,'height':950})
    page.set_content(Path('access.html').read_text())
    s=page.locator('#plate').inner_html()
    ET.fromstring(s)
    Path('access.svg').write_text(s+'\n')
    with page.expect_download() as f:page.locator('#save').click()
    assert f.value.path().read_text()==s
    for w in [320,1040]:
        page.set_viewport_size({'width':w,'height':850})
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        assert page.evaluate('''() => [...document.querySelectorAll('text')].every(e=>{let b=e.getBBox();return b.x>=0&&b.x+b.width<=960&&b.y>=0&&b.y+b.height<=510})''')
    n=page.evaluate('''() => {let n=0; for(let i=0;i<10;i++) for(let r=0;r<=100;r+=5) for(let z=0;z<=100;z+=5){
      $('cell').selectedIndex=i; $('z').value=z; $('r').value=r;let [x,y,t,v,p]=draw('z')
      if(!(x+1e-12>=y&&y+1e-12>=t&&t+1e-12>=1-g(Math.sqrt(v))&&p>=1/512))throw Error([x,y,t,v,p]);n++}return n}''')
    print(n,'spin controls across ten sensors, narrow layout and vector export passed')

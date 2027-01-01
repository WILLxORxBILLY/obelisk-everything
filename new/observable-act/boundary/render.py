from pathlib import Path
from playwright.sync_api import sync_playwright
root=Path('cad')
s=(root/'template.html').read_text().replace('__D__',(root/'validation.json').read_text()).replace('__M__',(root/'model.json').read_text())
s=s.replace(' src="../../Atlas/src/three.min.js"></script>','>'+Path('../Atlas/src/three.min.js').read_text()+'</script>')
f=root/'Contact.html'
f.write_text(s)
with sync_playwright() as app:
 b=app.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox','--enable-unsafe-swiftshader'])
 p=b.new_page(viewport=dict(width=1400,height=1050),device_scale_factor=1.25)
 errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
 p.set_content(s)
 assert p.evaluate('!!gl && mesh.length===123'),errors
 p.locator('#stage').screenshot(path='cad/Reference.png')
 p.screenshot(path='cad/Plate.png',full_page=True)
 for a in ['plan','sole','iso','fork']:p.click('#'+a)
 for j in range(10):
  p.locator('#cut').fill(str(j));assert p.inner_text('#index')==str(j)+' of 9'
 assert not errors,errors
 b.close()
print('STEP mesh, four controls and ten cuts passed')

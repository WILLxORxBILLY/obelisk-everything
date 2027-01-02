import sys,shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
out=Path(sys.argv[1])
with sync_playwright()as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox','--enable-unsafe-swiftshader'])
    p=b.new_page(viewport={'width':1320,'height':1020},device_scale_factor=1.5)
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('atlas.html').read_text())
    assert not errors,errors
    assert p.evaluate("proof.gl")
    p.locator('#stage').screenshot(path=out/'stock.png')
    for k in ['grid','strip','matrix','growth','echo','joins']:
        (out/(k+'.svg')).write_text(p.locator('#'+k).inner_html()+'\n')
    assert p.evaluate('()=>{for(let i=0;i<=100;i++){document.getElementById("drift").value=i;if(proof.echo()!==Math.max(i,100-i))return false}return true}')
    for i in range(7):
        p.locator('#drop button').nth(i).click()
        assert p.evaluate("proof.matrix()")==1024
        p.click('#restore')
    for i in range(4):
        p.select_option('#bank',str(i))
        p.click('#last')
        assert p.evaluate('proof.grid()')==63
        p.click('#rewind')
        assert not p.evaluate('proof.grid()')
    p.evaluate("""()=>{for(let i=0;i<169;i++){document.getElementById('rotate').value=i;proof.strip()}}""")
    for i in range(8):p.select_option('#axis',index=i)
    p.click('#reset')
    for k in ['png','csv','data']:
        with p.expect_download() as f:p.click('#'+k)
        assert f.value.path().stat().st_size>100
    for width in [390,768,1420]:
        p.set_viewport_size({'width':width,'height':820})
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert not errors,errors
    b.close()
    print("3D, downloads, widths, seven deletions, 169 rotations, four signed resets passed")

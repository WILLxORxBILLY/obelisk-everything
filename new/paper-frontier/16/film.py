"""Optional silent trajectory film rendered from the interactive geometry."""
from playwright.sync_api import sync_playwright
from pathlib import Path
import subprocess as sp,sys,shutil
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox','--enable-unsafe-swiftshader'])
    pg=b.new_page(viewport={'width':1440,'height':810})
    pg.set_content(Path('atlas.html').read_text())
    assert pg.evaluate('inspect16.gl')
    pg.add_style_tag(content="""body{background:#0a1726}header,section:not(#lab),footer,#lab .bar,#lab p,#lab .tool,#lab details,#lab .key{display:none}
        #lab{padding:26px 40px}main{padding:0}#plane{height:450px}#lab #headline{margin:12px 0 20px}#lab .stats{margin:15px 0 8px}
        .stamp{font-size:14px}#lab .tag,#carry{font-size:17px}#lab .stats b{font-size:28px}#details{font-size:16px}""")
    pg.evaluate("""()=>{let q=id=>document.getElementById(id)
      q('glcaption').textContent='COMPLETED CALLS   /   MOVING SECTION'
      q('lab').querySelector('.tag').textContent='OBELISK    /    16        •        NINE LABELS'
      window.advanceFilm=(t,a)=>{
        if(+q('frame').value!=Math.floor(t)){q('frame').value=Math.floor(t);inspect16.step()}
        inspect16.slide(t,a)
        q('headline').textContent=t>=36?'Every label returns. Every pair has crossed.':t<1?'One crossing for every pair':'Each call swaps the center with one leaf.'
      }}""")
    pg.wait_for_timeout(200)
    ff=sp.Popen(['ffmpeg','-loglevel','error','-y','-f','image2pipe','-framerate','24','-i','-','-c:v','libx264','-threads','2','-crf','16','-pix_fmt','yuv420p','-movflags','+faststart',sys.argv[1]],stdin=sp.PIPE)
    for i in range(504):
        pg.evaluate('i=>advanceFilm(Math.max(0,Math.min(36,(i-48)/11)),i/117)',i)
        ff.stdin.write(pg.screenshot(type='png'))
        if i%72==0:print(i,flush=True)
    ff.stdin.close()
    assert ff.wait()==0
    b.close()

"""Capture the real 3D atlas at deterministic display times. No audio or physical timing."""
from pathlib import Path
import subprocess,sys,shutil
from playwright.sync_api import sync_playwright
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--enable-unsafe-swiftshader'])
    p=b.new_page(offline=True,viewport=dict(width=1280,height=720))
    errors=[]
    p.on('pageerror',lambda e:errors.append(e.stack))
    p.set_content(Path('atlas/index.html').read_text())
    assert p.evaluate('!!renderer')
    p.evaluate(Path('motion.js').read_text())
    def frame(t):
        p.evaluate('t=>window.frame(t)',t)
        assert not errors,errors
        return p.screenshot(type='jpeg',quality=95)
    folder=Path(sys.argv[1])
    for i,t in enumerate([0,9,17,20,25,32,35]):
        (folder/f'film{i}.jpg').write_bytes(frame(t))
    if len(sys.argv)==2:
        proc=subprocess.Popen(['ffmpeg','-loglevel','error','-y','-f','image2pipe','-c:v','mjpeg','-r','24','-i','-','-an','-pix_fmt','yuv420p','-c:v','libx264','-threads','3','-preset','medium','-crf','17','-movflags','+faststart',str(folder/'Flight-21.mp4')],stdin=subprocess.PIPE)
        for i in range(864):proc.stdin.write(frame(i/24))
        proc.stdin.close();assert proc.wait()==0
    b.close()

from pathlib import Path
import base64
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parents[1]
titles=['A schedule for the return sign','A stationary act changes the future','Vacuum · Identical crossing data','Fluid · The missing clock','Gravity · What a plane erases','Tensor · Which products matter?','Two channels without a clock','The price of choosing']
captions=['The four bars read 68, 103, 103 and 68 at steps 2, 3, 6 and 7. The CAD model encodes a schedule for 44 admitted words.','24 pairs of prefixes have identical grade changes across E. An independently recorded E commitment distinguishes them.','These eight smooth examples have equal derivatives of every order at zero. A precise sample at ½ separates them.','For radius ρʲ and duration ρ²ʲ the total time is finite when 0 < ρ < 1. Shrinking radii alone give no deadline.','Every XY moment agrees under either reflection. Two calibrated measurements in XZ and YZ recover both signs.','With five independent copies, one product needs 454 possible early messages. Preserving all five signs needs 1,024.','Five visible hits predict the sign of any successful completion. Eight local dead ends can mimic a full six-hit stream.','If one actor always fires, two forced choices suffice to finish. Four suffice for a negative return. Unlimited waiting defeats both.']
html="""<!doctype html><meta charset=utf-8><style>
*{box-sizing:border-box}body{margin:0;background:#eff1eb;color:#122d36;font:17px/1.45 system-ui;padding:42px 48px}header,footer{font:600 14px monospace;color:#00756e;letter-spacing:1.2px;text-transform:uppercase}
h1{font:52px/1.15 Georgia;letter-spacing:-1.5px;margin:12px 0 24px}
main{display:grid;grid-template-columns:1fr 1fr;gap:23px 28px}
.frame{position:relative;height:288px;overflow:hidden;border-radius:8px;background:#102132}img{position:absolute;width:100%;top:50%;transform:translateY(-50%)}h2{font:26px/1.15 Georgia;margin:10px 0 6px}b{color:#00756e;font:16px monospace;margin-right:12px}footer{margin-top:24px;border-top:1px solid #a1b8b8;padding-top:14px;line-height:1.55;font-size:12px}</style>
<header>Obelisk &nbsp; / &nbsp; Research atlas &nbsp; · &nbsp; 01 Jan 2027</header>
<h1>Knowing the sign. Seeing the act.</h1><main>"""
for i in range(8):
 src=base64.b64encode((root/f'plates/{i}.jpg').read_bytes()).decode()
 html+=f'<section><div class=frame><img src="data:image/jpeg;base64,{src}"></div><h2><b>0{i+1}</b>{titles[i]}</h2>{captions[i]}</section>'
html+='</main><footer>Blueprint 25 &nbsp; · &nbsp; OpenAI/math a2bbc6fd &nbsp; · &nbsp; 18 Swift Core queries &nbsp; · &nbsp; 94 native judgments + 94 inverted controls<br>Views 03–06 illustrate mathematical reductions. The manuscript claims remain subject to verification.</footer>'
with sync_playwright() as s:
 b=s.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
 p=b.new_page(viewport={'width':1130,'height':800},device_scale_factor=1.5)
 p.set_content(html)
 p.screenshot(path=str(root/'Overview.jpg'),quality=94,full_page=True)
 b.close()

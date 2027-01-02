"""Optional typeset edition using Pandoc, native MathML, Chromium print."""
from pathlib import Path
import subprocess,os,shutil,sys,base64,re
from urllib.parse import urljoin
from playwright.sync_api import sync_playwright
import html
theme='''
@page {size:A4;margin:19mm 18mm 21mm;@bottom-left{content:"OBELISK    /    INTEGRATION    30";font:9px monospace;color:#4e717d}
@bottom-right {content:counter(page);font:10px monospace;color:#125367}}
body{font:14.3px/1.39 "Liberation Serif",serif;color:#102734;margin:0}
h1,h2,h3{color:#113447;font-family:"Liberation Sans",sans-serif;break-after:avoid;letter-spacing:-.03em}
article{break-before:page}h1{margin-top:0;break-before:auto;font-size:30px;line-height:1.14}
h2{font-size:21px;margin:20px 0 8px}h3{font-size:18px;color:#116159;margin:15px 0 6px}
p,li{orphans:3;widows:3;margin:8px 0}a{color:#0c6663;text-decoration:none}
math{max-width:100%;font-size:1.04em}math[display=block]{font-size:1.06em;margin-block:14px;break-inside:avoid}
thead{background:#153849;color:white}table{border-collapse:collapse;width:100%;font:12px/1.25 "Liberation Sans",sans-serif;break-inside:avoid;font-variant-numeric:tabular-nums}
td,th{border-bottom:1px solid #8aa9af;padding:6px 5px}
tbody tr:nth-child(2n){background:#eef5f5}
pre{font:10.5px/1.5 "DejaVu Sans Mono";white-space:pre-wrap;background:#edf3f5;padding:8px;break-inside:avoid}
article:first-of-type{font-size:13.8px;line-height:1.34}article:first-of-type td:first-child,article:first-of-type th:first-child{width:35%}img{width:100%;height:275px;object-fit:cover;object-position:50% 58%;border-radius:8px}
article:last-child{font-size:13.25px;line-height:1.33}
'''
out='<meta charset="utf-8"><title>Integration 30 · One grade, eighteen contexts</title><style>'+theme+'</style>'
for p in [Path('README.md')]+sorted(Path('.').glob('0*.md')):
    s=p.read_text().replace(' · [Paper](figures/Report.pdf)','')
    if len(sys.argv)>2:
        base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/'+sys.argv[2]+'/new/integration/report-30/'
        s=re.sub(r'\]\((?!https://)([^)]+)\)',lambda m:']('+urljoin(base,m[1])+')',s)
    s=subprocess.check_output(['pandoc','-f','markdown-implicit_figures','--mathml','-t','html'],input=s,text=True)
    plates={'01-hidden.md':'01-slices.png','02-algebra.md':'02-turn.png','04-calibration.md':'03-cost.png','05-reference.md':'04-boundary.png'}
    notes={'01-hidden.md':'The displayed table is optimal. The selected square contains three violated equations, even though its selected line succeeds. Each row and each column of the loss matrix contains exactly one such square.','02-algebra.md':'The displayed return path repeats the forward lifts in reverse order. The signed failure disappears with the true inverse. The erased four-by-four rectangle on the right is recoverable under optimality.','04-calibration.md':'The value assumes a mandatory reader. Six paid source inputs fix 36 grades with an Alice factor of four. All other grades contribute half. The price at the bottom uses two guarded writes.','05-reference.md':'The curve uses the two-dimensional compression. Blue points use a direct 256-mode calculation. The horizontal 14/15 line refers to the game with free classical answer tables. The native curve fixes the measurement hardware. Strict advantage ends between overlaps 0.354280380 and 0.354280381.'}
    if p.name in plates:
        blob=base64.b64encode((Path('figures')/plates[p.name]).read_bytes()).decode()
        s+='<div style="break-before:page"><h2>Plate '+plates[p.name][:2]+'</h2><img style="height:auto;width:96%;display:block;margin:18px auto" src="data:image/png;base64,'+blob+'">'
        s+='<p>'+notes[p.name]+'</p></div>'
    out+='<article>'  +s+'</article>'
with sync_playwright()as p:
    b=p.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    a=b.new_page(offline=True,viewport={'width':655,'height':980})
    a.set_content(out);a.emulate_media(media='print')
    print('math',a.locator('math').count(),'overflow',a.evaluate("Array.from(document.querySelectorAll('math,pre,table')).filter(x=>x.scrollWidth>x.clientWidth+4&&x.clientWidth).map(x=>x.textContent.slice(0,30))"))
    a.pdf(path=sys.argv[1],prefer_css_page_size=True,print_background=True)
    b.close()

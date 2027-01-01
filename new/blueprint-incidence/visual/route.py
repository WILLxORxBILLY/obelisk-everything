"""Generate the offline wiring lab and inspect the emitted switch paths."""
import subprocess as sp,json,sys,pathlib,shutil
s=pathlib.Path(__file__).resolve().parent
data=(s.parent/'evidence/routing.json').read_text()
code=(s/'switch.js').read_text()
body="""<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>28 / Routed outputs</title><style>
*{box-sizing:border-box}body{background:#eef3f1;color:#132f3d;font:16px/1.5 system-ui;margin:0}
article{background:white;padding:22px;max-width:1140px;margin:10px auto}h1{margin:5px 0;font:clamp(26px,4vw,40px) Georgia}
p{max-width:90ch}button,select{padding:7px 12px;background:#fff;color:#005d52;font:inherit;border:1px solid #82aaa4;border-radius:6px}
button[aria-pressed=true]{background:#006e63;color:white}.line{display:flex;gap:8px;align-items:center;flex-wrap:wrap;margin:12px 0}
#view{overflow:auto}svg{width:100%;min-width:810px}code{overflow-wrap:anywhere}button,select,input{cursor:pointer}
</style><article><h1>Which signs reach the output?</h1>
<p>Each switch costs three XORs. Choose an installed test, flip its input signs, or move back through the adjacent exchanges. The final switch configuration determines which copies are folded together. All costs in the figure apply to the completed program.</p>
<div class="line"><select id="choose" aria-label="Program"></select><label for="step">Exchanges</label>
<input type="range" id="step" min="0"><button id="finish">Finish</button><button id="toggle">Flip all signs</button></div>
<div class="line" id="choices"></div><div id="view"></div>
<p id="info"></p><div>Switch program <code id="packet"></code></div>
<h2>A test for the extra sign</h2><p>Finish Triangle0 and flip all three bits. The folds agree and the terminal flips. In Square0 the terminal stays fixed too. Triangle1 and Triangle2 keep that final bit and add one or two genuine gates. The semantic prices satisfy <b>856 − 2 × 248 = 6 × 60</b>. Each diagram uses the recorded switch instructions. The output columns serve only as a final cross-check.</p>
<p>A blueprinted diagnostic issues two legal spellings, AACBEBDDC and ABBDECADC, for q = 0 and 1. It uses the E installation on all bit patterns and U on the zero and one-bit pulses. Substitute changes the switch word on E only. The switch program and stable access to the repaired bits are declared resources. No physical source authentication is inferred.</p>
</article><script>const D="""+data+';\n'+code+"""
let $=id=>document.getElementById(id),v=1;
for(const k of Object.keys(D))$('choose').add(new Option(k,k));
$('choose').value='Triangle1';
function refresh(finish=false){
 let k=$('choose').value, a=D[k].cube||D[k], info=unpack(a.program);
 $('step').max=info.ops.length;if(finish)$('step').value=$('step').max;
 v=v&((1<<info.m)-1);$('choices').replaceChildren();
 for(let i=0;i<info.m;i++){
 let q=document.createElement('button');q.textContent='q'+(i+1)+' = '+(v>>i&1);
 q.setAttribute('aria-pressed',String(Boolean(v>>i&1)));q.onclick=()=>{v^=1<<i;refresh()};$('choices').append(q)}
 let j=+$('step').value;
 $('view').innerHTML=plate(D,k,j,v);
 $('packet').textContent=a.program;
 $('info').textContent='Native E program on '+a.lanes+' lanes · '+a.turns+' turn expressions · '+a.comparisons+' compare · '+a.change+' change · '+a.other+' other · '+a.trace_bytes+' source bytes.';
 if(j===info.ops.length&&String(execute(a.program,j).columns)!==String(a.columns))throw Error('mismatch');
}
$('choose').onchange=()=>refresh(true);$('step').oninput=()=>refresh();$('finish').onclick=()=>refresh(true);
$('toggle').onclick=()=>{v=~v;refresh()};refresh(true);
</script></html>
"""
svg=sp.check_output(['node','-e',"""const D=require('../evidence/routing.json'),E=require('./switch.js')
for(let k in D){let e=D[k].cube||D[k];if(String(E.execute(e.program,100).columns)!=String(e.columns))throw Error(k)}
console.log(E.plate(D,'Triangle1',100,1))"""],cwd=s,text=True)
for name,value in [('switch.svg',svg),('switch.html',body)]:
    if '--emit' in sys.argv:(s/name).write_text(value)
    assert (s/name).read_text()==value
print('Seven signal paths regenerated from switch programs')
if '--browser' in sys.argv:
    from playwright.sync_api import sync_playwright
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
        q=b.new_page(offline=True)
        bad=[]
        q.on('request',lambda e:bad.append(e.url));q.on('pageerror',lambda e:bad.append(str(e)))
        q.set_content(body)
        for width in [320,780,1280]:
            q.set_viewport_size({'width':width,'height':900})
            for k in json.loads(data):
                q.select_option('#choose',k)
                q.evaluate("document.getElementById('step').value=0;refresh()")
                q.click('#toggle');q.click('#finish')
                assert q.evaluate('''document.documentElement.scrollWidth<=innerWidth && [...document.querySelectorAll('svg text')].every(t=>{let b=t.getBBox(),v=t.ownerSVGElement.viewBox.baseVal;return b.x>=0&&b.y>=0&&b.x+b.width<=v.width&&b.y+b.height<=v.height})''')
        assert not bad,bad
        print('Offline route controls passed for all programs at 320, 780 and 1280 px')
        b.close()

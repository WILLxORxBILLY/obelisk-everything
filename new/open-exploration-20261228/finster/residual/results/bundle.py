"""Join the four offline HTML pages without embedding any external dependencies."""
from pathlib import Path
import base64,json
files=['../atlas/index.html','../domain/domain.html','coverage.html','../atlas/slack/index.html']
src=[base64.b64encode(Path(p).read_bytes()).decode() for p in files]
page="""<!doctype html><html lang="en"><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>The ten words · Finster audit</title>
<style>body{margin:0;display:flex;height:100dvh;flex-direction:column;font:14px system-ui;color:white;background:#14334b}nav{display:flex;flex-wrap:wrap;align-items:center;gap:6px;padding:10px 3vw}b{letter-spacing:.12em;margin-right:2vw}button{cursor:pointer;background:#14334b;border:1px solid #89aab8;border-radius:5px;padding:7px 10px;color:white}button[aria-pressed=true]{background:#d0f4ec;color:#12364a}iframe{background:#fafaf7;flex:1;border:0;width:100%}@media(max-width:670px){b{width:100%}nav{padding:6px}button{font-size:12px;padding:6px}}</style>
<nav><b>OBELISK　/　FINSTER</b><button>Measures &amp; laws</button><button>Spectra</button><button>Cell ledger</button><button>Contact</button></nav>
<iframe title="Interactive audit"></iframe><script>
const data=__JSON__,buttons=[...document.querySelectorAll('button')];
function go(i){buttons.forEach((b,k)=>b.setAttribute('aria-pressed',k===i));document.querySelector('iframe').srcdoc=new TextDecoder().decode(Uint8Array.from(atob(data[i]),c=>c.charCodeAt(0)))}
buttons.forEach((b,i)=>b.onclick=()=>go(i));go(0)
</script></html>"""
Path('Finster.html').write_text(page.replace('__JSON__',json.dumps(src)))

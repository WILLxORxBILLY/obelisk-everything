#!/usr/bin/env python3
"""Builds atlas.html: the four plates inline, and two explorers (framework session). Data computed from link_model.py."""
import json, sys
sys.path.insert(0, '.')
import link_model as M
rule = 0b0110
AB = M.support((rule & 1, (rule >> 1) & 1, None, None)); BC = M.support((None, None, (rule >> 2) & 1, (rule >> 3) & 1))
def key(st): return ''.join('0123'[q] for q in sorted(M.K(st[0]))) + '|' + ''.join('0123'[q] for q in sorted(M.K(st[1])))
states = {}; frontier = [(AB, BC)]
while frontier:
    st = frontier.pop(); k = key(st)
    if k in states: continue
    ms = []
    for m in M.moves(*st, productive=True):
        nx = M.apply(*st, m); ms.append({'d': m[0], 'q': m[1], 'v': m[2], 'to': key(nx)}); frontier.append(nx)
    states[k] = {'ab': len(st[0]), 'bc': len(st[1]), 'moves': ms}
plates = ''.join(f'<figure>{open(f).read()}</figure>' for f in ['PLATE-1-direction.svg', 'PLATE-2-link-end.svg', 'PLATE-3-backreaction.svg', 'PLATE-4-own-past.svg'])
html = '''<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>The midnight foundation: Force on a shared link</title>
<style>
:root{color-scheme:light dark;--bg:#fff;--fg:#111;--mut:#555;--card:#f5f7fa;--line:#ccd}
@media (prefers-color-scheme:dark){:root{--bg:#15171a;--fg:#eee;--mut:#aab;--card:#22262c;--line:#445}}
body{margin:0;background:var(--bg);color:var(--fg);font:16px/1.5 Helvetica,Arial,sans-serif}
main{max-width:860px;margin:0 auto;padding:16px}
h1{font-size:1.4em;margin:.4em 0}h2{font-size:1.15em;margin:1.2em 0 .4em}
.card{background:var(--card);border:1px solid var(--line);border-radius:8px;padding:12px;margin:10px 0}
figure{margin:12px 0;overflow-x:auto}figure svg{max-width:100%;height:auto;background:#fff;border-radius:6px}
select,button{font:inherit;padding:4px 8px;margin:2px}
#out,#runout{font-family:ui-monospace,Menlo,monospace;white-space:pre-wrap}
.mut{color:var(--mut)}
</style></head><body><main>
<h1>The midnight foundation: Force on a shared link</h1>
<p class="mut">Framework session, Jan 1, 2027. Report: MIDNIGHT-FOUNDATION.md. Every number on this page is computed from the model in link_model.py.</p>
<h2>1. One question: choose what each expression forces</h2>
<div class="card"><label>A <select id="sa"><option>forced 0</option><option>forced 1</option><option>free</option></select></label>
<label>B <select id="sb"><option>forced 0</option><option>forced 1</option><option selected>free</option></select></label>
<div id="out"></div></div>
<h2>2. The split example: play the sends in any order</h2>
<div class="card"><p class="mut">Rule 0110. AB knows f(00), f(01); BC knows f(10), f(11). A state is (questions AB forces | questions BC forces).</p>
<div id="runout"></div><div id="btns"></div><button id="reset">start again</button></div>
<h2>3. Plates</h2>
''' + plates + '''
<script>
const STATES = ''' + json.dumps(states, sort_keys=True) + ''';
const START = ''' + json.dumps(key((AB, BC))) + ''';
function verdict(a, b) {
  const fa = a !== 'free', fb = b !== 'free', opp = fa && fb && a !== b;
  const ab = fa && !fb, ba = fb && !fa;
  let s = 'A to B productive: ' + (ab ? 'yes' : 'no') + '\\nB to A productive: ' + (ba ? 'yes' : 'no');
  s += '\\none direction only (strict containment): ' + (ab !== ba ? 'yes' : 'no');
  s += '\\nrefused: ' + (opp ? 'yes, both ways (the two force opposite answers)' : 'no');
  s += '\\nmeeting from A: ' + (fa ? 'a message (A is forced)' : (fb ? 'a link (A free, B forced)' : 'neither side forced'));
  s += '\\nthe own-past reader of A can tell whether its send is productive: ' + (fa ? 'no (it needs B\\'s status)' : 'A has nothing to send');
  return s;
}
function showV() { document.getElementById('out').textContent = verdict(document.getElementById('sa').value, document.getElementById('sb').value); }
document.getElementById('sa').onchange = showV; document.getElementById('sb').onchange = showV; showV();
let cur = START, path = [];
function showR() {
  const st = STATES[cur];
  let s = 'state ' + cur + '   (AB has ' + st.ab + ' candidate rules, BC has ' + st.bc + ')';
  s += '\\nsends so far: ' + (path.length ? path.join(', ') : 'none');
  if (!st.moves.length) s += '\\nno productive send is left: this is the forced end, whatever order you chose.';
  document.getElementById('runout').textContent = s;
  const b = document.getElementById('btns'); b.innerHTML = '';
  st.moves.forEach(m => { const e = document.createElement('button');
    e.textContent = (m.d === 'AB' ? 'AB to BC' : 'BC to AB') + ': f(' + ['00','01','10','11'][m.q] + ') = ' + m.v;
    e.onclick = () => { path.push(e.textContent); cur = m.to; showR(); }; b.appendChild(e); });
}
document.getElementById('reset').onclick = () => { cur = START; path = []; showR(); }; showR();
</script></main></body></html>
'''
open('atlas.html', 'w').write(html)
print('wrote atlas.html')

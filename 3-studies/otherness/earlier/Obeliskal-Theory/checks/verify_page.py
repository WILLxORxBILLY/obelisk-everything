"""Build a self-contained exact support explorer. No external scripts."""
import json,os
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
cases=json.load(open('cases.json'))
assert len(cases)==44 and all('<' not in str(x) for x in cases)
src=r"""<!doctype html>
<html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Obelisk · Recovery verifier</title>
<style>
*{box-sizing:border-box}body{background:#faf8f2;color:#163247;padding:0;margin:auto;width:min(92%,1060px);font:18px/1.5 Georgia,serif}header,.line{display:flex;align-items:baseline;flex-wrap:wrap;justify-content:space-between;gap:14px}header,footer,label,.n,th,button,select,.small{font-family:system-ui,sans-serif}header,.n,th,label{font-size:12px;letter-spacing:.09em;text-transform:uppercase;font-weight:650}header,footer{padding:22px 0;border-bottom:1px solid #385462;margin-bottom:30px}footer{border-top:1px solid #9bafae;border-bottom:0;margin-top:22px;line-height:1.6;font-size:14px}.n{color:#a04420}a{color:#016862}h1,h2,p{margin:0}h1{font:400 clamp(38px,5vw,66px)/1.1 Georgia;letter-spacing:-.04em;margin:14px 0}h2{font-size:28px;font-weight:normal;letter-spacing:-.03em}select{display:block;max-width:100%;margin:6px 0;font-size:16px;padding:12px;border:1px solid #4b6572;background:#fff;color:inherit;border-radius:4px}.controls{margin:32px 0 24px;display:grid;grid-template-columns:minmax(0,2fr) minmax(0,1fr);gap:18px}select{width:100%}article{background:#e7f3f0;padding:20px;margin:18px 0;border-left:4px solid #05716a}article[data-split=true]{background:#fbece0;border-color:#a04420}.small{font-size:15px;line-height:1.6}.meta{color:#415e6b}td,th{padding:12px;text-align:left;vertical-align:top;border-bottom:1px solid #b8c9c5;overflow-wrap:anywhere}table{width:100%;border-collapse:collapse;table-layout:fixed}th:first-child{width:39%}td:last-child,th:last-child{width:18%}code{font:15px/1.45 ui-monospace,monospace}tr.reveal{background:#fbece0}td span{display:inline-block;margin-right:12px}summary{cursor:pointer;font-family:system-ui,sans-serif}details{overflow-wrap:anywhere;margin-top:20px}details code{display:block;padding:10px 0}.meta{max-width:780px}strong{color:#006862}.g{margin-top:12px}#jury{margin-top:5px}#need{font-weight:600;color:#006862}#label{padding-bottom:6px}
@media(max-width:630px){.controls{grid-template-columns:100%}header{margin-bottom:16px}td,th{padding:6px}td:last-child,th:last-child{width:21%}th{font-size:10px}td code{font-size:13px}article{padding:14px}.line{gap:4px}h2{font-size:24px}}
</style>
<header><a href="Read.html">Obelisk &nbsp;/&nbsp; VI</a><span>Recovery verifier &nbsp;·&nbsp; <a href="output/pdf/Otherness.pdf#page=4">Theorem</a></span></header>
<div class="n">44 finite experiments</div>
<h1>What does the record determine?</h1>
<p class="meta">A record succeeds if every case giving the same reading gives the same answer. Examine an original reading, erase it, or supply the smallest unrestricted repair.</p>
<div class="controls"><label>Question<select id="case"></select></label><label>Information available<select id="view"><option value="base">Original record</option><option value="none">Erase the whole record</option><option value="fix">Add a minimal repair</option></select></label></div>
<div class="line"><div id="label" class="small"></div><a id="plate" class="small">See the experiment →</a></div>
<article aria-live="polite" id="verdict"><h2 id="status"></h2><p id="jury"></p></article>
<div class="line"><p id="count" class="small"></p><p id="need" class="small"></p></div>
<table class="g"><thead><tr><th>Reading</th><th>Possible answers</th><th>Count</th></tr></thead><tbody id="rows"></tbody></table>
<details id="w"><summary>One original collision in source notation</summary><code id="wtext"></code><p class="small">The entries are the two inputs, the common reading and their different answers, in that order.</p></details>
<footer>The original verdicts are checked on encoded supports in <a href="checks/fresh/Trials.lean">Trials.lean</a>. Changing the record runs the same fibre criterion locally. A repair gives the index of the true answer among the distinct answers for that original record. Encoding may use the full case. A physical instrument must still implement that code. See <a href="output/pdf/Otherness.pdf#page=31">page 31</a>, the <a href="checks/cases.json">exact data</a> and the <a href="Companion.html#Joins">model assumptions</a>.</footer>
<script>
const studies=DATA,el=i=>document.getElementById(i),C=el('case'),V=el('view');
const scenes={loop:2,relations:2,oneProbe:2,twoProbes:2,deleteD:1,replaceD:1,transfer:6,halfTransfer:6,occurrence:4,joint:4,nand:5,nandLost:5,hiddenPhase:9,phaseReference:9,directions:12,radius:12,bias:12,calibration:10,signs:11,fiveLines:11,path:15,clock:15,fall:14,fallRepair:14,localRate:13,scale:13,light:16,roll:16,turn:16,mixed:9,feedback:17,backup:17,pairDistance:7,placement:8};
const fmt=s=>s.replace(/Fraction\((-?\d+), (\d+)\)/g,'$1/$2')
function show(){
 const d=studies[+C.value],view=V.value,groups=new Map(),display=new Map();
 const bit=(s,b)=>Number(s).toString(2).padStart(b,'0');
 const rfmt=s=>d.name==='deleteD'?bit(s,3):fmt(s);
 const tfmt=s=>['deleteD','replaceD'].includes(d.name)?bit(s,4):fmt(s);
 for(const [r,t] of d.joint_support){if(!groups.has(r))groups.set(r,[]);groups.get(r).push(t)}
 const max=Math.max(...Array.from(groups.values(),a=>a.length));
 for(const [r,targets] of groups)for(let j=0;j<targets.length;j++){
 const key=view==='none'?'∅':rfmt(d.record_keys[r])+(view==='fix'?'  +  '+j:'');
 if(!display.has(key))display.set(key,new Set());display.get(key).add(tfmt(d.target_keys[targets[j]]))}
 const lists=[...display].sort((a,b)=>b[1].size-a[1].size);
 const n=lists[0][1].size,s=n>1;
 if(view==='base'&&s!==(d.verdict==='collision'))throw Error('support mismatch '+d.name)
 el('verdict').dataset.split=s;el('status').textContent=s?'A collision survives.':'Every reading has one answer.';
 el('jury').textContent=view==='fix'?'The original reading plus a local answer index determines the target.':s?'One reading permits '+n+' different answers. No single answer can be correct on every case with that reading.':'Use the second column as the decoder. This result covers the stated input cases.';
 el('label').textContent='Keep '+(view==='none'?'nothing':d.input)+(view==='fix'?' plus the local index':'')+'.';
 el('count').textContent=d.tested+' cases · '+lists.length+' readings · '+d.targets+' distinct answers';
 el('need').textContent= Math.ceil(Math.log2(n))+' extra bits needed'+(view==='fix'?' · '+Math.ceil(Math.log2(max))+' already added':'');
 el('rows').replaceChildren();for(const [r,ts] of lists){let tr=el('rows').insertRow();tr.className=ts.size>1?'reveal':'';let v=document.createElement('code');v.textContent=r;tr.insertCell().append(v);let a=tr.insertCell();for(const t of ts){let sp=document.createElement('span'),z=document.createElement('code');z.textContent=t;sp.append(z);a.append(sp)}tr.insertCell().textContent=ts.size}
 el('w').hidden=!d.witness||view!=='base';el('wtext').textContent=d.witness||'';el('plate').hidden=!scenes[d.name];el('plate').href='Atlas.html#'+scenes[d.name];history.replaceState(null,'','#'+d.name);
}
studies.forEach((d,i)=>C.add(new Option(String(i+1).padStart(2,'0')+' · '+d.target,i)));
C.value=String(Math.max(0,studies.findIndex(d=>d.name===(location.hash.slice(1)||'deleteD'))));
C.onchange=()=>{V.value='base';show()};V.onchange=show;show();
</script></html>"""
Path('../Verifier.html').write_text(src.replace('DATA',json.dumps(cases,separators=(',',':'))))

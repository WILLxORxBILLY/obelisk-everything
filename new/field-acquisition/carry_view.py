from pathlib import Path
Path("carry.html").write_text("""<!doctype html><html lang=en><meta charset=utf-8><meta name=viewport content="width=device-width,initial-scale=1">
<title>One skipped turn · Arithmetic field</title>
<style>
body{background:#f8f6ef;color:#142e40;font:17px/1.5 system-ui;margin:4vw auto;padding:0 4vw;max-width:950px}
h1{font:normal clamp(34px,6vw,63px)/1.08 Georgia;margin:.32em 0}small,strong{color:#006b63}
header,section{border-top:1px solid #899a99;padding:15px 0}label{display:inline-block;margin:8px 16px 8px 0}button,select{background:white;color:inherit;padding:7px;border:1px solid #849697;border-radius:4px;font:inherit}
button{cursor:pointer}#path{display:grid;grid-template-columns:repeat(auto-fit,minmax(72px,1fr));gap:6px;margin:14px 0}
article{background:#143648;color:white;padding:8px;text-align:center;border-radius:3px}article.bad{background:#a13922}article b{font-size:24px}article span{display:block;font-size:13px}
output{display:block;background:#e2efe9;padding:15px;border-left:5px solid #007064}code{font-size:16px}
</style><header><small>ARITHMETIC FIELD &nbsp; / &nbsp; 03</small>
<h1>What if a turn goes missing?</h1>
Ten questions share one sensor. Each tile shows a mask, its observed bit and the prepared integer after routing. Rust marks a nonzero dual residual. The sensor here keeps reading prepared bits during a fault.</header>
<section><label>Sensor <select id=b><option value=0>313 over ℚ</option><option value=1>2 over K</option></select></label>
<label>Input <select id=s></select></label><label>Skip <select id=j></select></label>
<button id=example>Show a wrong decode</button><div id=cost></div><div id=path></div><output id=result></output>
<p id=repair></p></section><small>Slots count from 1. Masks use the low bit for 3. K = ℚ(√1181897). The opening 63 is an extra guard. The last return is checked separately. A dirty sensor with unspecified output requires a clean replay.</small>
<script>
const plans=DATA, el=id=>document.getElementById(id), A=[1,2,4,8,16,32,27,45,14,48], P=[3,5,11,13,19,29];
const weight=x=>x.toString(2).split('1').length-1,dot=(a,b)=>weight(a&b)%2,pack=xs=>xs.reduce((w,x,i)=>w|(x<<i),0);
const word=s=>pack(A.map(a=>dot(a,s))),arr=n=>Array.from({length:n},(_,i)=>i);
function run(p,s,j,show){
 const tag=x=>pack(p.rows.map(r=>dot(r,x)));
 let x=0,y=s,tiles='',read={},b=p.sensor;
 function turn([u,v]){if(dot(u,y)^dot(v,x)){x^=u;y^=v}}
 p.ops.forEach(([u,v],i)=>{
 let a=p.masks[i];read[a]=dot(b,y);
 if(show)tiles+='<article class="'+(x?'bad':'')+'"><span>Mask '+a+'</span><b>'+read[a]+'</b><span>'+P.reduce((d,q,k)=>d*(y>>k&1?q:1),1)+'</span></article>';
 if(j!=2*i)turn([u,0]);if(j!=2*i+1)turn([u,v])
 });
 let raw=pack(A.map(a=>read[a])),loc=tag(x),k=0;
 if(loc)k=p.effects.findIndex(([u,v],m)=>{let r=p.masks[(m-1)>>1];return m&&tag(u)==loc&&dot(r,v)==(read[r]^dot(r,y))});
 let before=[x,y];turn(p.effects[k]);let fixed=raw^p.patches[k];
 if(show){
 el('path').innerHTML=tiles;
 el('cost').textContent=p.turns+' scheduled turns · '+p.ops.length+' sensor reads · '+(loc?'5 checks and 1 repair turn':'4 checks');
 let naive=arr(64).find(t=>weight(word(t)^raw)<=1);
 el('result').innerHTML='End state ('+before.join(', ')+') · dual tag <code>'+loc.toString(2).padStart(4,'0')+'</code> · '+(k?'active omission in slot '+k:'no active omission')+'<br>Ordinary decoder gives '+(naive??'no match')+'. <strong>Recovered input '+(fixed&63)+' · restored state ('+x+', '+y+')</strong>';
 el('repair').textContent=k?'Compare final prepared parity on mask '+p.masks[(k-1)>>1]+' with the buffered pre-pair answer. Apply actor ('+p.effects[k].join(', ')+') and XOR answer mask '+p.patches[k]+'.':'The closed word leaves no residual. The ordinary decoder can handle one returned-bit error.'
 }
 return x===0&&y===s&&fixed===word(s)
}
function draw(){run(plans[+el('b').value],+el('s').value,+el('j').value,true)}
function menu(){let p=plans[+el('b').value];el('j').innerHTML='<option value="-1">None</option>'+arr(p.turns).map(i=>'<option value="'+i+'">Turn '+(i+1)+'</option>').join('');draw()}
el('s').innerHTML=arr(64).map(i=>'<option>'+i+'</option>').join('');
el('b').onchange=menu;el('s').onchange=el('j').onchange=draw;
el('example').onclick=()=>{let w=plans[+el('b').value].witness;el('s').value=w.input;el('j').value=w.skip;draw()};
menu();el('example').click()
</script></html>""".replace("DATA",Path('carry.json').read_text()))

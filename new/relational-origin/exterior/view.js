const el=id=>document.getElementById(id),fmt=x=>x.toLocaleString('en-US'),hex=x=>x.toString(16),string=w=>w.map(hex).join(''),parse=s=>Array.from(s,c=>parseInt(c,16)),range=n=>Array.from({length:(1<<n)-1},(_,i)=>i+1);
const eq=(x,y)=>x.length===y.length&&x.every((v,i)=>v===y[i]);
function B(a,b){let z=(((a&5)<<1)|((a&10)>>1))&b;return (z^(z>>1)^(z>>2)^(z>>3))&1}
function path(x,w){let r=[x];for(const a of w){if(!B(x,a))return null;x^=a;r.push(x)}return r}
function effect(n,w){return range(n).map(x=>path(x,w)?.at(-1)??0)}
function K(i,j,s){return i===j?(s?-2n:0n):BigInt(2+B(i,j))}
function apply(h,a,s,inverse=false){
 const k=BigInt(inverse?-1:1)*h[a-1];
 return h.map((v,i)=>v+K(i+1,a,s)*k)
}
function play(n,w,x,s){
 let c=range(n).map(i=>K(i,x,s)),r=c;
 for(const a of w){
  if(c[a-1]%2n===0n)throw Error('Ineffective call');
  c=apply(c,a,s); r=apply(r,a,s,!s)
 }
 return [c,r]
}
function read(h,s){
 const w=[];
 for(;;){
  let i=h.reduce((u,v,j)=>v<h[u]?j:u,0);
  if(h[i]===(s?-2n:0n)){
   if(!h.every((z,j)=>z===K(j+1,i+1,s)))throw Error('Invalid start');
   return {x:i+1,w:w.reverse()}
  }
  if(h[i]%2n===0n||h.filter(z=>z===h[i]).length!==1)throw Error('Invalid pivot');
  w.push(i+1); h=apply(h,i+1,s,!s)
 }
}
function group(id,i){[...el(id).children].forEach((b,j)=>b.setAttribute('aria-pressed',i===j))}
function chip(id,msg,bad=false){el(id).textContent=msg;el(id).className='badge'+(bad?' bad':'')}
function tab(i){for(let j=0;j<3;j++){el('p'+j).hidden=i!==j;el('tab'+j).setAttribute('aria-pressed',i===j)}}
for(let i=0;i<3;i++)el('tab'+i).onclick=()=>tab(i);
const presets=[[2,'112','233'],[2,'123','321'],[4,'14','41'],[4,'125','327'],[4,'3f2bdddb','3f27ddd7'],[2,'1122','2211']];
let words,n,x,k,strict=false,ready=false;
function preset([m,a,b]){
 el('size').value=m;el('w0').value=a;el('w1').value=b;
 el('start').value='';el('direction').value=0;reload()
}
function reload(){
 n=+el('size').value;
 let names=['w0','w1'].map(id=>el(id).value.trim().toLowerCase());
 group('presets',presets.findIndex(([m,a,b])=>m===n&&a===names[0]&&b===names[1]));
 const warn=msg=>{
  ready=false;el('warning').hidden=false;el('warning').textContent=msg;
  el('output').hidden=el('trace').hidden=true;chip('separate','No comparison',true);
  el('lesson').textContent='Both words must move one common starting target at every call. A failed step has no successful continuation.'
 };
 if(names.some(w=>!(n===2?/^[123]{1,24}$/:/^[1-9a-f]{1,24}$/).test(w)))return warn('Enter 1–24 digits in each box. Use only nonzero actors of this rank.');
 if(names[0].length!==names[1].length)return warn('The two words must have the same number of calls.');
 words=names.map(parse);k=words[0].length;
 const [f,g]=words.map(w=>effect(n,w)),xs=range(n).filter(i=>f[i-1]&&g[i-1]);
 if(!xs.length)return warn('No start survives both words. Choose a preset or edit an actor.');
 x=xs.includes(+el('start').value)?+el('start').value:xs[0];
 el('start').replaceChildren(...xs.map(a=>new Option(hex(a),a)));el('start').value=x;
 chip('match',eq(f,g)?'Same full effect':'Different effects',!eq(f,g));
 el('output').hidden=el('trace').hidden=false;el('warning').hidden=true;el('warning').textContent='';
 ready=true;draw()
}
function diagram(){
 const m=words[0].length,W=Math.max(410,m*51+56),gap=(W-52)/m;
 let t='';
 words.forEach((w,j)=>{
  let y=36+j*66,c=j?'#9b3a24':'#02675d';
  const pts=path(x,w);
  t+='<path d="M26 '+y+'H'+(W-26)+'" stroke="#d6ded9" stroke-width="3"/><path d="M26 '+y+'h'+(gap*k)+'" stroke="'+c+'" stroke-width="3"/>';
  pts.forEach((v,i)=>{
   const z=26+i*gap;
   t+='<circle cx="'+z+'" cy="'+y+'" r="16" fill="'+(i<=k?c:'#e1e5e2')+'"/><text x="'+z+'" y="'+(y+5)+'" fill="'+(i<=k?'white':'#51595d')+'">'+hex(v)+'</text>';
   if(i)t+='<text x="'+(z-gap/2)+'" y="'+(y-10)+'" fill="'+(i<=k?c:'#586867')+'">'+hex(w[i-1])+'</text>'
  })
 });
 el('paths').innerHTML='<svg role="img" aria-label="'+words.map(w=>path(x,w).map(hex).join(' to ')).join(' and ')+'" style="min-width:'+W*.77+'px" viewBox="0 0 '+W+' 128" font-family="monospace" font-size="16" text-anchor="middle" font-weight="bold">'+t+'</svg>';
 el('paths').scrollLeft=Math.max(0,(26+k*gap)*el('paths').scrollWidth/W-el('paths').clientWidth*.8)
}
function draw(){
 group('models',strict?0:1);if(!ready)return;
 diagram();
 const u=words.map(w=>w.slice(0,k)),pair=u.map(w=>play(n,w,x,strict)),f=u.map(w=>effect(n,w));
 const same=pair[0].every((h,i)=>eq(h,pair[1][i])),full=eq(f[0],f[1]);
 chip('separate',same?'Same record':'Records differ',same);
 el('progress').textContent=k+' / '+words[0].length;
 el('less').disabled=!k;el('more').disabled=el('end').disabled=k===words[0].length;
 const [a,b]=pair.map(p=>p[+el('direction').value]);
 let html='<table class="links"><thead><tr><th>Actor</th><th>Route A</th><th>Route B</th><th>Parity A / B</th></tr></thead><tbody>';
 const cell=(h,i)=>'<td class="'+(h.every(z=>z>=h[i])?'lo':a[i]!==b[i]?'mark':'')+'">'+h[i]+'</td>';
 a.forEach((v,i)=>html+='<tr><td>'+hex(i+1)+'</td>'+cell(a,i)+cell(b,i)+'<td>'+(v&1n)+' / '+(b[i]&1n)+'</td></tr>');
 el('pairs').innerHTML=html+'</tbody></table>';
 const result=pair.map(p=>read(p[0],strict));
 el('dec').textContent=strict?'Reduced path':'Entire word';
 el('decode').textContent=result.map((r,i)=>(i?'B':'A')+'  '+(string(r.w)||'∅')).join('     ·     ');
 el('help').textContent=(+el('direction').value?'The decoder uses incoming links. ':'Green marks the smallest incoming link. ')+(strict?'The negative entry gives the last uncancelled actor, or the starting profile when it is −2.':'A zero gives the start. Otherwise the smallest incoming value names the last actor.');
 const ends=u.map(w=>hex(path(x,w).at(-1)));
 el('status').textContent='After '+k+' call'+(k===1?'':'s')+', the targets are '+ends.join(' and ')+'. '+(full?'These prefixes agree on all inputs.':'These prefixes have different full effects.');
 el('lesson').textContent=eq(u[0],u[1])?'These prefixes are identical. Change a letter or take another step.':!full?'The binary action already distinguishes these prefixes. Continue to compare the full words.':strict?(same?'Adjacent returns cancel. Every extension that undoes a forward hit on immediate repetition must merge these paths.':'The reduced paths differ. Even a strict reflection can preserve this distinction.'):'Both words have the same full effect. The directed links distinguish them. An inverse crossing removes a hit, while a second forward hit changes the record again.';
}
[...el('presets').children].forEach((b,i)=>b.onclick=()=>preset(presets[i]));
el('size').onchange=reload;el('start').onchange=()=>{x=+el('start').value;draw()};
el('w0').oninput=el('w1').oninput=reload;
el('less').onclick=()=>{k--;draw()};el('more').onclick=()=>{k++;draw()};el('end').onclick=()=>{k=words[0].length;draw()};
el('direction').onchange=draw;el('strict').onclick=()=>{strict=true;draw()};el('dir').onclick=()=>{strict=false;draw()};
const titles=['Same endpoint','Positive comparison','Distinct silent'];
function buttons(id,f){titles.forEach((s,i)=>{const b=document.createElement('button');b.textContent=s;b.onclick=()=>f(i);el(id).append(b)})}
const metrics=t=>t.map(([a,b])=>'<div><span class="small">'+a+'</span><b>'+fmt(b)+'</b></div>').join('');
let kind=0,etype=1;
function fibre(){
 const rank=Number(el('rank').value);
 el('ends').lastChild.hidden=rank===2;if(rank===2&&kind===2)kind=0;
 group('ends',kind);const r=data.filter(r=>r.n===rank)[kind];
 el('evidence').textContent='Rank '+rank+'   /   Target 1 → '+r.y;
 el('stats').innerHTML=metrics([['Histories',r.count],['Strict records',r.strict],['Unambiguous histories',r.unique],['Largest class',r.worst]]);
 el('price').textContent='With only the complete binary effect and duration, a fixed-length index needs '+r.bits+' bits for this fibre.';
 const l=Math.log1p(Math.max(...r.histogram.map(a=>a[1])));
 el('bars').innerHTML=r.histogram.map(([m,f])=>'<div class="bar mono"><span>'+fmt(m)+'</span><div><i style="width:'+100*Math.log1p(f)/l+'%;background:'+(m===1?'#03665e':'#ac4b30')+'"></i></div><span>'+fmt(f)+'</span></div>').join('');
 el('extra').textContent='Even given the strict record, '+fmt(r.worst)+' histories can remain compatible. Recovering the exact word then requires '+r.extra+' extra bits in a fixed-length offline index.'
}
buttons('ends',i=>{kind=i;fibre()});el('rank').onchange=fibre;
function pick(){return data.filter(r=>r.n===4)[etype]}
function precision(reset=false){
 group('kinds',etype);
 const r=pick(),mode=el('mode').value,t=r.mod[mode],w=r.witness[mode],need=t.length;
 if(reset)el('bits').value=need-1;
 const b=+el('bits').value,nums=Array.from({length:14},(_,i)=>r.count-(t[i]??r.count)),left=nums[b-1];
 el('bval').textContent=b;
 el('prec').innerHTML=metrics([['Distinct records',r.count-left],['Excess histories',left],['First exact precision',need+' bits'],['Links read',mode==='joint'?30:15]]);
 el('precprice').textContent='At '+b+' bits, the accessible record uses '+(mode==='joint'?30:15)*b+' raw bits. An offline index for the entire fibre needs '+r.bits+'.';
 const sx=i=>74+i*29.8,sy=d=>160-140*Math.log10(1+d)/6.2;
 let svg='';
 for(const j of [0,10,1000,1000000])svg+='<path d="M74 '+sy(j)+'H462" stroke="#d0dcd5"/><text x="65" y="'+(sy(j)+5)+'" font-size="13" text-anchor="end">'+fmt(j)+'</text>';
 svg+='<polyline fill="none" stroke="#07675d" stroke-width="3" points="'+nums.map((z,i)=>sx(i)+','+sy(z)).join(' ')+'"/>';
 nums.forEach((z,i)=>svg+='<circle cx="'+sx(i)+'" cy="'+sy(z)+'" r="'+(b===i+1?7:3.5)+'" fill="'+(b===i+1?'#a5391f':'#08675e')+'"/><text x="'+sx(i)+'" y="184" font-size="13" text-anchor="middle">'+(i+1)+'</text>');
 el('plot').innerHTML=svg;
 const [l,h]=w.map(a=>play(4,a,1,false)),mask=(1n<<BigInt(b))-1n;
 const merged=l.slice(0,mode==='joint'?2:1).every((u,j)=>u.every((v,i)=>((v^h[j][i])&mask)===0n));
 el('ca').textContent=string(w[0]);el('cb').textContent=string(w[1]);chip('coll',merged?'Still merged':'Separated',merged);
 el('proof').textContent='From 1 to '+r.y+', this pair agrees through '+(need-1)+' bits per link. The highlighted point shows the excess at your precision.';
 el('over').textContent='Precision is a real storage cost. These thresholds apply to this table, at eight calls with full actor span. Every fixed finite precision fails at some longer duration.'
}
buttons('kinds',i=>{etype=i;precision(true)});
el('mode').onchange=()=>precision(true);el('bits').oninput=()=>precision();
el('send').onclick=()=>{const w=pick().witness[el('mode').value];strict=false;preset([4,string(w[0]),string(w[1])]);tab(0);window.scrollTo(0,0)};
tab(0);preset(presets[0]);fibre();precision(true);

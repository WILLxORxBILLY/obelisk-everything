const RR=@routes@,CC=@centre@,MM=@restore@,AA=@access@;
const option=(v,t)=>'<option value="'+v+'">'+t+'</option>',sign=z=>z?'−':'+',to=id=>$(id).scrollIntoView();
set('layout',[...range(10).map(j=>270+j),...range(270)].map(j=>{let l=RR.layouts[j];return option(j,(l.special?'True axes · ':'Bank · ')+l.tag+' '+l.seed)}).join(''));
let receipt={endpoint:'Endpoint',counts:'Actor counts',refusal:'Attempted refusal',middle:'Cut 4',twoMiddle:'Cuts 2 and 6',first4:'First half',last4:'Last half',oddBag:'Odd grade bag',evenBag:'Even grade bag',gradeBag:'Successful grade bag',attemptBag:'Attempt grade bag',sign:'Formal sign',trace:'Full chronology'};
for(let k=1;k<8;k++)receipt['cut'+k]='Successful cut '+k;
set('obs',Object.entries(receipt).map(([k,t])=>option(k,t)).join(''));
let route='ABCDDABC',timer;
function pool(){
 let l=$('lang').value;return RR.words.filter(t=>l==='broad'||(l==='pair'?['ABCDDABC','ABCDDCBA'].includes(t.w):CC.words.includes(t.w)))
}
function gate(){
 let Q=pool(),l=$('lang').value,t=Q.find(x=>x.w===route)||Q[0],k=val('layout'),r=RR.layouts[k],o=$('obs').value;
 route=t.w;
 let key=({w,v,z})=>JSON.stringify(o.startsWith('cut')?v[+o.slice(3)]:({endpoint:0,counts:0,refusal:0,middle:v[4],twoMiddle:[v[2],v[6]],first4:w.slice(0,4),last4:w.slice(4),oddBag:v.filter((_,i)=>i%2).sort(),evenBag:v.slice(1).filter((_,i)=>i%2).sort(),gradeBag:v.slice(1).sort(),attemptBag:[...v.slice(1),v[4]].sort(),sign:z,trace:w})[o]);
 let subset=Q.filter(q=>key(q)===key(t)), n=subset.filter(q=>q.z).length, prof=RR.profiles[l][o].ops;
 set('bits',`<p>${subset.length-n} positive · ${n} negative · ${Math.ceil(Math.log2(subset.length))} more bits for exact history in this cell</p>`);
 set('hist',Q.map((q,j)=>`<button data-j="${j}" style="color:${q.z?red:teal};background:${q.w===route?'#ffe6b7':key(q)===key(t)?'#e5f1ed':'#fff'};opacity:${key(q)===key(t)?1:.46}">${sign(q.z)} ${q.w}</button> `).join(''));
 $('hist').querySelectorAll('button').forEach(b=>b.onclick=()=>{route=Q[b.dataset.j].w;gate()});
 set('gain',`${prof[0]} cell${prof[0]===1?"":"s"} · worst fibre ${prof[1]} · ${prof[2]} bits<br>Full-support rank gain for sign reuse &nbsp; ${prof[3]}`);
 let a=l==='pair'?null:AA[l][r.menu.join('')];
 set('policy',a?`Resident probes, adaptive / fixed &nbsp; ${a.sign.cost.join(' / ')} for sign, ${a.word.cost.join(' / ')} for history.`:'One calibrated read separates the pair at success 6.');
 let mask=MM.late[k]*t.z;
 set('signed',`Late discrepancy ${mask} · ${mask.toString(2).split('1').length-1} local flips<div class="grid" style="grid-template-columns:repeat(9,1fr)">${range(9).map(j=>'<span style="background:'+((mask>>j)&1?red:steel)+'">'+j+'</span>').join('')}</div>`);
 set('bank',`Installed · ${r.bank.join(' ')} &nbsp; / &nbsp; ${r.prep?'prepare by '+r.prep+' · ':''}target slot ${r.target} &nbsp; / &nbsp; ${r.writes} writes with setup and undo`);
 set('route',route.slice(0,4)+' · E · '+route.slice(4)+' &nbsp; '+sign(t.z));
 let grades=t.v.map(x=>r.h.reduce((a,b,i)=>a^(x>>i&1?b:0),r.z));grades.splice(5,0,grades[4]);
 let w=' '+route.slice(0,4)+'E'+route.slice(4),now=val('at');
 set('trace',table([['Try','Actor','Slot','Hit','Target'],...grades.map((v,i)=>{let j='ABCDE'.indexOf(w[i]);return [i,i?w[i]+' '+r.h[j]:'start',i?r.slots[j]:'–',i?(i===5?'refuse':'yes'):'–',v]})]));
 $('trace').querySelectorAll('tr')[now+1].className='hot';set('tick',now);
 set('live',`Grade ${grades[now]} · ${now===5?'E refused, no write':now?'after '+w[now]:'before test'}<br>H in order · ${r.h.join(' ')}`)
}
each('layout lang obs at',gate);click('flip',()=>{let q=pool();route=q[(q.findIndex(x=>x.w===route)+1)%q.length].w;gate()});
click('play',()=>{clearInterval(timer);$('at').value=0;gate();timer=setInterval(()=>{$('at').value=val('at')+1;gate();if(val('at')===9)clearInterval(timer)},580)});gate();
function phase(){
 let i=val('phase'),[r,x,h,s]=CC.phases[i];set('pos',i);
 set('lap',svg(CC.phases.map((v,j)=>`<rect x="${5+14*(j%32)}" y="${5+14*(j>>5)}" width="12" height="12" fill="${par(v[2])?red:teal}" ${j===i?'stroke="'+ink+'" stroke-width="3"':''} data-j="${j}"/>`).join('')+dot([11+14*(i%32),11+14*(i>>5)],3,'white'),235));
 set('word',`Raw rank ${r} · X6 = ${x} · raw sign ${s}<br>Phase taps ${[0,1,4,5].map(b=>x>>b&1).join(' ')} → ${CC.words[h]}<br>Four-slide sign ${sign(par(h))} · ${par(h)?'rust':'teal'}`)
}
$('lap').onclick=e=>{if(e.target.hasAttribute('data-j')){$('phase').value=e.target.dataset.j;phase()}};
each('phase',phase);phase();click('send',()=>{$('lang').value='distinct';route=CC.words[CC.phases[val('phase')][2]];gate();to('gate')});
set('space',CC.records.map((r,i)=>option(i,'Rank '+Math.log2(r.span.length)+' · '+r.span.join(' '))).join(''));
let UU;
function record(){
 let r=CC.records[val('space')],U=0,H=0;
 set('cells',table([['Cell','+','−','Mean'],...r.cells.map(([t,s],j)=>{U+=t*(1-(s/t)**2)/512;H+=t*g(s/t)/512;return [j,(t+s)/2,(t-s)/2,frac(s,t)]})]));
 UU=U*4/147;
 set('metrics',`<p>Active U = ${r.U} · C = ${fmt(H)} bit<br>r² = ${fmt(U)} · S = ${fmt(g(Math.sqrt(U)))} bit</p>`);
 set('cross',`With 269 positive and 17 negative flats at weight 512 · U = ${fmt(UU)} · d = 6/7 · shell residual ${fmt(3*(36/49+UU)**2-64*UU)} · ${r.U==='1'?'crossing retained':'crossing lost'}`)
}
function pick(t){$('space').value=CC.records.findIndex(r=>r.span.join(',')===t);record()}
click('one',()=>pick('0,1,2,3'));click('two',()=>pick('0,16,32,48'));click('both',()=>{$('space').value=66;record()});each('space',record);pick('0,1,2,3');
click('load',()=>{choose(6/7,UU*49/13);to('root')});
let rr;
function match(){
 let a=val('aa'),b=val('bb'),z=[a,b,-b,-a],q=[1,-1,-1,1],M=q.map(()=>[0,0,0,0]);
 set('xa',a);set('xb',b);
 for(let c of [-1,1]){
 let h=q.map(v=>v===c?128:0);
 z.forEach((x,i)=>{let k=64+q[i]*c*x;h.forEach((t,j)=>{let v=Math.min(t,k);M[i][j]+=v;h[j]-=v;k-=v})})}
 set('mats',table([['',...CC.paths],...M.map((r,i)=>[CC.paths[i],...r.map((n,j)=>'<b style="color:'+(q[i]===q[j]?teal:red)+'">'+n+'</b>')])]));
 function at(x){let r=1-(a*a+x*x)/8192,H=(g(a/64)+g(x/64))/2,S=g(Math.sqrt(r));return [H,S,S+H]}
 let [H,S,sum]=at(b);rr=1-(a*a+b*b)/8192;
 set('score',`r² = ${frac(8192-a*a-b*b,8192)} · S = ${fmt(S)} · C = ${fmt(H)}<br>S + C = ${sum.toFixed(10)} bits<br>Below real maximum by ${fmt((2*g(Math.SQRT1_2)-sum)*1e6)} microbits`);
 let p=(x,y)=>[245+x*3,242-174*y];
 set('curve',svg([0,.5,1,1.2].map(y=>txt([40,p(0,y)[1]+4],y,'end')+line(p(-64,y),p(64,y),light)).join('')+[-64,0,64].map(x=>txt([p(x,0)[0],264],x)).join('')+[teal,blue,ink].map((c,j)=>path(range(129).map(i=>p(i-64,at(i-64)[j])),c,2.5)).join('')+dot(p(b,sum),6),280))
}
for(let [k,t] of Object.entries({limit:[45,45],exact:[64,0],origin:[0,0],sure:[64,64]}))click(k,()=>{$('aa').value=t[0];$('bb').value=t[1];match()});
each('aa bb',match);match();click('fold',()=>{choose(0,rr);to('root')});
function clock(){
 let p=val('pp'),a=val('tt'),z=100-p,b=100-a;
 set('rp',p);set('ra',a);
 let rows=$('stamp').checked?[[p*a,0],[0,z*b],[p*b,0],[0,z*a]]:[[p*a,z*b],[p*b,z*a]];
 let H=0,U=0;
 for(let [x,y] of rows)if(x+y){H+=(x+y)*g((x-y)/(x+y))/10000;U+=4*x*y/(x+y)/10000}
 let d=Math.abs(2*p/100-1),r=Math.sqrt(d*d+U);
 set('timed','<div class="stats">'+stats([['U',fmt(U)],['r²',fmt(r*r)],['S',fmt(g(r))],['C',fmt(H)]])+'</div>');
 set('pairbill','Cell counts (+, −) &nbsp; '+rows.map(x=>'('+x.join(', ')+')').join(' &nbsp; ')+' · S + C = '+fmt(g(r)+H)+' bits')
}
each('pp tt stamp',clock);clock();
const WW=@witness@;
let paid=[];
function witness(which){
 let k=val('layout'),r=WW[k],bank=RR.layouts[k],o=r.outer,P=[[94,68],[366,68],[366,238],[94,238]],A=x=>range(4).filter(i=>x>>i&1);
 if(which)paid=which==='clear'?[]:r[which].map(([i,j])=>o.reduce((m,x,n)=>m|((x===i||x===j)<<n),0));
 set('wbank',`${bank.tag} seed ${bank.seed} · outside slots ${o.join(' ')} · minimum children for detection, location and all changes &nbsp; ${r.cost.join(' / ')}. Change layout in the gate panel.`);
 let s='';
 for(let e of r.edges.slice().sort((a,b)=>paid.includes(a)-paid.includes(b))){
   let [i,j]=A(e),active=paid.includes(e);
   if(j!==undefined)s+=line(P[i],P[j],active?teal:steel,active?5:2,active?1:.55).replace('<path',active?'<path':'<path stroke-dasharray="4 5"')
 }
 for(let i of range(4)){
   let yes=paid.includes(1<<i);s+=dot(P[i],29,yes?gold:steel)+dot(P[i],24,'white')+txt([P[i][0],P[i][1]+6],o[i])
 }
 set('wgraph',svg(s,307));
 set('checks',r.edges.map(e=>`<button aria-pressed="${paid.includes(e)}" data-e="${e}" style="margin:3px;background:${paid.includes(e)?'#d7eee3':'white'}">${A(e).map(i=>o[i]).join(' ⊕ ')}${A(e).length===1?' to H':''}</button>`).join(''));
 $('checks').querySelectorAll('button').forEach(b=>b.onclick=()=>{let e=+b.dataset.e;paid=paid.includes(e)?paid.filter(x=>x!==e):paid.concat([e]);witness()});
 let N=range(16).filter(x=>paid.every(e=>!par(x&e))),h=Math.log2(N.length),ok=N.every(x=>A(x).length!==1);
 set('targets',`${paid.length} children · ${h} hidden bits · ${N.length} vector${N.length===1?'':'s'} per fibre<br>Detect &nbsp; ${ok?'Yes':'No'} · Locate &nbsp; ${ok&&N.every(x=>A(x).length!==2)?'Yes':'No'} · Total parity &nbsp; ${N.every(x=>!par(x))?'Yes':'No'}<br>Sum of parity defects ≤ ${N.length-1}`)
}
for(let [i,v]of Object.entries({none:'clear',det:'detect',loc:'locate',allW:'recover'}))click(i,()=>witness(v));
$('layout').addEventListener('input',()=>witness('detect'));witness('detect');

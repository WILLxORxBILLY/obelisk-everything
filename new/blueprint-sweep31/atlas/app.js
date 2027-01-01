"use strict";
const $=id=>document.getElementById(id),fmt=x=>x.toLocaleString('en-US');
const wt=x=>x.toString(2).split('1').length-1;
const at=(x,i)=>(x>>i)&1;
const ones=(i,j)=>((1<<j)-1)<<i;
const total=p=>[...p.values()].reduce((s,v)=>s+v,0n);
const check=(ok,what)=>{if(!ok)throw Error(what)};
function extend(p,[a,w,m,b]){
 const q=new Map();
 for(const [x,c] of p)for(let j=0;j<=w;j++){
  const y=x^ones(a,j);
  if((y&m)===b)q.set(y,(q.get(y)||0n)+c);
 }
 return q;
}
function steps(seq,start){
 const all=[new Map([[start,1n]])];
 for(const op of seq)all.push(extend(all.at(-1),op));
 const last=all.at(-1),end=last.keys().next().value;
 let path=null;
 if(total(last)===1n){
  const words=[end],stops=[];
  for(let k=seq.length-1;k>=0;k--){
   const [a,w]=seq[k],choices=[];
   for(let j=0;j<=w;j++){
    const x=words[0]^ones(a,j);
    if(all[k].has(x))choices.push([j,x]);
   }
   check(choices.length===1,'predecessor not unique');
   stops.unshift(choices[0][0]);words.unshift(choices[0][1]);
  }
  path={words,stops};
 }
 return {all,end,path,last,count:total(last)};
}
function runGate(g,input,mode){
 const start=Number(input[0])<<g.p[0]|Number(input[1])<<g.p[1];
 const f=steps(g.f,start);
 check(f.count===1n,'forward multiplicity');
 const isReverse=mode==='r';
 const q=isReverse?steps(g.r,f.end):f;
 check(q.count===1n,'inverse multiplicity');
 if(isReverse)check(q.end===start&&q.path.stops.join()===[...f.path.stops].reverse().join(),'reverse');
 const pair=x=>g.p.map(j=>at(x,j)).join('');
 const frames=isReverse?[...g.frame].reverse():g.frame;
 const op=g[mode],raw=q.end,offset=frames.at(-1);
 const output=pair(raw^offset);
 return {...q,g,frames,op,raw,offset,output,inpair:pair(q.path.words[0]^frames[0])};
}
function alt(q,t,kind){
 const index=t-1;
 if(t===0||(kind==='stale'&&t===1))return null;
 let [l,w,m,b]=q.op[index];
 if((kind==='flip'||kind==='skip')&&m===0)return null;
 if(kind==='stale'){
  const z=q.op[index-1];
  m=z[2];b=z[3];
 }else if(kind==='flip')b^=m&(-m);
 else m=b=0;
 const z=q.op.slice();z[index]=[l,w,m,b];
 return steps(z,q.path.words[0]);
}
function drawGrid(data,active){
 const cs=data.sites.map(([x,y])=>[x+y,4*(x-y)]);
 const actions=cs.map(([i,t])=>[t+3,[0,0,1<<i,0]]);
 const selected=data.edges.filter((edge,j)=>active>>j&1);
 for(let [a,b] of selected){
  let [i,t]=cs[a],[j,u]=cs[b];
  for(let k=0;k<8;k++)actions.push([(t+u)/2,[Math.min(i,j),2,0,0]]);
 }
 actions.sort((a,b)=>a[0]-b[0]);
 const q=steps(actions.map(x=>x[1]),0);
 let sets=0;
 for(let i=0;i<64;i++)if(selected.every(([a,b])=>!(at(i,a)&&at(i,b))))sets++;
 const recovered=Number(64n*q.count%6561n);
 check(q.count%2n===1n&&sets===recovered,'grid reduction');
 return {sets,count:q.count,links:selected.length,n:actions.length};
}
function meet(data,a,b,c){
 const d=data.meet;
 let p=new Map([[0,1n]]),peak=1;
 for(let [idx,op] of d.s.entries()){
  if(idx===d.j&&c)op=d.alt;
  if(idx<=1){
   let [l,w,m,r]=op;op=[l,w,m|(1<<l),r|((idx?b:a)<<l)];
  }
  p=extend(p,op);peak=Math.max(peak,p.size);
 }
 const tests=[[a,c],[b,c],[1^a^c,b^c]];
 const count=total(p);
 check(count===BigInt(tests.every(([x,y])=>x>=y))&&count===BigInt(c===(a&b)),'AND');
 return {count,peak,tests};
}
function page(){
 let baseline;
 const put=(id,z)=>$(id).textContent=z;
 const add=(id,z)=>$(id).innerHTML=z;
 function apply(){
  const g=packet.g[$('kind').value+$('direction').value];
  baseline=runGate(g,$('input').value,$('mode').value);
  const q=baseline;
  const cost=q.op.reduce((a,x)=>a*BigInt(x[1]+1),1n);
  $('stroke').max=q.op.length;
  put('cost',g.n+' sites · data at '+g.p.join(' and ')+' · '+q.op.length+' draws · '+q.op.reduce((s,x)=>s+wt(x[2]),0)+' tap bits · '+fmt(cost)+' stop tuples');
  update();
 }
 function update(){
  const q=baseline,g=q.g,t=Number($('stroke').value),N=q.op.length;
  const l=q.path.words[t],s=q.path.stops[t-1]??0;
  const [a,w,m,b]=q.op[t-1]||[0,0,0,0];
  const fresh=ones(a,s);
  const v=q.all[t],frames=q.frames,prev=q.path.words[Math.max(0,t-1)];
  let title='Entrance',moved=0;
  const labs=['Move together','Dock','Controlled addition','Undock','Separate'];
  for(let [j,size] of g.parts.entries()){
   if(t>moved&&t<=moved+size)title=labs[j];
   moved+=size;
  }
  put('phase',t+' / '+N+'  ·  '+title);
  put('strokeText',t?('Interval ['+a+', '+(a+w)+')   ·   stop '+s+'   ·   '+wt(m)+(wt(m)===1?' tap bit':' tap bits')):'Prepared raw word');
  $('prev').disabled=t===0;$('next').disabled=t===N;
  const stats=[['Input → output',q.inpair+' → '+q.output],['Draws completed',t],['Surviving histories',fmt(total(v))],['Distinct raw words',v.size]];
  add('stats',stats.map(([k,n])=>'<div><span>'+k+'</span><b>'+n+'</b></div>').join(''));
  const bits=$('bits');bits.classList.toggle('wide',g.n>8);bits.style.gridTemplateColumns='auto repeat('+g.n+',minmax(0,1fr))';
  let body='';
  function row(name,f){
   body+='<span>'+name+'</span>';
   for(let i=0;i<g.n;i++){
    const [u,cl]=f(i);
    body+='<i class="'+cl+'">'+u+'</i>';
   }
  }
  row('Site',i=>[i,'site'+(g.p.includes(i)?' port':'')]);
  row('Before',i=>[at(prev,i),'']);
  row('Flip',i=>[at(fresh,i),at(fresh,i)?'flip':i>=a&&i<a+w?'active':'off']);
  row('After',i=>[at(l,i),'']);
  row('Taps',i=>[at(m,i)?at(b,i):'·',at(m,i)?'tap':'off']);
  row('Frame',i=>[at(frames[t],i),'frame']);
  row('XOR',i=>[at(l^frames[t],i),t===N&&g.p.includes(i)?'flip':'']);
  bits.innerHTML=body;
  put('pathNote','Raw word '+l+' ⊕ frame '+frames[t]+' = '+(l^frames[t])+'. '+(t&&t<N?'The frame tracks known corrections at this stage. The data sites are read at the endpoints.':'Outlined sites are the data positions.'));
  put('sequence',q.path.stops.join(' · '));
  let largest=Number(q.all.reduce((a,p)=>a>total(p)?a:total(p),0n));
  add('counts',q.all.slice(1).map((p,i)=>{
    const tag='Draw '+(i+1)+', '+total(p)+' histories on '+p.size+' words';
    return '<button data-i="'+(i+1)+'" title="'+tag+'" aria-label="'+tag+'" class="'+(i+1===t?'here':'')+'"><i style="height:'+118*Number(total(p))/largest+'px"></i><i style="height:'+118*p.size/largest+'px"></i><span>'+(i+1)+'</span></button>';
  }).join(''));
  put('countsText','Peak '+largest+' histories. '+(t?('At this step '+fmt(total(q.all[t-1])*BigInt(w+1)-total(v))+' extensions fail the taps. '):'')+'Pick a bar to inspect its step.');
  const z=alt(q,t,$('fault').value);
  if(!z)put('broken','No applicable change here. Choose a later stroke with a tap.');
  else{
   const outcome=z.count===0n?'Empty':z.count===1n&&z.end===q.end?'Same terminal':z.count===1n?'Wrong terminal':'Multiple histories';
   add('broken','<b>'+outcome+'</b><br>'+fmt(z.count)+(z.count===1n?' final history on ':' final histories on ')+z.last.size+(z.last.size===1?' raw word.':' raw words.')+(z.count===1n&&z.end===q.end?(z.path.stops.join()===q.path.stops.join()?' Same full stop sequence.':' Stop sequence changed.'):''));
  }
  add('answer','<strong>Final read</strong> &nbsp; '+q.raw+' ⊕ '+q.offset+' = '+(q.raw^q.offset)+'. The data sites read <b>'+q.output+'</b>. '+($('mode').value==='r'?'The inverse used fresh draws. Its stop sequence agrees with the reversed witness.':'Switch to Reverse to test recovery without supplying the previous stops.'));
 }
 function step(k){$('stroke').value=k;update()}
 ['input','direction','mode','kind'].forEach(id=>$(id).onchange=apply);
 $('stroke').oninput=update;$('fault').onchange=update;
 $('prev').onclick=()=>step(+$('stroke').value-1);$('next').onclick=()=>step(+$('stroke').value+1);
 $('first').onclick=()=>step(0);$('end').onclick=()=>step(baseline.op.length);
 $('counts').onclick=e=>{const b=e.target.closest('button');if(b)step(+b.dataset.i)};
 apply();
 let active=127;
 function grid(){
  const Q=drawGrid(packet,active);
  let h='';
  packet.sites.forEach(([i,j],k)=>h+='<b style="grid-area:'+(2*j+1)+' / '+(2*i+1)+'">'+k+'</b>');
  packet.edges.forEach(([a,b],k)=>{
   const [x,y]=packet.sites[a],[u,v]=packet.sites[b],vert=x===u;
   h+='<button style="grid-area:'+(y+v+1)+' / '+(x+u+1)+'" class="'+(vert?'vertical':'')+'" aria-label="Toggle link '+a+' to '+b+'" aria-pressed="'+!!at(active,k)+'" data-id="'+k+'">'+(at(active,k)?vert?'│':'─':'+')+'</button>';
  });
  add('mesh',h);put('sequence2',Q.links+' links · '+(Q.n-6)+' fresh draws · 6 zero taps. The rotated coordinates assign each vertex (x,y) to site x+y and center time 4(x−y).');
  put('raw',fmt(Q.count));put('compare','Support yes · Parity odd · '+Q.sets+' independent sets');
  put('digit','64 × count mod 6,561 = '+Q.sets+'. Verified against all 64 vertex subsets.');
 }
 $('mesh').onclick=e=>{if(e.target.dataset.id!=null){active^=1<<Number(e.target.dataset.id);grid()}};
 $('empty').onclick=()=>{active=0;grid()};$('full').onclick=()=>{active=127;grid()};grid();
 let abc=[1,1,0];
 function gate(){
  const z=meet(packet,...abc);
  ['a','b','c'].forEach((id,i)=>{put(id,['Input A','Input B','Propose C'][i]+' = '+abc[i]);$(id).setAttribute('aria-pressed',abc[i]?'true':'false')});
  add('tests',z.tests.map(([x,y],j)=>'<div class="'+(x>=y?'ok':'no')+'"><strong>'+['A ≥ C','B ≥ C','1 ⊕ A ⊕ C ≥ B ⊕ C'][j]+'</strong><b>'+x+' ≥ '+y+'</b>'+(x>=y?'Pass':'Fail')+'</div>').join(''));
  put('gateout',(z.count?'One surviving history. All 26 sites return to zero.':'No compatible history.')+' Peak '+z.peak+' distinct raw words for this input.');
  const c=packet.meet.stats;put('gatecost',c.cells+' sites · '+fmt(c.draw4)+' fresh width-four draws · '+fmt(c.taps+2)+' tap bits including two added data pins. The output is tested before the final clearing sequence.');
 }
 ['a','b','c'].forEach((id,i)=>$(id).onclick=()=>{abc[i]^=1;gate()});gate();
}
if(typeof window!=='undefined')page();
if(typeof module!=='undefined')module.exports={runGate,alt,drawGrid,meet,total};

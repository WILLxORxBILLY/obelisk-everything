const $=id=>document.getElementById(id)
let o=defaults(order[0])
const actions=new Map()
function btn(id,t,f,active=null,css=''){
 actions.set(id,f)
 return '<button id="'+id+'" class="'+css+'"'+(active===null?'':' aria-pressed="'+!!active+'"')+'>'+esc(t)+'</button>'
}
const row=(...x)=>'<div class="row">'+x.join('')+'</div>'
function choose(id,t,set,v,f,c=k=>k){
 actions.set(id,f)
 return '<label>'+esc(t)+'<select id="'+id+'">'+map(set,k=>'<option value="'+k+'"'+(k===v?' selected':'')+'>'+esc(c(k))+'</option>')+'</select></label>'
}
const hist=i=>i+'   ·   '+word(i)
const control=(...x)=>x.join('')
function pairPick(a,b){o.left=a;o.right=b}
function showTransfer(a){
 const p=runCircuit(...o.live,a<0?null:a)
 if(!p){o.event=(a<0?'Pop':alphabet[a])+' denied';return}
 o.live=p.slice(0,2)
 o.event=(a<0?'Pop ':'Offer ')+alphabet[p[2]]+(p[2]===4?'   ·   committed miss':'   ·   hit')
}
function controls(){
 switch(o.tab){
 case 0:{
  const others=i=>byG[R[i].g].filter(v=>v!==i)
  const merged=pairs.find(([a,b])=>R[a].q===R[b].q)
  const sample=(k,s,[x,y])=>btn('ex'+k,s,()=>pairPick(x,y),x===o.left&&y===o.right)
  return row(choose('left','First',ix,o.left,i=>pairPick(i,others(i)[0]),hist),
    choose('right','Same grade',others(o.left),o.right,i=>o.right=i,hist))+
   row(sample(0,'Six offers',deep),sample(4,'First collision',[id(''),id('AA')]),sample(1,'Stationary E',[id('ABCD'),id('ABCDE')]),sample(2,'Same future',merged),
   sample(3,'Opposite signs',[id('ABCDEDABC'),id('ABCDEDCBA')]))
 }
 case 1:{
  const t=requirements[o.target],w=t.all.find(x=>!(x.m&o.probe))||t.all.find(x=>wt(x.m&o.probe)===1)
  const maskName=m=>'Omit '+nums(9).filter(k=>!bit(m,k)).join(' and ')
  return row('Retain',map(nums(9),k=>btn('p'+k,k,()=>o.probe^=1<<k,bit(o.probe,k),'num')),btn('zero','None',()=>o.probe=0),btn('every','All',()=>o.probe=511))+
   row(choose('purpose','Target',[2,0,1],o.target,v=>{o.target=v;o.probe=requirements[v].opts[0]},t=>['Signed future','Prefix for rollback','Legality only'][t]),
    choose('optimum','Optimal sets',[-1,...t.opts],t.opts.includes(o.probe)?o.probe:-1,v=>{if(v>=0)o.probe=v},v=>v<0?'Custom':maskName(v)),
    btn('inspect','Inspect pair',()=>{o=defaults(0);pairPick(w.i,w.j)}))
 }
 case 2:if(o.slots)return row(choose('outer','Left',ix,o.context,v=>o.context=v,hist),
    choose('fa','First',A,o.f,v=>o.f=v,k=>alphabet[k]),
    choose('fb','Second',A,o.g,v=>o.g=v,k=>alphabet[k]),
    choose('post','Right',[-1,...A],o.r,v=>o.r=v,k=>alphabet[k]||'ε'),
    btn('closureOnly','← Closure rounds',()=>o.slots=false))
   return row('Horizon',btn('compose','Both slots',()=>o.slots=true),map(nums(W.length),k=>btn('h'+k,k,()=>o.horizon=k,o.horizon===k,'num')),btn('witness','Inspect split →',()=>{const pair=splitAt(o.horizon);o=defaults(0);pairPick(...pair)}))
 case 3:return row(choose('sign','Prefix',ix,o.sign,v=>o.sign=v,hist),
  btn('flip','Opposite parity in this class',()=>{const v=slices[legalID[o.sign]].find(k=>parity(k)!==parity(o.sign));if(v!==undefined)o.sign=v}),
  btn('nextsplit','Next split class',()=>{o.sign=both.find(s=>legalID[s[0]]>legalID[o.sign])?.[0]??both[0][0]}))
 case 4:{
  const [g,c]=o.live,set=(v,t)=>{o.live=v;o.event=t}
  return row(choose('g','Grade',G,g,v=>set([v,0],'Grade selected')),
   choose('c','Code',nums(byG[g].length),c,v=>set([g,v],'Code selected')),
   btn('net',o.circuit?'Show intervals':'Run circuit',()=>o.circuit=!o.circuit,o.circuit),btn('begin','Root',()=>set(root,'At root')),btn('preE','Before E',()=>set(key(id('ABCD')),'Before E')),btn('terminal','Negative return',()=>set(key(id('ABCDEDABC')),'Ready to pop')))+
   row('Offer',map(A,a=>btn('send'+a,alphabet[a],()=>showTransfer(a),null,'num')),btn('pop','Pop without a label',()=>showTransfer(-1)))
 }
 case 5:return row(choose('open','Prefix',ix,o.open,v=>o.open=v,hist),btn('choice','Choice',()=>o.open=0),btn('forced','E alone',()=>o.open=id('ABCD')),btn('none','Terminal',()=>o.open=term[0]),btn('test','Try requests →',()=>{const k=key(o.open);o=defaults(4);o.live=k}))
 case 7:return row(choose("roster","Roster",[0,1],o.roster==="E"?0:1,i=>o.roster="EU"[i],i=>"EU"[i]),map(nums(8),i=>btn("turn"+i,i===0?"Start":i===1?"J":i===2?"Silent":"T"+(i-2),()=>o.timing=i,o.timing===i)))+
   row(choose("layout","Calibration test",nums(inst.layouts.length),o.layout,i=>o.layout=i,i=>i===layout?"Installed "+i:"Alternative "+i),
       ...["Fixed","Adaptive"].map((s,k)=>btn("mode"+k,s,()=>o.mode=k,o.mode===k)))
 case 6:return row(choose('fault','Completed word',term,o.fault,v=>o.fault=v,hist),
   ...[0,1].map(u=>btn('u'+u,'Entry '+(u?'−':'+'),()=>o.u=u,o.u===u)))
 }
}
function paint(){
 let focus=document.activeElement?.id
 actions.clear()
 $('tabs').innerHTML=map(order,i=>btn('view'+i,tabs[i],()=>o=defaults(i),i===o.tab))
 for(const [i,b] of [...$('tabs').children].entries())b.innerHTML='<b>0'+(i+1)+'</b>'+b.innerHTML
 const f=render[o.tab](o)
 $('title').textContent=f.title;$('sub').textContent=f.sub
 $('controls').innerHTML=controls()
 $('fig').innerHTML=f.first+f.second
 $('message').textContent=f.cap;$('note').textContent=f.note
 $('step').textContent=(order.indexOf(o.tab)+1)+' / '+tabs.length
 $('next').textContent=order.indexOf(o.tab)+1===tabs.length?'First view':'Next →'
 if(o.tab===3)$('flip').disabled=!slices[legalID[o.sign]].some(k=>parity(k)!==parity(o.sign))
 if(focus&&$(focus))$(focus).focus({preventScroll:true})
}
document.addEventListener('click',e=>{
 const b=e.target.closest('button')
 if(!b)return
 const tab=o.tab
 if(b.id==='next')o=defaults(order[(order.indexOf(o.tab)+1)%tabs.length])
 else if(b.id==='reset')o=defaults(o.tab)
 else if(actions.has(b.id))actions.get(b.id)()
 paint()
 if(tab!==o.tab)window.scrollTo(0,0)
})
document.addEventListener('change',e=>{
 const s=e.target;if(s.tagName==='SELECT'&&actions.has(s.id)){actions.get(s.id)(Number(s.value));paint()}
})
paint()


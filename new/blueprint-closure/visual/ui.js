'use strict'
let o=state(), tab=0, handlers={}
const by=id=>document.getElementById(id), row=(...v)=>'<div class="r">'+v.join('')+'</div>',
 btn=(id,label,cb,pressed,disabled=false)=>{
  handlers[id]=cb
  return `<button id="${id}" ${pressed==null?'':'aria-pressed="'+!!pressed+'"'} ${disabled?'disabled':''}>${label}</button>`
 },
 pick=(id,label,name,options,cb=null)=>{
  handlers[id]=e=>{o[name]=typeof o[name]==='string'?e:+e;if(cb)cb()}
  return `<label>${label}<select id="${id}">${Object.entries(options).map(([i,l])=>'<option value="'+i+'" '+(i==o[name]?'selected':'')+'>'+l+'</option>').join('')}</select></label>`
 },
 val=(from,to)=>Object.fromEntries(Array.from({length:to-from+1},(_,i)=>[i+from,i+from])),
 chart=()=>pick('c','Joint bank','c',['Silent · 0000','Graded · 1111']),
 word=(which,t)=>row('<b>Word '+t+'</b>', '<code>'+ (o[which]||'∅')+'</code>',
  ...['U','V'].map(l=>btn(which+l,'+ '+l,()=>o[which]+=l,null,o[which].length>=8)),
  btn(which+'undo','Undo',()=>o[which]=o[which].slice(0,-1),null,!o[which]),
  btn(which+'clear','Clear',()=>o[which]='',null,!o[which]))
function controls(){
  const v=origin(o).pairs[o.chart];
  switch(tab){
    case 0:return row(pick('dimension','Rank','dimension',{6:6,8:8},()=>o.chart=Math.min(o.chart,3)),pick('chart','Parents','chart',chartNames.slice(0,origin(o).pairs.length)),btn('rev','Reverse P and Q',()=>o.rev=!o.rev,o.rev),btn('use','Inspect chart →',()=>{o.m=v.m;o.signs=0;tab=1},null,v.rank!==4))
    case 1:return row(pick('m','Pattern','m',Array.from({length:16},(_,i)=>digits(i))),
      ...basis.map((k,i)=>btn('bit'+i,k+' '+bit(o.m,i),()=>o.m^=1<<i,bit(o.m,i))),
      btn('compose','Compare words →',()=>{o.c=+!!o.m;tab=2},null,o.m!==15&&o.m!==0))+
      row('<b>Parent signs</b>',...names.map((k,i)=>btn('sign'+i,glyph(bit(o.signs,i))+k,()=>o.signs^=1<<i,bit(o.signs,i))))
    case 2:return row(chart(),btn('reverse','B = reverse A',()=>o.b=[...o.a].reverse().join('')),btn('commutator','UVUV vs ∅',()=>{o.a='UVUV';o.b=''}),btn('compare','Cut these words →',()=>tab=3))+word('a','A')+word('b','B')
    case 3:return row(chart(),btn('edit','Edit words',()=>tab=2),pick('cut','Cut after','cut',val(0,Math.max(o.a.length,o.b.length))))+
      row(pick('flip','Hidden δ','flip',[0,1,2,3].map(pair)),pick('fix','Evidence','fix',['None','U flip','V flip','Both flips','Joint parity']))
    case 4:return row(pick('event','Event','scenario',situations),pick('at','At','step',val(1,5)),
       pick('quota','Quota','quota',val(0,5)),btn('live','Fresh visit',()=>o.live=!o.live,o.live))
    case 5:return row(pick('r','Rank','r',{6:6,8:8}),pick('metric','Compare','metric',metrics))
    default:return row(pick('step','Inspect','proof',steps.map(([s],i)=>i+1+' · '+s)))
  }
}
function show(i,focus){
 tab=i;handlers={};o.cut=Math.min(o.cut,Math.max(o.a.length,o.b.length));
 by('menu').innerHTML=tabs.map((t,i)=>btn('tab'+i,'<small>0'+(i+1)+'</small>'+t,()=>tab=i,tab===i)).join('')
 by('title').textContent=titles[tab];by('sub').textContent=subs[tab];by('note').textContent=notes[tab]
 by('controls').innerHTML=controls()
 const [a,b,statement]=draw[tab](o)
 by('verdict').textContent=statement
 by('fig').innerHTML=svg(a,titles[tab]+' · Inputs')+svg(b,titles[tab]+' · Result')
 by('next').textContent=tab===6?'First plate ↺':'Next plate →'
 if(focus&&by(focus))by(focus).focus({preventScroll:true})
}
function invoke(e){
 let id=e.target.closest('select,button')?.id
 if(!id||!handlers[id]||((e.type==='change')!==(by(id).nodeName==='SELECT')))return
 handlers[id](by(id).value);show(tab,id)
}
document.addEventListener('click',invoke);document.addEventListener('change',invoke)
by('reset').onclick=()=>{o=state();show(tab)}
by('next').onclick=()=>{show((tab+1)%tabs.length);window.scrollTo(0,0)}
show(0)

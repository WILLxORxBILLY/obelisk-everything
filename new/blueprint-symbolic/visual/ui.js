
let o=base(0),events=[];
const $=id=>document.getElementById(id);
function paint(){
 events=[];
 const put=(id,s)=>$(id).innerHTML=s;
 function button(id,t,fn,lit=false){
  events.push(()=>$(id).onclick=()=>{fn();paint()});
  return '<button id="'+id+'" aria-pressed="'+lit+'">'+esc(t)+'</button>'
 }
 function choose(id,t,v,values,fn){
  events.push(()=>$(id).onchange=e=>{fn(e.target.value);paint()});
  return '<label>'+esc(t)+' <select id="'+id+'">'+map(values,k=>'<option '+(v==k?'selected':'')+' value="'+esc(k)+'">'+esc(k||k===0?k:'empty')+'</option>')+'</select></label>'
 }
 const pick=(id,t,v,values)=>choose(id,t,v,values,x=>o[id]=Number(x));
 const group=(...x)=>'<div class="row">'+x.join('')+'</div>';
 put('tabs',map(tabs,(t,i)=>button('tab'+i,'0'+(i+1)+'  '+t,()=>o=base(i),o.i===i)));
 let controls='';
 switch(o.i){
 case 0:
  controls=group(button('e','Bank E',()=>o.u=0,!o.u),button('u','Bank U',()=>o.u=1,!!o.u),
   ...seq(8).map(k=>button('k'+k,['Start','Open','Silent'][k]||'T'+(k-1),()=>o.k=k,o.k===k)));break;
 case 1:
  controls=group(choose('w','Before',o.w,['','AAC','AACBEB','CDDC','CDDCE','ABCD','ABCDE','CBAA','CBAAE'],w=>o.w=w),
   ...[...alphabet].map(a=>button('a'+a,'Offer '+a,()=>o.a=a,o.a===a)),
   button('dead','Collision',()=>o=base(1)),button('live','Live twin',()=>Object.assign(o,{w:'CDDC',a:'E'})));break;
 case 2:{
  o.m=Math.min(o.m,o.n);
  const d=exactComplete(o.n,o.m),[p,q]=d.pair;
  controls=group(pick('n','Actors',o.n,[1,2,3,4,5,6,8,10,12,16,20,24,32,40,48,56,64]),pick('m','Positive',o.m,seq(o.n+1)),
   button('big','64 actors',()=>Object.assign(o,{n:64,m:32})))+
   '<details><summary>Full decimal counts</summary><p>All &nbsp; '+(p+q)+'</p><p>Even &nbsp; '+p+'</p><p>Odd &nbsp; '+q+'</p></details>';break;
 }
 case 3:
  controls=group(...['AACB','CBAA','ABCD','ABCDEDABC','ABCDEDCBA',''].map((w,i)=>button('ex'+i,w||'Root',()=>Object.assign(o,{s:input(w),msg:''}))))+
   group(choose('rank','Local rank',o.s.r,seq(Number(ways(o.s))),r=>{o.s.r=BigInt(r);o.msg=''}),
    ...[...alphabet].map(a=>button('p'+a,a,()=>{
     const t=push(o.s,a);
     if(t){o.s=t;o.msg=a==='E'?'E committed with no grade change':'Paid '+a}
     else o.msg=a+' denied, retained key unchanged'
    })),button('pop','Pop without a letter',()=>{
     const z=undo(o.s);if(z){o.s=z[1];o.msg='Popped '+z[0]}else o.msg='Root reached'
    }));break;
 case 4:{
  controls=group(...['Left','Right','Candidate'].map((t,i)=>{let k='xyz'[i];return '<label>'+t+'<input id="'+k+'" size="8" maxlength="9" value="'+o[k]+'"></label>'}),
   button('test','Compare',()=>{for(const k of 'xyz')o[k]=clean($(k).value)}));
  controls+=group(...[['Equivalent','AA','CB','CBAA'],['Sign','CB','AA','ABCA'],['Domain','AB','','BA'],['Histogram','A','','AA'],['Both fail','AA','CC','EEE']].map(([t,x,y,z],i)=>button('pair'+i,t,()=>Object.assign(o,{x,y,z}))));
  controls+='<small>A to E, up to nine letters per field. Empty means identity. Compare discards all other characters.</small>';break
 }
 case 5:{
  o.m=Math.min(o.m,sum(o.Q));
  let v=[1,2,3,4,5,6,7,8,16,1000,1000000,1000000000];
  controls=group(...o.Q.map((q,i)=>choose('q'+i,alphabet[i],q,v,r=>o.Q[i]=+r)))+group(
   choose('f','Fragment',o.x,['','A','AA','AB','AACC','ABC','EA','B','E','ABCD','BE','BEA'],x=>o.x=x),
   pick('m','E cut',o.m,[...new Set([...seq(Math.min(17,sum(o.Q)+1)),Math.floor(sum(o.Q)/2),sum(o.Q),o.m])].sort((a,b)=>a-b)),
   button('huge','Billion quotas',()=>Object.assign(o,{Q:[1e9,1e9,1e9,1e9],m:2e9,x:'EA'}))
  );break
 }
 case 6:
  controls=group(pick('m','E cut',o.m,seq(25)),...seq(4).map(i=>button('b'+i,'Pair '+(i+1)+'  +'+(2*i+3),()=>o.subset^=1<<i,!!(o.subset>>i&1))),
    button('impossible','Unreachable cut',()=>o.m=6));break;
 case 7:
  controls=group(pick('n','Largest bank',o.n,[4,6,8,12,16,20,24,32,40,48,56,64,80,96]),'Exact cell and work counts are recomputed on this device.');break
 }
 const page=draw(o);
 put('controls',controls);put('title',page.title);put('sub',page.sub);put('fig',page.first+page.second);put('message',page.cap);put('note',page.note);put('step',(o.i+1)+' / 8');
 for(const f of events)f();
 $('reset').onclick=()=>{o=base(o.i);paint()};
 $('next').onclick=()=>{o=base((o.i+1)%8);paint()};
 $('next').textContent=o.i===7?'First view ↺':'Next →';
 for(let k of document.querySelectorAll('input'))k.onkeydown=e=>{if(e.key==='Enter')$('test').click()}
}
paint();


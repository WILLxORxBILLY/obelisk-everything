const cells=seq(6,i=>seq(6-i,k=>[i,i+k])).flat(),slot=(i,j)=>6*i-i*(i-1)/2+j-i;
const plan=[3,2,3,2].flatMap((n,t)=>seq(n,j=>[t+1,j+1]));
function tick(T){
 const out=seq(21,()=>0);
 const put=(i,j,m)=>out[slot(Math.min(i,j),Math.max(i,j))]+=m;
 cells.forEach(([i,j],k)=>{
   for(const s of [-1,1]){
     put(Math.min(5,Math.max(0,i+s)),j,T[k]);
     put(i,Math.min(5,Math.max(0,j+s)),T[k]);
   }
 });
 return out;
}
function prepare(p){return cells.map(([i,j])=>(p==='I'?i===1&&j===2||i===2&&j===3:i===1&&j===3||i===2&&j===2)?12:0)}
const tap=(T,k)=>sum(T.map((m,i)=>cells[i][1]<k?m:0));
function transmit(x,t,k,priv,enabled){
 const r=[1,priv?2:8,4][k-1];
 const pulses=seq(5+2*t,j=>{
  const a=enabled?bit(x,j)?3:12:0;
  const mid=turn(a,r),v=B(16,mid^r),back=turn(a,mid);
  test(back===r&&enabled===(mid!==r),'Pulse or return');
  return {a,r,mid,back,v};
 });
 const result=sum(pulses.map(({v},j)=>v<<j));
 test(result===(enabled?x:0),'Transmission');
 return {pulses,result:enabled?result:null};
}
function process(prep,frame,priv,s,route,issue){
 const auth=active(frame,s,route),tables=[prepare(prep)],windows=[];
 let go=0;
 for(let t=1;t<=4;t++){
  if(t>1&&!issue)break;
  const enabled=!!(t===1?auth.ok:go);
  tables.push(enabled?tick(tables[t-1]):null);
  for(let k=1;k<=(t%2?3:2);k++){
    const x=enabled?tap(tables[t],k):0;
    windows.push({t,k,...transmit(x,t,k,priv,enabled)});
  }
  if(t===1&&auth.ok){
    const received=B(32,windows[1].pulses[0].r);
    test(priv===received,'private reply');
    go=+(windows[1].result!==0)^auth.u^received;
  }
 }
 return {auth,tables,windows,go,phase:!auth.ok?0:go&&issue?4:1};
}
let cursor=3;
function feedback(){
 const args=[val('prep'),val('machine'),+val('priv'),+val('hold'),val('service')];
 const all=[process(...args,false),process(...args,true)],issue=val('issue')==='run';
 const {auth,windows,tables,go,phase}=all[+issue];
 $('swap').textContent=issue?'Stop at prefix':'Issue suffix';
 put('flags',metrics([['Admission',auth.ok?'Pass':'Refuse'],['Tick 1 · cut 2',windows[1].result??'—'],['Go bit',go],['Ticks executed',phase,true]]));
 const reason=!auth.ok?'The guarded reader refuses the request. No data were delivered.':!issue?'The prefix ends with go = '+go+'. There is no command to advance the mass or take another reading.':go?'Three issued updates execute. Their seven additional readings complete the four-tick history.':'The suffix is present. Its gates suppress the three updates and seven sample deliveries.';
 note('activation',reason+(args[4]==='split'?' The intended label masks a copy, so acceptance is spurious.':''),args[4]==='split'||!auth.ok?'amber':issue&&go?'good':'');
 let grid='<span>Tap</span>'+seq(4,t=>'<span>Tick '+(t+1)+'</span>').join('');
 for(let k=1;k<=3;k++){
  grid+='<span>Cut '+k+'</span>';
  for(let t=1;t<=4;t++){
   const j=plan.findIndex(([a,b])=>a===t&&b===k);
   if(j<0){grid+='<span>—</span>';continue}
   const a=windows[j];
   grid+='<button data-window="'+j+'" aria-pressed="'+(j===cursor)+'">'+(!a?'Absent':a.result===null?'Gated':a.result+'<small>of '+24*4**t+'</small>')+'</button>';
  }
 }
 put('schedule',grid);
 const [t,k]=plan[cursor],win=windows[cursor],reached=!!tables[t],age=Math.min(t,phase),T=tables[age];
 note('mathInfo','Tick '+t+' · cut '+k+'　'+(!win?'No opportunities were issued for this reading.':!reached?'All '+win.pulses.length+' bit turns are gated off. The mass stays at the last committed tick.':'Received '+win.result+' / '+24*4**t+' from '+win.pulses.length+' effective bit turns.'),reached?'good':'');
 put('massHead','Mass at tick '+age);
 let tri='<span class="ax">i / j</span>'+seq(6,j=>'<span class="ax">'+j+'</span>').join('');
 for(let i=0;i<6;i++){
   tri+='<span class="ax">'+i+'</span>';
   tri+=seq(6,j=>j<i?'<span class="blank"></span>':'<span class="'+(reached&&j<k?'picked':'')+'">'+T[slot(i,j)]+'</span>').join('');
 }
 put('mass',tri);put('amount','Total numerator '+sum(T)+'. '+(reached?'Sum where j < '+k+' equals '+tap(T,k)+'.':'The requested table was never reached.'));
 put('pulseHead','Bit turns at tap '+k);
 put('pulses',win?table(['Bit','Actor','Before','Mid','Back','Read'],win.pulses.map(({a,r,mid,back,v},i)=>[i,a,r,mid,back,a?v:'—'])):'<div class="note">The program ends before this tap.</div>');
 put('counter',table(['Program','Go','Ticks','Samples','Effective data turns'],all.map((p,j)=>[j?'Issued':'Stops',p.go,p.phase,p.windows.filter(w=>w.result!=null).length,sum(p.windows.map(w=>w.pulses.filter(r=>r.mid!==r.r).length))]),+issue));
}

// Replay the literal binary register instructions. Arithmetic checks read snapshots only.
const L=@@LEDGER@@, unpack=s=>Uint8Array.from(atob(s),c=>c.charCodeAt(0));
const tape=unpack('@@TAPE@@'),loader=unpack('@@LOAD@@');
const pop=seq(256,v=>v.toString(2).split('1').length-1);
const body=(m,d,n)=>{
 const j=5*n,x=d[j]+256*d[j+1],y=d[j+2]+256*d[j+3],a=m[y];
 if(!d[j+4] || (pop[(((a<<4)|(a>>4))&m[x])]&1))m[x]^=a;
};
function replay(X,b){
 const m=new Uint8Array(L.width),bits=(p,n)=>sum(seq(n,j=>m[p+j]<<j));
 m.set([0,1,2,4,8,16,32,64,128,1,1+2*b,3,+eq(X.R,second)]);
 m.set(X.T,420);
 const boot=m.slice(),ref=record(X,b,'live');
 for(let j=0;j<loader.length/5;j++)body(m,loader,j);
 requireOK(eq(X.T,seq(21,i=>bits(13+5*i,5)))&&!m.slice(118).some(Boolean),'Load');
 const ready=m.slice();
 let pos=0,pulses=0;
 const run=n=>{
   requireOK(n>=pos,'Cut order');
   while(pos<n)body(m,tape,pos++);
 };
 const same=(p,n)=>m.slice(p,n).every((v,i)=>v===boot[p+i]);
 function verify(i){
   const {t,scalar,id,count,bit}=ref.windows[i];
   requireOK(bits(L.values[i],5+2*t)===scalar&&bits(216+10*i,10)===id&&bits(316+2*i,2)===count&&m[336+i]===bit,'Window '+i);
 }
 for(let t=1;t<=4;t++){
   run(L.cuts['tick'+t]);
   requireOK(eq(L.states[t-1].map(p=>bits(p,5+2*t)),X.trajectory[t]),'Tick '+t);
   for(const [n,h,k,r,s] of L.events)if(schedule[h]?.[0]===t){
      run(n);
      requireOK(r===s&&s===8+k&&m[s]===(boot[s]^17),'Site '+k);
      pulses++;
   }
   run(L.cuts['read'+t]);requireOK(same(9,13),'Site reset');
   schedule.forEach(([u],i)=>{if(u<=t)verify(i)});
 }
 run(L.cuts.retain);
 requireOK(!m.slice(430).some(Boolean),'Dirty scratch');
 schedule.forEach((_,i)=>verify(i));
 run(L.cuts.validate);requireOK(m[406]===1,'Validation');
 const decoded=()=>seq(10,i=>((bits(346+6*i,6)+32)%64)-32);
 run(L.cuts.decode);requireOK(eq(decoded(),X.decoded),'Recovery');
 run(L.cuts.clear);requireOK(!m.slice(13,118).some(Boolean),'Input remains');
 for(const [n,h,k,r,s] of L.events)if(h===10){
    run(n);
    const active=ref.K===k;
    requireOK(r===s&&s===8+k&&m[s]===(boot[s]^(active?17:0)),'Continuation');
    pulses+=+active;
 }
 run(L.cuts.continue);
 schedule.forEach((_,i)=>verify(i));
 const K=bits(407,2);
 requireOK(pulses===11&&K===ref.K&&bits(409,10)===1+16*K&&m[419]===ref.next&&same(9,13)&&!m.slice(430).some(Boolean)&&eq(decoded(),X.decoded),'Output');
 run(L.cuts.undo);requireOK(m.every((v,i)=>v===ready[i]),'Core undo');
 for(let j=loader.length/5-1;j>=0;j--)body(m,loader,j);
 requireOK(same(0,L.width),'Raw undo');
 return K;
}
const cost=(name,d)=>{
 let t=0;for(let i=4;i<d.length;i+=5)t+=d[i];
 return [name,0,t,d.length/5-t];
};
const [name,p,t,a]=cost('load',loader),groups=[['load',0,t,a],...L.groups,['unload',0,t,a]];
function prices(){
 html('price',stats([['Slots',format(L.width)],['Turns',format(L.turns+2*t)],['XOR updates',format(L.adds+2*a)],['Commands',format(L.gates+2*t+2*a),true]]));
 const scale=L.cuts.continue/100;
 html('ledger','<p>Installed mass words enter the loader as 21 raw counts. The ten windows store 98 value bits, 100 identity bits, 20 hit bits and ten replies. A separate 60-bit signed vector reconstructs the input before undo. The core uses '+format(L.directed)+' directed register pairs before loader wiring. An external issuer supplies each command.</p>'+table(['Stage','Turns','XOR','Total','Share of core undo'],groups.map(([stage,n,u,v])=>[stage,format(u),format(v),format(u+v),`<span class="strip"><i style="width:${u/scale}%"></i><i style="width:${v/scale}%"></i></span>`]))+'<p class="small">Teal marks turns and blue marks XOR updates. Counts include the loader and the full reversal, excluding model installation, zero preparation and test assertions. The embedded tape uses '+format(loader.length+tape.length)+' bytes with loader reversal by reverse traversal.</p>');
}
$('run').onclick=()=>{
 try{
 const K=replay(state,+val('bit'));
 html('verdict','<b>Exact restoration</b>　'+state.label+' reached tap '+K+' after ten verified readings. All '+format(L.width)+' slots match their starting values.');
 $('verdict').className='note good';
 }catch(e){html('verdict','Replay failed at '+e.message);$('verdict').className='note warning';throw e}
};

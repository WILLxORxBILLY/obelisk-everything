 const inspect=await p.evaluate(()=>{
 const bad=[...document.querySelectorAll('a[href^="#"]')].filter(a=>!document.getElementById(a.hash.slice(1))).map(a=>a.hash)
 const n={};
 for(const k of ['both','strict','split','lack','all']){el('subset').value=k;subset();n[k]=el('study').length}
 let claims=0,demands=0,choices=0;
 for(let i=1;i<=62;i++){
  el('study').value=i;study();
  for(const d of el('demand').options){el('demand').value=d.value;demand();demands++}
  for(const d of el('theorem').options){el('theorem').value=d.value;readClaim();claims++}
 }
 for(const t of [15,27,23,17])for(const r of [0,1,2])for(const x of [0,1])for(const y of [0,1]){
  for(const [k,v]of Object.entries({worlds:t,rival:r,av:x,bv:y}))el(k).value=String(v);
  const [title,next,price]=auction();
  const pick=t===17?'none':t===27||r===0?'A':r===2?'tie':'B';
  const want=pick==='none'?'No progress':pick==='tie'?'Tie · abstain':'Choose '+pick;
  const set=Array.from({length:8},(_,i)=>i).filter(i=>t>>i&1).filter(i=>pick==='A'?i%2===x:pick==='B'?Math.floor(i/2)%2===y:true);
  if(want!==title||price!==+(pick==='A')||set.join()!=next.join())throw Error([t,r,x,y]);
  choices++
 }
 el('ownerExample').click()
 return {n,claims,demands,choices,bad}
 });
 console.log(inspect);
 assert.deepEqual(inspect,{n:{both:16,strict:5,split:27,lack:24,all:62},claims:766,demands:175,choices:48,bad:[]})

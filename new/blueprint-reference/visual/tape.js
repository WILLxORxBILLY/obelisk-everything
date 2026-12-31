// Numeric verification of every packed register update, independent of the
// archived interpreter. Nominal lines are checked separately by the .obl run.
const led=@@ledger@@;
let tapeCache;
async function unpack(){
 if(tapeCache)return tapeCache;
 need(typeof DecompressionStream==='function','This browser lacks DecompressionStream. Use a current Chromium browser to run the packed check.');
 const raw=Uint8Array.from(atob('@@binary@@'),c=>c.charCodeAt(0));
 const stream=new Blob([raw]).stream().pipeThrough(new DecompressionStream('deflate'));
 const bin=await new Response(stream).arrayBuffer();
 need(bin.byteLength===5*led.gates,'Invalid program length.');
 return tapeCache=new DataView(bin);
}
function verifyRegisters(bytes,t,pad=false){
 const {gates,width,base,open,cuts,groups}=led;
 const rail=bit=>128+64*bit;
 const reg=new Uint8Array(width);reg.set(t.left.tag);reg[0]=128;
 const packet=pad?(1n<<68n)-1n:t.c;
 let loaded=null,current=0,turns=0,sums=0;
 const j=pad?0:t.j,lookup=second(t.left.tag,j),old=lookup.bit;
 const target=j^(old*lookup.y),further=second(t.left.tag,target);
 const log=[];
 const groupsByEnd=Object.fromEntries(groups.map(g=>[g[1],g]));
 const cutAt=Object.fromEntries(Object.entries(cuts).map(([k,[n]])=>[n,k]));
 function checkAt(at){
   const where=cutAt[at];
   const zeroWork=()=>!reg.subarray(base).some(Boolean);
   const subset=(cols,values)=>cols.length===values.length&&cols.every((col,i)=>reg[col]===values[i]);
   if(where==='route')need(subset(cuts.route[1],pad?[0,0,0]:[t.x,t.u,j]),'Route mismatch.');
   if(where==='contact'){
     const active=[],ack=[];
     for(let i=1;i<=63;i++){
       active.push(t.left.tag[i]^(i===j&&!t.occ?axis(i):0));
       active.push(t.left.tag[i]^(i===j&&t.occ?axis(i):0))
     }
     for(let c=0;c<2;c++)for(let i=1;i<=63;i++)ack.push(64*Number(i===j&&c===t.occ));
     need(subset(cuts.contact[1],active.concat(ack,[t.left.tag[j],64*old,j?64*t.occ:0])),'Contact mismatch.');
   }
   if(where==='handoff'){
     need(reg[87]===j&&reg[88]===(pad?0:t.receipt),'Receipt mismatch.');
     need(zeroWork()&&reg.every((v,i)=>i===87||i===88||v===loaded[i]),'Handoff garbage.');
   }
   if(where==='cb'||where==='cc'){
     const v=where==='cb'?lookup:further;
     need(subset(cuts[where][1],[64*v.bit,v.z,v.answer]),'Consumer mismatch.')
   }
   if(where==='out'){
     need(subset([87,88,89,90,91,92],[j,pad?0:t.receipt,old*64,lookup.z,target,further.bit*64]),'Response mismatch.');
     need(zeroWork()&&reg.every((v,i)=>(i>=87&&i<=92)||v===loaded[i]),'Output garbage.')
   }
   if(where==='restored')need(reg.every((v,i)=>v===loaded[i]),'Final reversal failed.');
 }
 for(let n=1;n<=gates;n++){
   const off=(n-1)*5,dst=bytes.getUint16(off,true),a=bytes.getUint16(off+2,true),op=bytes.getUint8(off+4);
   need(op<=1&&a!==dst&&a<width&&dst<width,'Invalid instruction.');
   const product=(reg[a]&-hit(reg[a],reg[dst]));
   reg[dst]^=op?product:reg[a];
   turns+=op;sums+=1-op;
   if(n===groups[0][1]){
     need(subarrayEqual(reg,64,[64,192,129,2,1,2,4,8,16,32]),'Invalid calibration.');
     for(let k=0;k<6;k++){
       reg[74+k]=rail(t.a>>k&1);reg[80+k]=rail(t.b>>k&1)
     }
     reg[86]=rail(t.occ);
     reg.fill(128,93,93+open);
     for(let k=0;k<68;k++)reg[93+k]=rail(Number(packet>>BigInt(k)&1n));
     loaded=reg.slice();
   }
   if(cutAt[n])checkAt(n);
   if(groupsByEnd[n]){
     const [name,end,tCount,sCount]=groupsByEnd[n];
     need(turns===tCount&&sums===sCount,'Cost mismatch.');
     log.push([name,fmt(turns),fmt(sums),fmt(n)]);
     turns=0;sums=0;current=end;
   }
 }
 need(current===gates,'Missing halt.');
 return {log,j,target,old,bit:further.bit,packet,restored:reg.length}
}
function subarrayEqual(array,offset,values){return values.every((x,i)=>array[offset+i]===x)}
async function audit(pad){
 const t=live;
 for(const id of ['audit','clearTest'])$(id).disabled=true;
 const note=$('traceNote');
 note.className='result ink';note.textContent='Replaying the fixed updates…';
 try{
   const outcome=verifyRegisters(await unpack(),t,pad);
   const {log,j,target,old,bit,packet,restored}=outcome;
   put('tape',table(['Stage','Turns','Sums','Cumulative'],log));
   note.className='result';
   note.textContent='Passed · packet '+fmt(packet)+' · actors '+t.a+', '+t.b+' · source '+t.occ+'. First request '+j+' returned '+old+'. Second request '+target+' returned '+bit+'. All '+fmt(restored)+' slots match their loaded state after undo. This log records the last test.';
 }catch(err){
   note.className='result bad';note.textContent=err.message;
 }
 for(const id of ['audit','clearTest'])$(id).disabled=false;
}
$('audit').onclick=()=>audit(false);$('clearTest').onclick=()=>audit(true);

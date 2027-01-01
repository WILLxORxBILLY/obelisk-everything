// Node 18+; first generate history-fibre-results.json by the preceding replay.
const fs=require('fs');
function analyze(all,ten){
const H=[36,67,96,99,100],W=[3,35,4,68],rows=[22,41,73,134,97,146,148,104],par=x=>{let p=0;while(x){x&=x-1;p^=1}return p},T=Array.from({length:256},(_,x)=>Uint8Array.from({length:256},(_,y)=>rows.reduce((t,r,k)=>t^(((x>>k)&1)*par(r&y)),0))),B=(x,y)=>T[x][y];
function rank(a,bits=7){const v=Array(bits).fill(0);let n=0;for(let x of a)for(let k=bits-1;k>=0&&x;k--)if(x>>k&1){if(v[k])x^=v[k];else{v[k]=x;n++;break}}return n}
let global={worlds:0,queryTests:0,layoutCount:0,price5:0,price7:0,allTrack7:0,exactShiftReceiptTests:0};function check(o){
let {tag,seed,t,x,h,probe,words}=o;
let v=Array(9).fill(0);v[t]=x;for(let p of probe)v[p.j]=p.z;
let hs=h.map(a=>v.indexOf(a));if(hs.includes(-1)||rank(v,8)!==8)throw Error("bank");
let Z=Array.from({length:256},(_,i)=>i).filter(z=>W.every(w=>!B(z,w)));if(Z.length!==16)throw Error("Z");
const ok=Z.filter(z=>!B(x,z));if(ok.length!==8)throw Error("receipt complement");
let basis=[];for(let z of ok)if(rank([...basis,z],8)>basis.length)basis.push(z);
let shift=Array.from({length:8},(_,k)=>basis.reduce((a,z,j)=>a^(((k>>j)&1)?z:0),0));if(new Set(shift).size!==8)throw Error("basis of shift");
let tracks=Array(16);for(let w of words){let s=w.word.split("").map(Number);let idx=(s[0]===2?1:0)|(s[1]===3?2:0)|(s[5]===2?4:0)|(s[4]===3?8:0);tracks[idx]=w;}if(tracks.some(w=>!w)||tracks.length!==16||tracks.filter(w=>w).length!==16)throw Error("track indexing");
for(let i=0;i<16;i++)if((tracks[i].sign^tracks[0].sign)!==par(i))throw Error("sign");
const worlds=[];for(let i=0;i<128;i++){let z=shift[i&7],w=tracks[i>>3],g=w.grades,seq=w.word.split("").map(Number),a=x;
for(let k=0;k<8;k++){if(k===4&&B(a,h[4]^z))throw Error("refusal");if(!B(a,h[seq[k]]^z))throw Error("illegal");a^=h[seq[k]]^z;if(a!==(g[k+1]^((k+1)&1?z:0)))throw Error("wrong grade")}
if(a!==x)throw Error("end");
let states=[];for(let k=0;k<=8;k++){let bank=v.map((j,i)=>hs.includes(i)?j^z:j);bank[t]=g[k]^(k&1?z:0);if(rank(bank,8)!==8)throw Error("rank");states.push(bank)}worlds.push(states)}
for(let z of Z){let actor=h[4]^z;let expected=B(x,z);if(B(x^h[0]^h[1]^h[2]^h[3],actor)!==expected)throw Error("refusal condition");global.exactShiftReceiptTests++}
let readings=[],masks=new Set();for(let cut=0;cut<=8;cut++)for(let a=0;a<9;a++)for(let b=a+1;b<9;b++){let f=i=>B(worlds[i][cut][a],worlds[i][cut][b]),c=f(0),mask=Array.from({length:7},(_,j)=>j).reduce((m,j)=>m|((f(1<<j)^c)<<j),0);for(let i=0;i<128;i++)if(f(i)!==(c^par(mask&i)))throw Error("nonaffine");let history=mask>>3;if((history&3)&&(history&12))throw Error("mixed halves");if(cut%2===1&&history&&par(history)!==1)throw Error("odd cut multi");if(!o.both.length&&history&&!([1,2,4,8].includes(history)))throw Error("unexpected parity");readings.push({cut,a,b,c,mask});masks.add(mask);global.queryTests+=128}
let retained=probe.filter(p=>!H.includes(p.z));if(retained.length!==3)throw Error("retained");
let staticRows=retained.map(p=>readings.find(r=>r.cut===4&&r.a===Math.min(hs[0],p.j)&&r.b===Math.max(hs[0],p.j)));if(staticRows.some(r=>r.mask>>3)||rank(staticRows.map(r=>r.mask))!==3)throw Error("shift rank");
let fullRows=[...staticRows];for(let cut of [2,6])for(let j of o.actorSlots){fullRows.push(readings.find(r=>r.cut===cut&&r.a===Math.min(t,j)&&r.b===Math.max(t,j)))}if(rank(fullRows.map(r=>r.mask))!==7)throw Error("full joint");
let signRows=[...staticRows];if(o.both.length){let j=o.both[0].slot;for(let cut of [2,6])signRows.push(readings.find(r=>r.cut===cut&&r.a===Math.min(t,j)&&r.b===Math.max(t,j)));if(rank([...signRows.map(r=>r.mask),120])!==5)throw Error("sign witness");}else signRows=fullRows;
if(rank([...signRows.map(r=>r.mask),1,2,4,120])!==signRows.length)throw Error("target missing");
global.worlds+=128;global.layoutCount++;if(signRows.length===5)global.price5++;else global.price7++;global.allTrack7++;return {tag,seed,t,h,shiftBasis:basis,staticRows,signRows,fullRows,distinctMasks:masks.size}
}
const results=all.map(check),special=ten.map(check);return {global,results,special};
}
const d=JSON.parse(fs.readFileSync('history-fibre-results.json','utf8'));
const out=analyze(d.all,d.ten);
if(out.global.worlds!==35840||out.global.price5!==158||out.global.price7!==122||out.global.queryTests!==11612160)throw Error('joint census mismatch');
console.log(JSON.stringify(out,null,2));

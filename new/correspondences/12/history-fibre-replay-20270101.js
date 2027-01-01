// Exact finite replay. Node 18+, in directory containing pinned JSON fixtures.
const fs = require('fs');
function run(d,bk){
const H=[36,67,96,99,100], rows=[22,41,73,134,97,146,148,104],par=x=>{let n=0;while(x){x&=x-1;n^=1}return n},B=(x,y)=>{let z=0;for(let k=0;k<8;k++)if((x>>k)&1)z^=par(rows[k]&y);return z};
function fixture(tag,seed,v,t,prep){
const x=v[t],hit=H.filter(h=>B(x,h)),miss=H.filter(h=>!B(x,h));if(hit.length!==2||miss.length!==3)throw Error("bad weight");const h=[hit[0],miss[0],hit[1],miss[1],miss[2]];
const words=[];function rec(a,w,g,p,c){if(w.length===4&&B(a,h[4]))return;if(w.length===8){if(a!==x)throw Error("not closed");words.push({word:w,grades:g,sign:p});return}for(let i=0;i<4;i++)if(c[i]<2&&B(a,h[i])){let cc=c.slice();cc[i]++;rec(a^h[i],[...w,i],[...g,a^h[i]],p^par(w.reduce((m,j)=>m^(j>i?1:0),0)),cc)}}rec(x,[],[x],0,[0,0,0,0]);let distinct=words.filter(o=>new Set(o.word.slice(0,4)).size===4);
if(words.length!==44||words.filter(w=>!w.sign).length!==28||distinct.length!==16||distinct.filter(w=>!w.sign).length!==8||new Set(distinct.map(w=>w.grades[4])).size!==1)throw Error("census");
const diff1=h[0]^h[2], diff2=h[1]^h[3],probe=v.map((z,j)=>({j,z,row:2*B(z,diff1)+B(z,diff2)})).filter(p=>p.j!==t);
const both=probe.filter(p=>p.row===3);let check=both.map(q=>({slot:q.j,polarity:[...new Set(distinct.map(w=>B(q.z,w.grades[2])^B(q.z,w.grades[6])^w.sign))]}));if(check.some(q=>q.polarity.length!==1))throw Error("sign mismatch");
let a=probe.find(p=>p.z===h[0]),b=probe.find(p=>p.z===h[1]);if(a.row!==2||b.row!==1)throw Error("actor probes");let track=new Set(distinct.map(w=>[2,6].flatMap(k=>[B(a.z,w.grades[k]),B(b.z,w.grades[k])]).join("")));if(track.size!==16)throw Error("track failure");
let cutAmbig=[];for(let k=0;k<=8;k++){let groups={};for(let w of distinct)(groups[w.grades[k]]??=new Set()).add(w.sign);cutAmbig.push(Object.values(groups).every(s=>s.size===2))}if(cutAmbig.some(a=>!a))throw Error("single cut");
let temp=h[0]^h[1];if(!B(h[0],h[1])||B(temp,diff1)!==1||B(temp,diff2)!==1)throw Error("temporary probe");let polarity=[...new Set(distinct.map(w=>B(temp,w.grades[2])^B(temp,w.grades[6])^w.sign))];if(polarity.length!==1)throw Error("temp read");
return {tag,seed,t,prep,x,h,probe,both:check,actorSlots:[a.j,b.j],tempPolarity:polarity[0],words: distinct.map(o=>({word:o.word.join(""),sign:o.sign,grades:o.grades})),counts:{all:words.length,positive:words.filter(w=>!w.sign).length,distinct:distinct.length}};
}
let all=[];for(let tag of ["E","U"])for(let p of d[tag].paths){let v=p.final.slice(),weight=t=>H.reduce((a,h)=>a+B(t,h),0),targets=v.map((a,j)=>({a,j,w:weight(a)})).filter(o=>!H.includes(o.a));let t=targets.find(o=>o.j===7&&o.w===2)||targets.find(o=>o.w===2),prep=null;if(!t){t=targets.find(o=>o.w===4);prep=H.find(h=>B(t.a,h));v[t.j]^=prep}all.push(fixture(tag,p.seed,v,t.j,prep))}
let ten=bk.simultaneous.map(b=>fixture(b.tag,b.h,b.final,7,null));let summary={total:all.length,withExistingParityProbe:all.filter(x=>x.both.length>0).length,withoutExistingParityProbe:all.filter(x=>!x.both.length).map(x=>({tag:x.tag,seed:x.seed,t:x.t,probe:x.probe})),ten:ten.map(x=>({tag:x.tag,h:x.seed,probe16:x.probe.find(p=>p.z===16),probe2or11:x.probe.find(p=>p.z===(x.tag==="E"?2:11)),sign:x.both.find(p=>p.slot===4)}))};return {summary,all,ten};
}
const data=JSON.parse(fs.readFileSync('all-seeds-shortest-replay.json','utf8')), bank=JSON.parse(fs.readFileSync('simultaneous-axis-replay.json','utf8'));
const {summary,all,ten}=run(data,bank);
const H=[36,67,96,99,100],rows=[22,41,73,134,97,146,148,104],par=x=>{let t=0;while(x){x&=x-1;t^=1}return t},B=(x,y)=>rows.reduce((t,row,k)=>t^(((x>>k)&1)*par(row&y)),0);
const alternatives=[];for(const tag of ["E","U"])for(const p of data[tag].paths){const v=p.final,targets=v.map((z,j)=>({z,j,hit:H.filter(h=>B(h,z))})).filter(o=>!H.includes(o.z));const options=[];for(const t of targets){for(const prep of t.hit.length===2?[null]:t.hit.length===4?t.hit:[]){let x=t.z^(prep??0),hit=H.filter(h=>B(h,x)),miss=H.filter(h=>!B(h,x));for(const refused of miss){let other=miss.filter(h=>h!==refused),probes=v.map((z,j)=>({z,j})).filter(q=>q.j!==t.j&&B(q.z,hit[0]^hit[1])&&B(q.z,other[0]^other[1]));if(probes.length)options.push({t:t.j,prep,refused,probes})}}}alternatives.push({tag,seed:p.seed,options})}
const counts={fixed:all.filter(o=>o.both.length).length,alternateNoPrep:alternatives.filter(o=>o.options.some(s=>s.prep===null)).length,alternateWithUpToOnePrep:alternatives.filter(o=>o.options.length).length};if(JSON.stringify(counts)!==JSON.stringify({fixed:148,alternateNoPrep:170,alternateWithUpToOnePrep:267}))throw Error('Layout counts mismatch');
console.log(JSON.stringify({counts,summary,all,ten,alternatives},null,2));

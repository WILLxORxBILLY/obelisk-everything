// Obelisk exact source-labelled legal continuation and signed endpoint monitor.
// Run with node; no libraries. All arithmetic finite and exact.
function build(){
 const H=[36,96,67,99,100],rows=[22,41,73,134,97,146,148,104];
 const par=x=>{let n=0;while(x){x&=x-1;n^=1}return n},B=(x,y)=>rows.reduce((z,r,k)=>z^(((x>>k)&1)*par(r&y)),0);
 const check=(x,m)=>{if(!x)throw Error(m)};
 const words=[];
 function walk(x,w,ct,s){if(w.length===4&&B(x,H[4]))return;if(w.length===8){check(x===128,"return");words.push({w:w.slice(0,4).join("")+"4"+w.slice(4).join(""),s});return}
 for(let a=0;a<4;a++)if(ct[a]<2&&B(x,H[a])){let d=ct.slice();d[a]++;walk(x^H[a],[...w,a],d,s^w.filter(i=>i>a).length%2)}}walk(128,[],[0,0,0,0],0);
 check(words.length===44&&words.filter(w=>!w.s).length===28,"word census");
 const cases={two:words.filter(({w})=>w==="012343012"||w==="012343210"),strict:words.filter(({w})=>new Set(w.slice(0,4)).size===4),broad:words};
 const result={};
 function quotient(ws,mode){
 const P=new Map();for(let {w,s} of ws)for(let k=0;k<=w.length;k++){const u=w.slice(0,k),z=w.slice(k);if(!P.has(u))P.set(u,[]);P.get(u).push([z,s,w]);}
 const Q=new Map(),pQ=new Map();
 for(let [u,ls] of P){const g=[...u].reduce((q,a)=>q^(a==="4"?0:H[+a]),128),
  future=ls.map(([z,s,w])=>mode==="legal"?z:mode==="signed"?[z,s]:[z,w]).sort((a,b)=>JSON.stringify(a).localeCompare(JSON.stringify(b))),
  key=JSON.stringify([g,future]);
  if(!Q.has(key))Q.set(key,{id:Q.size,g,depth:u.length,phase:+u.includes("4"),rep:u,prefixes:[],future,next:{},prev:{}});
  let q=Q.get(key);check(q.depth===u.length&&q.phase===+u.includes("4"),"depth/refusal derived from residual");
  q.prefixes.push(u);pQ.set(u,q);
 }
 const states=[...Q.values()];
 for(let [u,q] of pQ)for(let a of "01234"){const v=pQ.get(u+a);if(!v){check(!(a in q.next),"not right-congruent");continue}check(!(a in q.next)||q.next[a]===v.id,"not deterministic");q.next[a]=v.id;
   check(!(a in v.prev)||v.prev[a]===q.id,"not reversible per supplied action");v.prev[a]=q.id;
 }
 for(const q of states)for(const u of q.prefixes)for(let a of "01234")check((a in q.next)===P.has(u+a),"legal mismatch");
 let edges=0;for(let q of states)for(let [a,j] of Object.entries(q.next)){edges++;const v=states[j];
   check(v.prev[a]===q.id&&v.depth===q.depth+1,"inverse");check(v.g===(q.g^(a==="4"?0:H[Number(a)])),"grade");
   check(a==="4"?q.phase===0&&v.phase===1:q.phase===v.phase,"actual E boundary");
 }
 for(let {w,s} of ws){let q=pQ.get("");for(let a of w){check(a in q.next,"missing route");q=states[q.next[a]]}check(q.depth===9,"not final");
 if(mode==="signed")check(q.future.length===1&&q.future[0][0]===""&&q.future[0][1]===s,"sign mismatch");
 for(let a of [...w].reverse())q=states[q.prev[a]];check(q.id===pQ.get("").id,"reverse");
 }
 const gradeCounts={},gradePhaseCounts={},depthCounts={};for(let q of states){gradeCounts[q.g]=(gradeCounts[q.g]||0)+1;let gp=q.g+":"+q.phase;gradePhaseCounts[gp]=(gradePhaseCounts[gp]||0)+1;depthCounts[q.depth]=(depthCounts[q.depth]||0)+1}
 const stats={words:ws.length,prefixes:P.size,states:states.length,edges,terminal:states.filter(q=>q.depth===9).length,peakPerGrade:Math.max(...Object.values(gradeCounts)),peakPerGradePhase:Math.max(...Object.values(gradePhaseCounts)),gradeCounts,gradePhaseCounts,depthCounts};
 return {stats,states};
 }
 for(const [name,ws] of Object.entries(cases))result[name]={};for(const [name,ws] of Object.entries(cases))for(const mode of ["legal","signed","history"])result[name][mode]=quotient(ws,mode);
 const expected={two:[12,13,13],strict:[20,33,75],broad:[60,85,231]};
 for(const [name,ns] of Object.entries(expected))for(let i=0;i<3;i++)check(result[name][["legal","signed","history"][i]].stats.states===ns[i],"state count");
 return result;
}
if(typeof module!=="undefined"&&require.main===module){const r=build();console.log(JSON.stringify(Object.fromEntries(Object.entries(r).map(([k,v])=>[k,Object.fromEntries(Object.entries(v).map(([m,q])=>[m,q.stats]))])),null,2));}

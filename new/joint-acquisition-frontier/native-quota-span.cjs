const assert=require('node:assert/strict');
const fs=require('node:fs');const a=JSON.parse(fs.readFileSync(process.argv[2],'utf8')),axis=a.axes;
function span(xs){let S=new Set([0]);for(const x of xs)for(const y of [...S])S.add(x^y);return [...S].sort((a,b)=>a-b)}
function counts(w){return [..."ABCDE"].map(x=>[...w].filter(y=>x===y).length)}
function inv(w){const t=[...w].filter(x=>x!=="E");let b=0;for(let i=0;i<t.length;i++)for(let j=i+1;j<t.length;j++)if(t[i]>t[j])b^=1;return b}
function path(w){let x=128,ps=[x];for(const c of w){if(c!=="E")x^=axis["ABCDE".indexOf(c)];ps.push(x)}return ps}
let countsSeen=new Map,cols=new Set,prof=new Set,pairs=new Set,tests=0,live=0,ranks={};
for(const q of a.states){let u=q.words[0],c=counts(u),w=span(axis.filter((_,j)=>c[j]>0)),v=span([128,...axis.slice(0,4).filter((_,j)=>c[j]>0)]);const k=c.join(),p=inv(u);assert(!pairs.has(k+":"+p));pairs.add(k+":"+p);if(!countsSeen.has(k))countsSeen.set(k,new Set);countsSeen.get(k).add(p);cols.add(w.join());prof.add(v.join());
for(const h of q.words){assert.equal(counts(h).join(),k);assert.equal(inv(h),p);assert.equal(span(path(h)).join(),v.join());assert.equal(path(h).at(-1),q.grade);live++;for(const t of Object.keys(a.terms).filter(t=>t.startsWith(h))){const rr=Math.log2(span(path(t)).length)-Math.log2(span(path(h)).length),pred=Math.log2(span([128,...axis.slice(0,4)]).length)-Math.log2(v.length);assert.equal(rr,pred);tests++;}}
ranks[Math.log2(v.length)]=(ranks[Math.log2(v.length)]??0)+1;}
console.log(JSON.stringify({stateCount:a.states.length,live,quotaVectors:countsSeen.size,oneSign:[...countsSeen.values()].filter(s=>s.size===1).length,twoSigns:[...countsSeen.values()].filter(s=>s.size===2).length,actorSpans:cols.size,profileSpans:prof.size,profileRankDistribution:ranks,completionChecks:tests,fullActorSpanRank:Math.log2(span(axis).length),fullPathSpanRank:Math.log2(span([128,...axis.slice(0,4)]).length),words:Object.keys(a.terms).length},null,2))
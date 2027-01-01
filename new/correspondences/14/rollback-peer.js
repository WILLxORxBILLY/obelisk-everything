const H=[36,96,67,99,100],rows=[22,41,73,134,97,146,148,104];
const par=x=>{let n=0;while(x){x&=x-1;n^=1}return n},B=(x,y)=>rows.reduce((z,r,k)=>z^(((x>>k)&1)*par(r&y)),0),check=(x,m)=>{if(!x)throw Error(m)};
const words=[];function walk(x,w,ct,s){if(w.length===4&&B(x,H[4]))return;if(w.length===8){check(x===128,"return");words.push({w:w.slice(0,4).join("")+"4"+w.slice(4).join(""),s});return}for(let a=0;a<4;a++)if(ct[a]<2&&B(x,H[a])){let d=ct.slice();d[a]++;walk(x^H[a],[...w,a],d,s^w.filter(i=>i>a).length%2)}}walk(128,[],[0,0,0,0],0);
for(const [name,ws] of Object.entries({two:words.filter(({w})=>w==="012343012"||w==="012343210"),strict:words.filter(({w})=>new Set(w.slice(0,4)).size===4),broad:words})){
const P=new Map();for(let {w,s} of ws)for(let k=0;k<=w.length;k++){let u=w.slice(0,k);if(!P.has(u))P.set(u,[]);P.get(u).push([w.slice(k),s])}
const Q=new Map(),pQ=new Map();for(let [u,ls] of P){const g=[...u].reduce((q,a)=>q^(a==="4"?0:H[+a]),128),key=JSON.stringify([g,ls.sort((a,b)=>JSON.stringify(a).localeCompare(JSON.stringify(b)))]);if(!Q.has(key))Q.set(key,{id:Q.size,depth:u.length,g,future:ls,next:{},prev:{},n:0,off:{},prefixes:[]});const q=Q.get(key);q.prefixes.push(u);pQ.set(u,q)}
const states=[...Q.values()];for(let [u,q] of pQ)for(let a of "01234")if(pQ.has(u+a)){const v=pQ.get(u+a);check(!(a in v.prev)||v.prev[a]===q.id,"per-label inverse");q.next[a]=v.id;v.prev[a]=q.id}
for(let q of states.slice().sort((a,b)=>a.depth-b.depth)){let off=0;for(let [a,k] of Object.entries(q.prev).sort()){q.off[a]=off;off+=states[k].n}q.n=q.depth?off:1;check(q.n===q.prefixes.length,"multiplicity")}
const visit=states.map(()=>new Set());for(const [u,expected] of pQ){let q=states[0],i=0;for(let a of u){const v=states[q.next[a]];i+=v.off[a];q=v}check(q===expected&&i<q.n,"forward");check(!visit[q.id].has(i),"collision");visit[q.id].add(i);
let back="";while(q.depth){let entry=Object.entries(q.prev).find(([a,j])=>q.off[a]<=i&&i<q.off[a]+states[j].n);check(entry,"inverse partition");let [a,j]=entry;back=a+back;i-=q.off[a];q=states[j]}check(i===0&&back===u,"exact reverse")}
check(visit.every((v,i)=>v.size===states[i].n),"exhaustive");
console.log(name,JSON.stringify({prefixes:P.size,states:states.length,peak:Math.max(...states.map(q=>q.n)),terminal:states.filter(q=>q.depth===9).map(q=>[q.future[0][1],q.n]),maxIn:Math.max(...states.map(q=>Object.keys(q.prev).length))}));
}


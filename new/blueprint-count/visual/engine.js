'use strict';
function solve(p,q){
  const cache=new Map();
  const odd=x=>x&1;
  const reorder=q=>{
    const a=q.map((r,i)=>({i,r,on:odd(p>>i)})).filter(t=>t.r);
    a.sort((x,y)=>y.on-x.on||x.r-y.r||x.i-y.i);
    let cross=0;
    for(let i=0;i<a.length;i++)for(let j=0;j<i;j++)
      cross^=(a[j].i>a[i].i)&a[i].r&a[j].r;
    return {a,cross}
  }
  function calc(a){
    const key=a.map(t=>t.on+':'+t.r).join('/');
    if(cache.has(key))return cache.get(key);
    const n=a.reduce((s,t)=>s+t.r,0),bins=[],ways=[n?0:1,0];
    for(let i=0,j=0;i<a.length;i=j){
      const {r,on}=a[i];
      j=i+1;
      while(j<a.length&&a[j].r===r&&a[j].on===on)j++;
      const hit=on^odd(n-r);
      const m=j-i,s=odd(a.slice(j).reduce((v,t)=>v+t.r,0));
      let flip=odd(r)?Math.floor(m/2)+s*odd(m):s*m;
      const b=a.slice();b[i]={on,r:r-1};if(r===1)b.splice(i,1);
      const sub=hit?calc(b).ways:[0,0];
      const part=[0,1].map(k=>sub[k]*(m-flip)+sub[1-k]*flip);
      part.forEach((v,l)=>ways[l]+=v);
      bins.push({i,j,on,r,m,hit,s,flip,sub,part});
    }
    const z={ways,bins};cache.set(key,z);return z;
  }
  const {a,cross}=reorder(q);
  const u=calc(a);
  const ways=cross?[u.ways[1],u.ways[0]]:u.ways.slice();
  const canonicalStates=cache.size;
  const branches=q.map((r,i)=>{
    const room=+(r>0), k=odd(q.reduce((v,t)=>v+t,0)-1);
    const own=odd(r-1),on=odd(p>>i),s=odd(q.slice(i+1).reduce((v,t)=>v+t,0));
    const y=room&(on^k^own);
    let sub=[0,0],part=[0,0],prev=q.slice();
    if(y){
      prev[i]--;const h=reorder(prev);
      const tmp=calc(h.a).ways;
      sub=h.cross?[tmp[1],tmp[0]]:tmp.slice();
      part=s?[sub[1],sub[0]]:sub.slice();
    }
    return {room,k,own,on,s,y,sub,part,prev};
  });
  return {a,cross,ways,bins:u.bins,branches,canonicalStates};
}
const label=i=>'ABCD'[i], ink='#142e3b', teal='#006c61', clay='#9e4327',grey='#526777';
function diagram(p,q){
  const z=solve(p,q);
  const [e,o]=z.ways;
  let s='<svg xmlns="http://www.w3.org/2000/svg" role="img" viewBox="0 0 1030 745" aria-label="Exact signed counts and grouped branches"><title>Counting by the two initial classes</title>';
  const rect=(x,y,w,h,c,r=8)=>s+='<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="'+r+'" fill="'+c+'"/>';
  const text=(x,y,t,c=ink,n=18,b=400,anchor='start')=>s+='<text x="'+x+'" y="'+y+'" font-size="'+n+'" font-family="DejaVu Sans, sans-serif" text-anchor="'+anchor+'" font-weight="'+b+'" fill="'+c+'">'+t+'</text>';
  rect(0,0,1030,745,'#edf1ef');
  rect(0,0,1030,109,ink);
  text(24,32,'OBELISK    /    27      •      EXACT PAID WORDS', '#85dfca',16,700);
  text(24,78,'Two classes, one signed count', 'white',30,700);
  ['EVEN','ODD','TOTAL'].forEach((t,i)=>{text(630+157*i,32,t,'#b9ded8',15,700);text(630+157*i,82,[e,o,e+o][i],'white',36,700)});
  rect(16,124,998,220,'white');
  text(35,159,'1    Sort by initial hit, then quota',ink,22,700);
  text(35,205,'Declared order',grey);
  text(35,302,'Grouped order',grey);
  const pos=i=>290+i*134;
  for(let i=0;i<4;i++){
    const j=z.a.findIndex(t=>t.i===i);
    if(j!==-1)s+='<path d="M '+pos(i)+' 222 C '+pos(i)+' 247 '+pos(j)+' 247 '+pos(j)+' 272" stroke="'+((p>>i)&1?teal:clay)+'" stroke-width="'+(q[i]%2?4:2)+'" opacity="0.70" fill="none"/>';
  }
  const chip=(j,i,y,r,on)=>{
    rect(pos(j)-54,y-25,108,50,r?(on?teal:clay):'#e3e9e9');
    text(pos(j),y+7,label(i)+'   '+r,r?'white':grey,22,700,'middle')
  };
  q.forEach((r,i)=>chip(i,i,197,r,(p>>i)&1));z.a.forEach((v,j)=>chip(j,v.i,297,v.r,v.on));
  text(803,200,'● Positive',teal,17,700);text(803,228,'● Negative',clay,17,700);
  text(803,281,'Odd crossings',grey,16);text(803,310,z.cross?'Swap signs':'Keep signs',ink,19,700);
  rect(16,358,998,304,'white');
  text(35,394,'2    Sum legal last payments in grouped order',ink,22,700);
  [35,226,357,490,674,847].forEach((x,i)=>text(x,434,['BUCKET','HIT','KEEP / FLIP','CHILD   + / −','BUCKET   + / −','WORDS'][i],grey,15,700));
  if(!z.bins.length)text(35,487,'Empty word   ·   one even history');
  z.bins.forEach((b,i)=>{
    const y=474+i*47;
    rect(29,y-27,970,42,b.hit?'#eaf6f0':'#f4f4f3',4);
    const actors=z.a.slice(b.i,b.j).map(t=>label(t.i)).join('');
    text(38,y,actors+'  ×  '+b.r,b.on?teal:clay,18,700);
    text(226,y,b.hit?'admit':'deny',b.hit?teal:clay,17,700);
    text(357,y,b.hit?(b.m-b.flip)+' / '+b.flip:'—');
    text(490,y,b.hit?b.sub.join(' / '):'—');
    text(674,y,b.part.join(' / '),ink,18,700);
    text(847,y,b.part[0]+b.part[1],ink,18,700);
  });
  text(34,697,'3    '+(z.cross?'Swap the two sums':'Keep the two sums')+' to recover the declared order.',ink,20,700);
  text(34,727,'Only crossings of two odd quotas flip the sign. The empty word is even.',grey,17);
  return s+'</svg>';
}
if(typeof module!=='undefined') module.exports={solve,diagram};

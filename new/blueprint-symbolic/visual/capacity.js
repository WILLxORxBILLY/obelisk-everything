
// Exact domain test for complete cross form and integral arbitrary quotas.
// Slot colors 0,1 alternate. Entry bit ps=1 starts in color 0.
// m is a stationary cut guaranteed to commute with every state at that cut.
function capacity(ps,Q,x,m){
 let n=ps.length,K=sum(Q),D=K-x.k,work=0,trials=0,sweep=0;
 const result=(chosen=null)=>({chosen,work,trials,sweep,D});
 if(!x.ok||D<0||sum(Q.map((v,i)=>odd(v)*(ps[i]?1:-1)))!==odd(K))return result();
 const d=Q.map((q,i)=>q-x.f[i]);if(Math.min(...d)<0)return result();
 for(let r of [0,1]){
  const fixed=ps.map((p,i)=>x.a[i]<0?-1:1^p^r^x.a[i]),L=[],R=[],reps=new Map();
  for(let i=0;i<n;i++){
   work++;
   // A suffix read backward must start with a letter whose last slot color matches.
   let rev=(ps[i]^odd(Q[i])^1^odd(K))===0;
   let type=[ps[i],rev,fixed[i],d[i]<4?d[i]:4+odd(d[i])].join();
   let seen=reps.get(type)||0;if(seen>=2)continue;
   reps.set(type,seen+1);if(ps[i])L.push(i);if(rev)R.push(i)
  }
  let cuts=x.t>=0?[[m-x.t,m-x.t]]:[[0,m-x.k],[m,D]];
  for(let i of [-1,...L])for(let j of [-1,...R]){
   trials++;
   let a=[0,0],b=[0,0],h=[0,0],A=0,B=0,delta=r,bad=false;
   for(let v=0;v<n;v++){
    work++;
    let l=+(v===i),u=d[v]-(v===j),t=ps[v],f=fixed[v];
    if(l>u){bad=true;break}
    if(f<0&&l<u){a[t]+=odd(l);b[t]+=odd(u);h[t]++}
    else{
     if(f<0)f=odd(l);
     l+=odd(l)^f;u-=odd(u)^f;if(l>u){bad=true;break}
     delta-=(2*t-1)*f;
    }
    A+=l;B+=u
   }
   if(bad)continue;
   for(let t=Math.max(0,-delta);t<=Math.min(h[0],h[1]-delta);t++){
    sweep++;
    let low=A+Math.abs(a[0]-t)+Math.abs(a[1]-t-delta),high=B-Math.abs(b[0]-t)-Math.abs(b[1]-t-delta);
    for(const [s,e] of cuts){
     let k=Math.max(low,s,i<0?0:1,j<0?D:0);k+=odd(k)^r;
     if(k<=Math.min(high,e,i<0?0:D,j<0?D:D-1))return result({r,i,j,t,delta,k,low,high,h,a,b})
    }
   }
  }
 }
 return result()
}
function exactComplete(n,m){
 const a=aggregate(m,n-m),pair=a.F(0,0,0,0);
 return {m,n,pair,size:a.memo.size,arithmetic:a.work(),bit:(pair[0]+pair[1]).toString(2).length,grid:3n**BigInt(n)}
}
const steps=new Map();
function growth(n){
 if(!steps.has(n))steps.set(n,exactComplete(n,Math.ceil(n/2)));
 return steps.get(n)
}

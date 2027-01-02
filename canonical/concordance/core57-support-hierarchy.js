const wt=x=>{let n=0;while(x){x&=x-1;n++}return n};
const cases=[];
for(const n of [2,3,4]){const N=1<<n,min=Array(n).fill(Infinity);for(let y=1;y<1<<N;y++){
 let a=Array.from({length:N},(_,i)=>y>>>i&1);for(let k=1;k<N;k*=2)for(let i=0;i<N;i++)if(!(i&k))a[i]^=a[i|k];
 let d0=n+1;for(let m=0;m<N;m++)if(a[m])d0=Math.min(d0,wt(m));for(let d=0;d<Math.min(d0,n);d++)min[d]=Math.min(min[d],wt(y));
}
 for(let d=0;d<n;d++)if(min[d]!==1<<(d+1))throw Error("distance");
 cases.push({n,subsets:(1<<N)-1,minSupports:min});
}
console.log(JSON.stringify(cases,null,2));
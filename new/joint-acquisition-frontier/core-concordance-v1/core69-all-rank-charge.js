const wt=x=>{let k=0;while(x){x&=x-1;k++}return k};
for(let n of [4,6,8,10])for(let type of [0,1]){
 const N=1<<n,b=N/4,t=1<<(n/2-1);
 const B=(x,y)=>{let p=0;for(let i=0;i<n;i+=2)p^=((x>>i&1)*(y>>(i+1)&1))^((x>>(i+1)&1)*(y>>i&1));return p};
 const q=x=>{let p=type?((x&1)^((x>>1)&1)):0;for(let i=0;i<n;i+=2)p^=(x>>i&1)*(x>>(i+1)&1);return p};
 let all=[],even=[],d={},de={};for(let z=1;z<2*N;z++){let c=z>>n,a=z&(N-1),count=[0,0];for(let x=1;x<N;x++)if((c^B(a,x)))count[q(x)]++;
 let cap=Math.max(...count);d[cap]=(d[cap]??0)+1;all.push({z,cap});if(!(count[0]&1)&&!(count[1]&1)){even.push({z,cap});de[cap]=(de[cap]??0)+1;if(c)throw Error("unexpected even constant");}}
 let zc=0,oc=0;for(let a=1;a<N;a++)if(q(a))oc++;else zc++;
 const expected=type?{[b]:N-1,[b+t]:N-1,[N/2+t]:1}:{[b]:N-1,[b+t-1]:zc,[b+t]:oc,[N/2+t-1]:1};
 if(JSON.stringify(d)!==JSON.stringify(expected))throw Error("distribution");
 const exEven={[b]:zc,[b+t]:oc};if(JSON.stringify(de)!==JSON.stringify(exEven))throw Error("even distribution");
 // Exhibit both-dimensional safe kernel from hot charged a,b with c=0.
 let axes=null;outer:for(let a=1;a<N;a++)if(q(a))for(let y=a+1;y<N;y++)if(q(y)&&B(a,y)){axes=[a,y,a^y];break outer;}if(!axes||!axes.every(q))throw Error("safe kernel");
 console.log(JSON.stringify({n,type,counts:d,evenCounts:de,safePlane:axes,sectorCounts:[zc,oc]}));
}

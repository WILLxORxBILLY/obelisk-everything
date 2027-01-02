const wt=x=>{let n=0;while(x){x&=x-1;n++}return n};for(const [name,R] of [["E",[22,41,73,134,97,146,148,104]],["U",[230,217,185,118,110,157,155,103]]]){
 let automorphisms=[];
 function scan(p,left){if(!left.length){automorphisms.push(p);return}let i=p.length;for(let x of left){let ok=true;for(let j=0;j<i;j++)if(((R[i]>>j)&1)!==((R[x]>>p[j])&1))ok=false;if(ok)scan([...p,x],left.filter(y=>y!==x));}}
 scan([],Array.from({length:8},(_,i)=>i));
 const q=x=>{let v=wt(x)&1;for(let i=0;i<8;i++)for(let j=i+1;j<8;j++)v^=((x>>i&1)*(x>>j&1)*(R[i]>>j&1));return v};
 const unseen=new Set(Array.from({length:255},(_,x)=>x+1).filter(x=>!q(x)));
 let orbits=[];for(let x of unseen){let orb=new Set(automorphisms.map(p=>p.reduce((s,a,i)=>x>>i&1?s^(1<<a):s,0)));for(let y of orb)if(!unseen.delete(y))throw Error("overlap");orbits.push({representative:x,size:orb.size});}
 if(orbits.reduce((s,o)=>s+o.size,0)!==135||unseen.size)throw Error("coverage");
 console.log(JSON.stringify({name,automorphisms:automorphisms.length,orbits}));
}
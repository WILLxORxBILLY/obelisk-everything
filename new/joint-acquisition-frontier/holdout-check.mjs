// Exact weight census of alternating 3-forms on independent ordered triples.
// Run: node holdout-check.mjs
const result=[];
for(let q=3;q<=6;q++){
 const triples=[];for(let i=0;i<q;i++)for(let j=i+1;j<q;j++)for(let k=j+1;k<q;k++)triples.push([i,j,k]);
 const d=triples.length,size=1<<d,weights=new Int32Array(size),n=1<<q;
 const wedge=(x,y,z)=>{let w=0;for(let m=0;m<d;m++){const [i,j,k]=triples[m];let a=x>>i&1,b=x>>j&1,c=x>>k&1;let e=y>>i&1,f=y>>j&1,g=y>>k&1;let h=z>>i&1,l=z>>j&1,s=z>>k&1;let v=(a&f&s)^(a&g&l)^(b&e&s)^(b&g&h)^(c&e&l)^(c&f&h);w|=v<<m;}return w;};
 let total=0;for(let x=1;x<n;x++)for(let y=1;y<n;y++)if(y!==x)for(let z=1;z<n;z++)if(z!==x&&z!==y&&z!==(x^y)){let w=wedge(x,y,z);if(!w)throw Error("zero wedge");weights[w]++;total++;}
 if(total!==(n-1)*(n-2)*(n-4))throw Error("panel size");
 // Walsh-Hadamard transform: sum_w count(w)(-1)^(<form,w>).
 for(let h=1;h<size;h*=2)for(let i=0;i<size;i+=2*h)for(let j=i;j<i+h;j++){const a=weights[j],b=weights[j+h];weights[j]=a+b;weights[j+h]=a-b;}
 const hist=new Map();for(let f=1;f<size;f++){let reject=(total-weights[f])/2;hist.set(reject,(hist.get(reject)||0)+1);}
 const spectrum=[...hist].sort((a,b)=>a[0]-b[0]);const expected=21*(n**3)/64, minimizers=total/168;
 if(spectrum[0][0]!==expected||spectrum[0][1]!==minimizers)throw Error("sharpness or minimizer count");
 result.push({q,forms:size-1,independentTriples:total,rejectMinimum:expected,minimizers,spectrum});
}
console.log(JSON.stringify(result,null,2));

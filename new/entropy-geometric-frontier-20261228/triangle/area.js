const tariffs=@areas@;
function areaPrice(b,m){
 let scale=512**2,v=tariffs[m?'res':'seq'][b],F=range(9).map(()=>0);
 v.forEach((x,i)=>{if(i)F[i.toString(2).replaceAll('0','').length-1]+=x});
 let sum=F.reduce((x,y)=>x+y),mx=Math.max(scale,...F),mask=val('product');
 set('bill',stats([['Total area ÷ π',sum/scale],['States per address',1+sum/scale],['Refined names',286+8*(1+sum/scale)],['Packet area ÷ π',frac(4*sum,147*scale)]]));
 let diagram=line([12,198],[448,198],light,2);
 F.forEach((x,j)=>{let h=154*x/mx,X=29+j*50;
   diagram+=line([X,198],[X,198-h],j?teal:gold,24)+txt([X,184-h],frac(x,scale))+txt([X,220],j+1)
 });
 set('degrees',svg(diagram+txt([230,252],'Slides in the product'),268));
 let d=v[mask],r=101*Math.sqrt(1-d/scale);
 set('oneArea',svg(dot([230,121],101,'#fae3d8')+dot([230,121],r,'#c1e6e2')+line([230,121],[230+r,121],teal,2)+txt([230,252],'Swept fraction   '+frac(d,scale)),268));
 set('pm',mask);
 set('slides','Slide after '+range(9).filter(j=>(mask>>j)&1).join(', ')+' advances from the start. For this product the squared radius drops from 1 to '+frac(scale-d,scale)+'. Teal is the area left on one counted address.');
}

const TW=@width@;
function crossing(){
 let w=TW[val('cw')],q=val('law'),b=charts.literal.phase.map(x=>1-2*(x&1));
 let a=range(512).map(i=>w.slots.reduce((r,k)=>r*b[(i+k)%512],1));
 let y=a.map((_,j)=>q==0?0:q==1?a.reduce((s,x,i)=>s+(i%2?-1:1)*a[(i+j)%512],0)/1024:q==2?range(16).reduce((s,i)=>s+a[(i*32+j)%512],0)/16:a[j]);
 let t=16/21,d=6/7,h=4/147, R=0,C=0;
 y.forEach(x=>{let u=q===1?0:x,v=x*x,z=(d+h*u)**2+h*(1-v);
 R+=(3*z*z-64*h*(1-v))/512; C+=(3*(z-t)**2+6*t*h*h*u*u+h*(64-6*t)*v)/512});
 if(Math.abs(R-C)>1e-11)throw Error('crossing identity');
 set('eqcost',stats([['Rank with constant',w.rank],['Affine bits',w.width],['Mean error',y.every(x=>!x)?0:C.toPrecision(5)],['All cross',y.every(x=>!x)?'Yes':'No']]));
 set('crosslaw',w.rank==512?'Every crossing holds exactly when the phase law is uniform in each cell.':'This one sign can miss a parity tilt or a whole residue record, even after every delay.');
}
each('cw law',crossing);crossing();

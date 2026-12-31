const EE=@echo@;
function echo(){
 const l=val('lag'),v=$('prior').value,S=charts.literal.phase.map(x=>1-2*(x&1)),z=EE.rows[l-1];
 let p=range(512).map(i=>v=='alt'?(i%2?1:3):v=='point'?(i==0?1024:0):v=='uniform'?2:1+512*(i==7)),a=S.map((x,i)=>x*S[(i+l)%512]);
 let v0=z.total/512,yy=range(512).map(i=>p.reduce((t,w,j)=>t+w*a[(i+j)%512],0)),y=yy.map(x=>x/1024);
 let r=Math.max(1/128,...y.map(x=>Math.abs(x-v0))),xy=(i,x)=>[42+386*i/511,125-84*(x-v0)/r];
 set('spacing',l);set('recovery',stats([['Rank incl. constant',z.rank],['Missing dimensions',512-z.rank],['Worst entropy',fmt(g(Math.max(...y.map(Math.abs))))],['Best possible',fmt(g(v0))]]));
 let plot=line(xy(0,v0),xy(511,v0),teal,2)+path(y.map((x,i)=>xy(i,x)),blue,1.2);
 set('delays',svg(plot+txt([40,24],fmt(v0+r),'start')+txt([40,232],fmt(v0-r),'start')+txt([420,232],'511','end')+txt([226,254],'Delay in advances'),264));
 set('delayed',table([['Spacing',l],['Mean for all delays',frac(z.total,512)],['Missing orders',z.missing.filter(x=>x>1).join(', ')||'none'],['Delay 0',frac(yy[0],1024)],['Delay 1',frac(yy[1],1024)],['Unique optimum',z.rank==512?'yes':'no']]));
 let t=z.rank===512?'The listed means identify the law. Uniform phase uniquely maximizes worst-delay entropy.':'The response misses some directions. Nonuniform laws also reach the maximum.';
 if(l==9){
    const b=EE.inverse.map(BigInt),den=BigInt(EE.den),r=yy.map(BigInt);
    let exact=p.every((w,i)=>r.reduce((acc,m,j)=>acc+m*b[(1024-i-j)%512],0n)===BigInt(w)*den);
    if(!exact)throw Error('inverse mismatch');
    t+=' All 512 phase weights recovered exactly. Worst-case sup error amplification is below 2.937656555.';
 }
 set('inverseInfo',t)
}
each('lag prior',echo);for(let i of [1,4,8,9])click('gap'+i,()=>{$('lag').value=i;echo()});echo();

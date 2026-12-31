if(['fold15','sense15','alias15','state15','phase15'].includes(mode)){
   const d=DATA.demo15[key],q=DATA.walk15.paths[d.code],V=DATA.phase15;
   const f=x=>{let a=String(x).split('/');return +a[0]/(a[1]||1)};
   let s='',a='';
   if(mode==='phase15'){
     const r=V[d.k],b=t%T;
     h='Minimum recurrent order';price='First feasible period '+r.period;
     why='All shorter periods fail exact flow tests. For this input C can be replaced by constant and alternating words without increasing the period.';
     fine='This component has mass '+d.p+'. The reported order belongs to the full mixture.';
     contract='Three probes · one silent permutation · actual undo · two releases';
     trace='The phase advances on W. Negative offsets in the proof do not provide inverse access.';
     d.w.forEach((w,i)=>{
       s+=tag(11,47+i*30,'ACB'[i]);
       [...w].forEach((u,j)=>{let x=32+(j+.5)*435/T;if(!i)s+=tag(x,19,j);
       s+=badge(x,46+i*30,((u==='+')!==!!route[0])?'+':'−',j===b,'#d8ebe8',435/T-3)})
     });
     stage('One charged word',fine,'Wait '+t+' · phase '+b,'The shared sign follows the posterior path. Each trial fixes its word and starting point.',s,125);
     head='Which clocks were ruled out?';theory='The bar at each candidate period counts distinct moment vectors after compressing allowed walks. Gold marks the first successful clock.';
     V.counts.forEach((v,j)=>{let y=130-17*Math.log(v+1);a+=rect(20+j*37,y,31,130-y,j+1===r.period?gold:j<r.period?red:pale)+tag(35+j*37,150,j+1)+tag(35+j*37,y-6,v,ink,'middle',11)});
     svg('diagram',164,a);res=r.lower.length+' exact exclusions';note='The vertical scale is logarithmic. Counts alone cannot rule out a period. Each exclusion has a rational separating functional.';
     machine='Different clocks, small predictor';scope='The C rank is exactly two on both targets. Active and neutral words may have different periods.';
     bars('resources',['Phase in word','Minimum order','C rank'],[b,r.period,2],[purple,teal,red])
   }else{
     const m=q.n-1,sep=q.b-q.a,ny=q.gap[t],peak=ny.reduce((p,x)=>Math.abs(f(x))>Math.abs(f(p))?x:p,'0'),
       up=seq(m).map(i=>f(q.aligned[t][i])),down=seq(m).map(i=>f(q.crossed[t][i])),
       installed=mode==='sense15',names=q.n===4&&q.a===1?['I','II']:['Aligned','Crossed'];
     h='An unordered pair in motion';price=+f(peak)?'Peak gap '+peak:'Endpoint profiles tie';
     contract='PairFold · equal initial profiles · one attempted move per pair · ρ = ¼';
     why='Each table begins on two cells of mass one half. Four equally weighted attempts move a bin up or down. Blocked moves hold. Sorting keeps the lower index first.';
     fine='At tick '+t+' the total variation distance between tables is '+q.tv[t]+'. First full endpoint difference at tick '+sep+'.';
     trace='Gold follows one posterior path for the selected preparation. A conditional predecessor is a distribution. To undo an actual move one also needs its direction and a branch receipt.';
     let z=0,cell=164/q.n;
     for(let h0=0;h0<2;h0++){
       let x0=39+237*h0;
       s+=tag(x0+82,18,names[h0]+(d.j===h0?' · selected':''),h0===d.j?teal:ink);
       z=0;
       seq(q.n).forEach(i=>{
         s+=tag(x0+i*cell+cell*.5,38,i,ink,'middle',11)+tag(x0-13,45+(i+.62)*cell,i,ink,'middle',11);
         for(let j=i;j<q.n;j++){
           let w=f(q.mass[t][z][h0]),x=x0+j*cell,y=45+i*cell;
           s+=rect(x,y,cell-2,cell-2,'#edf2ef')+rect(x,y,cell-2,cell-2,h0?purple:teal,'opacity="'+Math.min(1,Math.sqrt(w*2))+'"');
           if(w>.00499)s+=tag(x+cell/2-1,y+cell/2+3,Math.round(100*w),w>.16?'white':ink,'middle',11);
           if(d.j===h0&&z===route[t])s+=rect(x,y,cell-2,cell-2,'none','stroke="'+gold+'" stroke-width="3"');
           z++
         }
       });
     }
     seq(m).forEach(i=>{
       let x=46+i*(389/(m-1));
       s+=tag(x,252,ny[i],f(ny[i])?red:ink,'middle',12);
       if(installed&&d.taps.some(([tt,k])=>tt===t&&k===i))s+=line(x-19,259,x+19,259,gold,3)
     });
     s+=tag(240,232,'Cumulative vertical gaps by cut',ink);
     stage('Mass at tick '+t,'Rows are the smaller bin and columns the larger. Numbers are rounded percent. The outlined cell is on the selected path.','Peak signed gap '+peak,fine,s,266);
     if(mode==='fold15'){
       head='Visibility versus surviving mass';theory='Total variation of the hidden tables in purple, peak absolute cumulative gap in teal. A visible tie can leave different tables.';
       const v=q.gap.slice(0,T+1).map(r=>Math.max(...r.map(u=>Math.abs(f(u)))));
       plot('diagram',[q.tv.slice(0,T+1).map(f),v],[purple,teal],182);
       res='Tick '+t+' · peak '+peak+' · table distance '+q.tv[t];
       note='With the initial endpoints known, either complete profile over the whole acquisition window determines the original pairing.';
       machine='Cumulative vertical mass';scope='Teal shows '+names[0]+' and violet shows '+names[1]+'. The cut includes bins up to its index.';
       seq(m).forEach(i=>{let y=19+39*i;a+=tag(5,y+5,'Cut '+i,ink,'start');
         [up[i],down[i]].forEach((u,j)=>a+=rect(62,y-10+j*13,313*u,10,[teal,purple][j])+tag(473,y+j*13,fmt(u),ink,'end',11))});
       svg('resources',m*39+9,a)
     }else if(installed){
       const gains={full:'248/3',mobile:'248/3',fixed:'584/5',installed:'384'};
       h='Same endpoint, different taps';price='Worst gain '+gains[d.k];why='Each tile is one cumulative reading. Time runs down the grid. Gold underlines the currently acquired gaps in the mass panel.';
       head='Acquisition plan';theory='Violet tiles are measurements. The numbers give the exact signed gaps in this trial. Pale tiles are skipped.';
       seq(5).forEach(i=>a+=tag(79+i*87,17,'Cut '+i));
       seq(4).forEach(j=>{let y=49+j*36;a+=tag(17,y,'t'+(j+1),t===j+1?red:ink);
         seq(5).forEach(i=>{let live=d.taps.some(([u,v])=>u===j+1&&v===i);
           a+=badge(79+i*87,y,live?q.gap[j+1][i]:'·',live&&t===j+1,live?'#e0d5f1':'#edf0ee',81)})});
       svg('diagram',180,a);res='Rank '+d.r[Math.min(4,t)]+' / 10 through tick '+Math.min(4,t);
       note='Gain is worst reconstructed X error per unit of maximum absolute reading error. Switching the cut set between ticks can match all twenty readings.';
       machine='Sharp error amplification';scope='Exact worst-case gains. Fixed means three installed sites with a choice of ten times and sites.';
       bars('resources',['Installed','Fixed sites','Moving sites','All readings'],[384,584/5,248/3,248/3],[red,purple,teal,ink])
     }else if(mode==='alias15'){
       h='Which question survives?';price='Single-tick rank '+DATA.walk15.rank[t]+' / 10';
       why='At tick four all six odd-band differences disappear. One additional even combination disappears too. A future contrast survives despite this ambiguity.';
       head='Where the endpoint can see';theory='Columns index the ten unit squares. Darker tiles indicate larger coefficients relative to this tick’s maximum. The outline marks the selected difference.';
       const M=DATA.walk15.rows[t],peak=Math.max(1e-10,...M.flat().map(f));
       ['01','02','03','04','12','13','14','23','24','34'].forEach((v,j)=>{
         let x=40+j*43;a+=tag(x+17,15,v);
         M.forEach((row,i)=>{let y=25+25*i;a+=rect(x,y,35,22,'#e7ecee')+rect(x,y,35,22,teal,'opacity="'+Math.sqrt(f(row[j])/peak)+'"');if(!j)a+=tag(15,y+14,i)});
         if(v===d.code.slice(1))a+=rect(x-2,22,39,129,'none','stroke="'+red+'" stroke-width="2"')
       });svg('diagram',165,a);res='Tick 6 rim difference = 23/48 × tick 4 rim difference';
       note='The rim difference is the gap at cut 0 minus the gap at cut 4. The tick-six cut 0 alone cannot be inferred from tick four.';
       machine='Rank under different records';scope='One tick and the ordered history ask different questions. The six-bin initial fibre has dimension ten.';
       bars('resources',['Current tick','Through now','Complete'],[DATA.walk15.rank[t],[0,4,7,9,10][Math.min(4,t)],10],[red,purple,teal])
     }else{
       let z=m===5?2:1,N=m*(m-1)/2,R=N+m-1,D=H=>R+sum(seq(z).map(j=>Math.max(0,H-3-2*j)));
       h='An invertible forecast';price='Minimum '+D(Math.max(m-1,t))+' dimensions';
       why='Reproduce every cumulative gap from time zero through a horizon at least as long as acquisition. The linear update is the same each tick and must be invertible.';
       head='What length costs';theory='Orange is minimum reversible dimension. Teal is ordinary autonomous dimension for all times. The horizon starts at '+(m-1)+'.';
       seq(10).forEach(i=>{let x=22+46*i,H=m-1+i,v=D(H),y=147-v*3.6;
         a+=rect(x-14,y,28,147-y,H===Math.max(t,m-1)?gold:'#e6a584')+tag(x,y-6,v)+tag(x,165,H)});
       a+=line(6,147-R*3.6,467,147-R*3.6,teal,3);
       svg('diagram',180,a);res='Permanent modes '+(R-z)+' · lost directions '+z;
       note='The transient directions disappear in one physical tick. After that tick an invertible signed predictor works indefinitely. This is a linear statement with no positivity constraint.';
       machine='Different dimensions';scope='The ordinary state includes the initial output. A separately supplied clock permits a different, time-dependent representation.';
       bars('resources',['Hidden input','Ordinary','After tick one','Reversible'],[N,R,R-z,D(Math.max(m-1,t))],[purple,teal,ink,red])
     }
   }
 }else

if(['return14','loss14','modes14','decay14','face14'].includes(mode)){
   const d=DATA.demo14[key], R=DATA.receipts14, bits=['00','10','01','11'], sym=['·','L','R'],
      frac=a=>{let v=String(a).split('/');return +v[0]/(v[1]||1)},pal=['#deefeb','#eee7f6','#f5dacb'];
   let s='',a='';
   trace='The gold path uses final evidence. Running the display backward replays a conditional path. Only an issued undo acts on the system.';
   contract='One prepared point · signs read before an action · uniform phase for moment calculations';
   if(mode==='return14'){
      let r=t>>1,c=R.cuts.filter(v=>v.m===2),v=c[r],net=route[2*r]^route[0],clean=!+d.w.slice(0,r);
      contract='Four attempted W,U pairs · uniform private start · profile XY always returns · atomic difference sensor';
      h='A return with a private register';
      price=t%2?'Undo pending':net?'Private point changed':clean?'Genuine through round '+r:'Restored after an error';
      why='W swaps the visible pair and toggles the left private bit. U should invert W. A left error skips the toggle. A right error adds a right toggle. Compare the two bypasses with true inverses.';
      fine='At the last completed return the private difference is '+bits[net]+'. The sensor reports the discrepancy from the prescribed action. A dot confirms a correct undo.';
      ['Tick','Profile','Private','Error'].forEach((l,i)=>s+=tag(3,18+31*i,l,ink,'start'));
      ticks.forEach(j=>{
        let x=92+j*44;
        s+=tag(x,18,j,j===t?red:ink);
        [j%2?'YX':'XY',bits[route[j]],j&&! (j%2)?sym[d.w[j/2-1]]:''].forEach((l,i)=>{if(l)s+=badge(x,49+i*31,l,j===t,pal[i],40)});
      });
      stage('What the receipt saw','The playback shows the entire selected history. The verifier has only the receipts through the cursor. L and R name physical sites.','Tick '+t+' · '+r+' complete pairs',fine,s,132);
      head='Memory at each cut';theory='Teal tests final equality. Purple keeps each site flag and fidelity. Orange imposes reversible updates on that joint service.';
      c.forEach((b,i)=>{
        let x=52+94*i;
        [b.binary,b.joint,b.perm].forEach((u,l)=>{let y=141-12*u;a+=rect(x-31+l*21,y,18,141-y,[teal,purple,red][l])+tag(x-22+l*21,y-5,u)});
        a+=tag(x,160,'Cut '+i,i===r?red:ink);if(i===r)a+=line(x-32,168,x+32,168,gold,4)
      });svg('diagram',180,a);
      res='Cut '+r+' · '+v.binary+' / '+v.joint+' / '+v.perm+' states';
      note='The last two services must output the net change at both sites and whether all undos were genuine. Their outputs coincide. Only their update rules differ.';
      machine='Terminal capacities';scope='Three possible errors per round, including the authenticated zero. Exact ordered replay costs 3⁴ words.';
      bars('resources',['Raw symbols','Joint memory','Reversible','Ordered record'],[3,5,9,81],[teal,purple,red,ink])
   }else if(mode==='loss14'){
      let z=R.loss[d.j],n=z.K.length,g=315/n,j=Math.max(0,t-1),w=d.words[route[0]];
      contract='Repeated wait / return · uniform script order given counts · no assumption of independent events';
      h='The cost of losing order';price='Loss rank '+z.rank;
      why='The same site counts can hide different orders. An independent final diagnostic reveals whether the last discrepancy was on the left. Gold selects one compatible script.';
      fine='0 is a clean return, 1 a left error, 2 a right error. Each hidden script gives exactly the same terminal counts.';
      s+=stepbar(w.map(x=>sym[x]),33);
      stage('One compatible order',fine,'Round '+t+' of '+T,'The multiset permits '+d.words.length+' distinct orders. The diagnostic conditions the displayed path.',s,80);
      a+=rect(67+3*j*g,23,3*g,315,'#fff1c4');
      z.K.forEach((q,i)=>q.forEach((f,l)=>{let u=frac(f);a+=rect(67+l*g,23+i*g,g-1,g-1,u?u>0?teal:red:'#e7e9ed','opacity="'+(u?Math.abs(u):.8)+'"')}));
      seq(T).forEach(i=>{a+=tag(67+(3*i+1.5)*g,16,'t'+(i+1),i===j?red:ink);a+=tag(58,28+(3*i+1.5)*g,i+1,ink,'end')});
      svg('diagram',343,a);head='Polarized prediction loss';theory='Each time block lists clean, left, right as signed indicators. Teal is positive and rust negative. The depth of color is the absolute covariance.';
      res='Left variance '+z.K[3*j+1][3*j+1]+' at round '+(j+1);
      note='Repeated symbols lower the dimension. A single possible order gives zero conditional loss.';
      machine='Window sizes';scope='Rank is the dimension of the residual span. Order count is the number of scripts compatible with the saved multiset.';
      bars('resources',['Rounds','Loss rank','Possible orders'],[T,z.rank,d.words.length],[teal,purple,red])
   }else{
      let w=d.w,n=w[0].length,b=t%n;
      let W=w.map(u=>[...u].map(x=>(x==='+')!==!!route[0]?1:-1));
      let lag=j=>sum(W[0].map((v,i)=>v*W[1][(i+j+n)%n]))/n;
      W.forEach((u,i)=>{s+=tag(12,44+30*i,'ACB'[i]);u.forEach((v,j)=>{
        let x=27+(j+.5)*446/n;
        if(!i&&(n<18||j%4===0||j===b))s+=tag(x,17,j,b===j?red:ink,'middle',11);
        s+=badge(x,43+30*i,v>0?'+':'−',j===b,pal[+(v<0)],446/n-1)
      })});
      let top='Phase '+b+' of '+n+' · A and C '+(W[0][b]===W[1][b]?'agree':'differ');
      if(mode==='modes14'){
        let z=DATA.filters14[d.code],ok=d.code==='good';
        h='A common shift equation';price=ok?'Minimum order 6':'Impossible beyond the window';
        why='Each sign alone spans all four columns on allowed four-date paths. Together they obey a linear equation. The constant AC law tests whether that equation can persist.';
        fine=ok?'A₀ + A₃ = C₃ − C₀. The two sides are orthogonal, so both vanish.':'A₀ − A₁ + A₂ = −C₃. Multiplying by C₃ forces k = −1. The target is −1/5.';
        stage('A branching walk',fine,top,'A₀ C at delay '+t+' averages '+fmt(lag(t))+' over phases. The required mean is '+z.point[0]+'.',s,126);
        head='All circular offsets';theory='The purple line is the required mean. Teal marks agreement and rust marks a violated offset. Gold follows the cursor.';
        let y=x=>84-63*x;
        a=line(9,84,470,84,pale)+line(9,y(frac(z.point[0])),470,y(frac(z.point[0])),purple,2);
        seq(n).forEach(i=>{let x=48+380*i/(n-1),v=lag(i);a+=line(x,84,x,y(v),Math.abs(v-frac(z.point[0]))<1e-7?teal:red,7)+circ(x,y(v),6,b===i?gold:ink)+tag(x,y(v)-11,fmt(v))+tag(x,168,i)});
        svg('diagram',183,a);
        res=ok?'Every lag agrees':'Both first lags pass. Lag two fails.';
        note='The two forced graphs each have eight vertices and ten edges. The impossible row is shown with its local witness only.';
        machine='Four-date path span';scope='Two full endpoint spans share one dependence. The joint dimension counts linear columns on paths, before enforcing the whole tail.';
        bars('resources',['A','C','Joint'],[4,4,7],[teal,purple,red])
      }else if(mode==='decay14'){
        let v=DATA.windows14[d.j],q=v.h,j=Math.min(t,q+2);
        h='A finite window can hide drift';price='Passes ±'+q+' · fails at '+(q+1);
        why='A mixture with seam weight 1 − '+v.weight+' attains every required comparison through radius '+q+'. The complete law requires CB and CB′ to agree here.';
        fine='The full mixture has gap '+v.drift+'. Move to the first failing delay. The strip is the seam component only.';
        stage('A periodic seam',fine,top,'Lag '+j+' in the mixture has mean '+v.lags[q+2+j]+'. Target '+v.k+'. The lag readout stops at '+(q+2)+'.',s,126);
        head='Decay across window tests';theory='Each dot is one exact construction. Both axes are logarithmic. The purple reference is H to the power −1 and the teal reference is H to the power −½.';
        let x=u=>42+68*Math.log10(u),y=u=>20-28*Math.log10(u);
        [1,2].forEach(l=>a+=line(x(1),y(1),x(1e6),y(10**(-6/l)),l===1?purple:teal,2));
        [0,2,4,6].forEach(l=>a+=tag(x(10**l),214,'10^'+l)+tag(36,y(10**(-l))+3,'1e−'+l,ink,'end',11));
        DATA.decay14.forEach(v=>a+=circ(x(v.h),y(frac(v.drift)),2,ink));a+=circ(x(q),y(frac(v.drift)),6,red);
        svg('diagram',225,a);res='√H × gap = '+fmt(Math.sqrt(q)*frac(v.drift));note='The scaled gap tends to one. These are different inputs at different radii. No fixed impossible input passes every saturated window here.';
        machine='Two component periods';scope='The equality-law word length shown is a common length for its cyclic components.';
        bars('resources',['Radius','Seam length','Other length'],[q,n,2*v.p],[purple,red,teal])
      }else{
        let z=DATA.face14.plans[d.j],L=(W[0][b]+W[0][(b+1)%n]+W[2][(b+1)%n]-W[2][b])/2;
        h='A small library on the orbit face';price='Recipe '+(d.j+1)+' · C rank 1';
        why='At equality each path either has constant C or has zero local charge L on every edge. Eleven recipes suffice for all ten measured coordinates.';
        fine='Recipe weight is split across '+z[1].length+' displayed word choice'+(z[1].length===1?'':'s')+'. The forecast rank belongs to the whole recipe.';
        stage('One phase in the recipe',fine,top,'L = (A + A′ + B′ − B)/2 = '+L+' at this edge.',s,127);
        head='Observable region in two coordinates';theory='Horizontal k = E[AC]. Vertical d = E[BB′]. Mixtures fill the shaded polygon. The orange point is the selected recipe.';
        let X=u=>65+350*u,Y=u=>145-117*u;
        a='<polygon points="65,145 65,28 415,28 181.667,184" fill="#d3eae4"/>';
        DATA.face14.plans.forEach(([x])=>a+=circ(X(frac(x[0])),Y(frac(x[3])),5,teal));
        a+=circ(X(frac(z[0][0])),Y(frac(z[0][3])),8,red)+tag(59,149,0,ink,'end')+tag(59,32,1,ink,'end')+tag(59,187,'−⅓',ink,'end')+tag(65,203,0)+tag(415,203,1);
        svg('diagram',213,a);res='k = '+z[0][0]+' · d = '+z[0][3];note='The polygon is a projection. The other coordinates must be tested with the same weights in the full mixture.';
        machine='Clock resources';scope='All recipes fit one twelve-date clock. Mixing constant and alternating C can require two predictive dimensions.';
        bars('resources',['This word','Common order','C rank cap'],[n,12,2],[red,teal,purple])
      }
   }
 }else

if(['joint16','wave16','select16','return16','clock16'].includes(mode)){
  const d=DATA.demo16[key], frac=v=>{const a=String(v).split('/');return +a[0]/(a[1]||1)};
  let s='',a='';
  if(d.p){
    const n=d.p,z=DATA.residual16.samples.find(v=>v.p===n),idx=t%T;
    contract='Three probes · one wait · actual undo · two releases';
    trace='The signs below are one valid component. The numbers in the comparison come from the valid mixture. Formal negative lags do not grant a reverse command.';
    d.words.forEach((w,j)=>{
      s+=tag(9,48+j*27,'ACB'[j]);
      [...w].forEach((u,i)=>{
        let x=27+(i+.5)*443/T;
        if(!j)s+=tag(x,17,i,ink,'middle',11);
        s+=badge(x,46+j*27,(u==='+'!==!!route[0])?'+':'−',idx===i,'#dceee8',443/T-2)
      })
    });
    s+=tag(240,129,'Lag '+idx+'   ·   B against shifted C = '+z.w[idx],teal);
    stage('Paired defects','A single supported component of the valid trial. The gold column follows the common wait.','Phase '+idx+' of '+T,d.bad?'The broken trial changes only i. Its three requested products cannot come from a common word mixture. The playback is the valid comparison.':'Both marked C slots are adjacent. A displayed component need not meet all moments by itself.',s,142);
    if(mode==='joint16'){
      h='Can the three readings coexist?';
      why='Keep seven base moments fixed. The residuals compare B with C one step earlier, now and one step later. Switch to Broken i to lower just the last product.';
      price=d.bad?'Joint law impossible':'Minimum order '+T;
      fine=d.bad?'Every pair still fits. The last required value misses the forced value by 1/'+n*n+'.':'Each single BC test admits C period two. All three force temporal rank '+(T-1)+'.';
      head='What the three pairs can certify';theory='Teal cells admit one common plan for the named tests. The last row checks all three together.';
      ['g','c','i'].forEach((l,j)=>{let x=126+j*98;a+=tag(x,15,l)+tag(x,38,(d.bad?z.no:z.x)[[7,2,9][j]],j===2&&d.bad?red:ink)});
      ['gc','ci','gi','gci'].forEach((L,j)=>{
        let y=68+32*j,ok=j<3||!d.bad;
        a+=tag(7,y,L,ink,'start')+tag(419,y,ok?'fits':'fails',ok?teal:red);
        [...'gci'].forEach((l,i)=>a+=badge(126+98*i,y,L.includes(l)?'read':'·',false,L.includes(l)?ok?'#b7e6d3':'#ffcfb7':'#e9ebeb',87))
      });
      svg('diagram',191,a);res=fine;note='Positive cells and separate compatible plans still require a shared preparation. This is a joint consistency test.';
      machine='Minimum dimensions on the valid target';scope='The C-shift rank counts modes. The physical clock must also fit the other signs.';
      bars('resources',['C alone per test','Joint C rank','Wait order'],[2,T-1,T],[teal,purple,red])
    }else{
      const j=Math.max(0,Math.ceil(t/2)-1),[q,proj,err]=z.errors[j];
      h='Which frequencies matter?';why='The even candidate modulus increases every two ticks. Averaging shifts by this modulus preserves only its periodic modes.';
      price='Modulus '+q+' · '+(err.some(v=>+frac(v)!==0)?'loss':'exact');fine='Original BC triple   '+[z.x[7],z.x[2],z.x[9]].join(' , ')+'   ·   projected   '+proj.join(' , ');
      head='C spectrum of the whole law';theory='One column per frequency on the '+T+'-date cycle. Teal modes survive. Rust modes are lost. The alternating mode is absent.';
      let energies=seq(T).map(i=>sum(z.plan.map(([p,A,C,B])=>{
        let u=seq(T).map(k=>C[k]==='+'?1:-1),f=k=>2*Math.PI*k*i/T;
        return frac(p)*(sum(u.map((w,k)=>w*Math.cos(f(k))))**2+sum(u.map((w,k)=>w*Math.sin(f(k))))**2)/T**2
      })));
      energies.forEach((v,i)=>{let x=5+470/T*(i+.5),b=117*Math.sqrt(v/Math.max(...energies));
        a+=rect(x-166/T,133-b,332/T,b,(q*i)%T?red:teal)+tag(x,151,i,ink,'middle',11)});
      svg('diagram',165,a);res='BC residual   '+err.join(' , ');note='Bar height is root mean square Fourier amplitude relative to the largest. Only the illustration uses floating point.';
      machine='Maximum absolute BC error';scope='Each bar is the largest discrepancy at the three tested offsets on this witness.';
      let v=z.errors.map(r=>Math.max(...r[2].map(x=>Math.abs(frac(x))))),b='';
      v.forEach((x,i)=>{let xx=15+(i+.5)*450/n,H=104*x/Math.max(...v);
         b+=rect(xx-135/n,130-H,270/n,H,i===j?gold:purple)+tag(xx,150,2*i+2)+tag(xx,121-H,fmt(x),ink,'middle',10)});
      svg('resources',163,b)
    }
  }else if(mode==='clock16'){
    let n=d.j;
    h='Can the counter recognize its start?';contract='One repeated delivery · no external clock · verdict at any stop';
    price=t>0&&t%n===0?'False start':'Point '+(t%n);
    why='A two-state ordinary observer can set a permanent seen flag. Any finite permutation revisits its blank on a positive power.';
    fine='The same cycle reports phase correctly forever. A forced reset is a different requirement.';
    seq(n).forEach(i=>{let x=240+74*Math.sin(2*i*Math.PI/n),y=98-74*Math.cos(2*i*Math.PI/n);
      s+=circ(x,y,18,i===t%n?gold:pale)+tag(x,y+4,i)});
    stage('Repeated a','The next delivery moves clockwise. Only point zero says start.','Actual count '+t,'A formal inverse in the separation proof supplies no delivery.',s,199);
    head='Where the required verdict diverges';theory='Teal marks the true start. Purple marks the repeating claim.';
    plot('diagram',[ticks.map(i=>+(i===0)),ticks.map(i=>+(i%n===0))],[teal,purple],170);
    res='First error at '+n;note='No fixed positive finite dimension suffices for an exact unitary flag either, by recurrence.';
    trace='The lower trajectory shows the actual selected counter. The terminal evidence is deterministic here.';
    machine='Through a supplied test horizon';scope='For the start test, a horizon of '+T+' requires '+(T+1)+' points by cancelling common prefixes.';
    bars('resources',['Ordinary flag','Selected counter','Required'],[2,n,T+1],[teal,red,purple])
  }else{
    const row=DATA.aperture16[d.k],v=d.small?row.select:row,tape=d.miss||v.words,w=tape[route[t]],b=mode==='return16';
    let xx=j=>66+(j+.5)*394/(T+1);
    h=b?'What returns together?':'An observer that issues its own calls';
    contract='PairFold · 1,024 tables · '+(d.small?'selective':'all taps')+' · authenticated delivery';
    why=b?'The same physical schedule can leave different signed periods and different correlations with a reference. The fidelity bound assumes a sharp external label.':'A fold or a calibrated tap is one opportunity. A protected failure letter triggers rejection. The issuer receives no time input.';
    price=b?'Reference ceiling '+v.score:'Autonomous '+v.autonomous;
    fine=b?'Signed order '+(v.period||'infinite')+' on the final record. The score is squared overlap.':'A separately driven receiver needs '+v.total+' points. The terminal answer has '+v.levels[T]+' values.';
    ticks.forEach(i=>{
      let x=xx(i),wth=394/(T+1)-2;
      s+=tag(x,15,i,ink,'middle',11)+badge(x,42,i?(v.jobs[i-1]<0?'F':v.jobs[i-1]):'·',i===t,'#e6ebf0',wth);
      tape.forEach(([u],j)=>s+=badge(x,76+29*j,i?u[i-1]:'·',i===t&&route[t]===j,u[i-1]==='1'?'#cbb5e4':'#d1ebe0',wth))
    });
    ['Role','Zeros','Stripes','Ones'].forEach((x,i)=>s+=tag(3,i?76+(i-1)*29:42,x,ink,'start',12));
    s+=tag(237,168,'Driven point '+w[1][t]+'   ·   '+v.levels[t]+' clean states here',teal);
    stage('Acquisition tape','F marks a committed fold. Numbers on the first row identify original taps 0 to 9. The three streams are previews.','Opportunity '+t+' / '+T,'Gold follows one preparation. The observer handles the full cube, including combinations absent from this preview.',s,183);
    trace='The graph follows preparation indices. The selected driven point above is a separate receiver state. Backward display alone cannot undo a fold.';
    if(!b){
      head='The cost of knowing when to stop';theory='Teal shows clean partial sums. Purple adds failed histories at the same stage. Add purple values across dates for the issuer.';
      const sumv=ticks.map(i=>sum(v.levels.slice(0,i+1)));
      plot('diagram',[v.levels,sumv],[teal,purple],175,[],v.total);
      res=(d.miss&&t>v.jobs.indexOf(3)?'Reject locked · ':'')+'Live '+v.levels[t]+' · including failed '+sumv[t];note='The erasure gate must preserve distinctions even after the terminal verdict becomes rejection.';
      machine='Minimum closed points';scope='The driven total charges receiver state only. The autonomous total includes the stop decision.';
      bars('resources',['Terminal values','Driven','Autonomous'],[v.levels[T],v.total,v.autonomous],[red,teal,purple])
    }else{
      head='Conditional signs at the terminal cut';theory='The sign is negative exactly when bits 0, 8 and 9 are all high. Bars count answer cells by mean sign.';
      let e=Object.entries(v.bias);bars('diagram',e.map(([m])=>'Mean '+m),e.map(([m,n])=>n),[teal,purple,red,ink]);
      res='Signed order '+(v.period||'infinite')+' · reference ceiling '+v.score;
      note='The signed operator acts on functions of the launch. Its order does not prescribe a physical inverse.';
      machine='What a visible answer costs';scope='The reference survives exactly only at fidelity one. Exporting a sharp label dephases alternatives with different labels.';
      bars('resources',['Preserved','Lost'],[frac(v.score),1-frac(v.score)],[teal,red])
    }
  }
}else

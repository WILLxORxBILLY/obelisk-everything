 if(['relay','columns','sector','floor','boxes','edge11'].includes(mode)){
    let d=DATA.demo11[key],w=d.word,n=w[0].length,idx=t%n,s='',pt=route[0],m=d.m;
    let book=DATA.clock11,row=book.rows[m],P0=row?.pure;
    const sign=v=>((v==='+')!==!!pt)?'+':'−';
    const showWord=()=>{
        let width=424/n;
        seq(n).forEach(i=>{
            let x=47+(i+.5)*width;
            s+=tag(x,18,i,idx===i?red:ink);
            w.forEach((r,j)=>{
                let y=50+j*31,b=sign(r[i]);
                if(!i)s+=tag(20,y+2,'ACB'[j]);
                s+=badge(x,y,b,i===idx,b==='+'?'#cae6de':'#e9e5f7',width-3)
            })
        });
    };
    let phase='Wait '+t+' · phase '+idx+' · '+(pt?'negative':'positive')+' global sign';
    contract='Five steps · 35678 · shared preparation';
    trace='Choose a row before the script. One W advances one column. These are alternative questions. Only two answers are released and actual undo restores the first point.';
    if(mode==='relay'){
        let l=d.h,hit=l%n===idx;
        h='Five steps force a long orbit';price='Minimum order '+n;
        why='C repeats at phase 0. B repeats at the end of the colored interval. Inside, B and C disagree. The turn in A forces a match with the starting C at an odd delay.';
        fine='Try a longer interval or increase the number of rows. Each row occurs with probability 1/'+m+', spread over '+n+' phases. All steps are noisy.';
        showWord();
        seq(n).forEach(i=>{
            let x=47+(i+.5)*424/n;
            s+=rect(x-209/n,143,418/n,13,i<l?teal:pale);
            if(!i)s+=tag(21,154,'B≠C',teal);
            if(i===l%n)s+=circ(x,179,6,red)
        });
        s+=tag(240,207,'B repeats at delay '+l+'   ·   A there matches the initial C',red);
        stage('One of '+m+' possible intervals','The dot marks the closing edge. A full-length interval ends at phase zero.',phase,
            hit?'At this edge B repeats and A changes to match the initial C.':idx<l?'This slot belongs to the disagreement interval.':'B and C agree here. The next C repetition opens the interval.',s,220);
        head='One allowance per odd delay';theory='A particular odd delay can pay for at most q = '+P0.q+' of interval starts. The required rate is '+P0.alpha+'.';
        bars('diagram',['Delays required','Delays before '+n,'Available at '+n],[m,m-1,m],[teal,red,teal]);
        res='First possible length 2 × '+m+' − 1 = '+n;note='The odd plan achieves the lower bound. The argument counts disjoint intervals on actual words, even with nonuniform starting weights.';
        machine='Phase cost and seed cost';scope='Every participating seed weighs at most q. The construction charges both global signs and every phase.';
        bars('resources',['Wait order','Seed lower bound','Points used'],[n,m*m,2*m*n],[purple,teal,red])
    }else if(mode==='columns'){
        let a=row[d.kind],words=a.plans[0][1];
        h='Why every endpoint lag agrees';price='AC = '+a.input[0];
        why='Each column contains a single A matching the initial C. Average first over rows, then over phases. Sliding C through any number of columns leaves its average unchanged.';
        fine='Switch between the two choices of AB. Both have the same delay budget and the same exact minimum order.';
        seq(n).forEach(i=>{
            let x=45+(i+.5)*425/n;
            s+=tag(x,15,i,i===idx?red:ink);
            words.forEach((v,j)=>{
                let y=44+j*26,b=v[1][i];
                s+=badge(x,y,sign(b),i===idx,b==='+'?'#8cd2bc':'#e5eeed',425/n-3);
                if(b==='+')s+=circ(x+9,y-8,3,teal);
                if(!i)s+=tag(19,y,2*j+1)
            });
            s+=badge(x,50+26*m,sign(w[1][i]),idx===i,'#e9e5f7',425/n-3)
        });
        s+=tag(19,50+26*m,'C');
        stage('A by interval length','Teal dots mark matches with phase-zero C. The gold column is live.',phase,
           'The first row drives the diagnostic below. The bottom row is the common C trajectory. The column test includes all rows.',s,68+26*m);
        head='One shared law';theory='AB = '+a.input[1]+', AB′ = '+a.input[6]+', BA′ = '+a.input[8]+'. Their difference stays fixed as the second match is reassigned.';
        res=n+' of '+n+' endpoint lags pass';note='The conditional A average is constant across columns before phase averaging. No independence of the three answers is assumed.';
        bars('diagram',['Rows','Matches per slot','Lags verified'],[m,1,n],[purple,red,teal]);
        machine='What repeats?';scope='A common sign flip makes every answer fair. Reversal of the display changes which date you see.';
        bars('resources',['Interval length','Date slots','Sign choices'],[1,n,2],[teal,purple,red])
    }else if(mode==='sector'){
        let v=book.cases[d.j],ok=v.status==='yes',zero=Q(v.q)===0;
        h='Does this law fit a finite clock?';price=ok?'Realized at '+v.orderUsed:'Impossible';
        why='C and B each repeat at rate '+v.alpha+'. The tail sets q = '+v.q+'. Each start costs at least one disagreement slot. Further starts must take longer intervals.';
        fine=zero?'Every delay has zero allowance. The required rate is positive.':'Minimum occupancy '+v.L+' · available '+v.H+'. The comparison is exact.';
        showWord();
        let vals=ok?[...v.oddMass,v.fillerMass]:[],labels=ok?['m = '+v.n,'m = '+(v.n+1),'Filler']:['Rate','Budget q','Room'];
        if(!ok)vals=[v.alpha,v.q,v.H];
        vals.forEach((a,i)=>{let x=85+i*155;s+=tag(x,155,labels[i],teal)+badge(x,184,a,false,'#dfece9',128)});
        stage(ok?'One component and the mixture':'Reference path only',ok?'First positive odd component with the total masses below.':'The strip is a separate feasible example. The numbers below are for the rejected target.',phase,
            ok?'This is a sufficient order. At an odd corner the lower bound meets it.':'No change of phase, signed copy or number of finite cycles can meet this target.',s,201);
        head='Capacity test';theory=zero?'A positive rate with no usable delay is impossible.':'Set m = floor(rate / q) = '+v.n+'. Fill m odd lengths first, then the next one.';
        bars('diagram',zero?['Required','Available']:['Least occupancy','Available'],zero?[Q(v.alpha),0]:[Q(v.L),Q(v.H)],[ok?teal:red,purple]);
        res=ok?'Exact rational mixture':'No finite period';note='The test is complete on this specified family. The displayed correlations are generated by the formulas in Appendix A.';
        machine=ok?'Delay and order':'Exclusion';scope=ok?'The order of a mixture is the least common multiple of its constituent periods.':'Only the numerical comparison above is used to exclude this target.';
        if(ok)bars('resources',['Order lower bound','Witness order'],[v.order,v.orderUsed],[purple,teal]);
        else bars('resources',['Repeat rate','Delay allowance'],[Q(v.alpha),Q(v.q)],[red,purple])
    }else if(mode==='floor'){
        let a=row.stats,order=2*n;
        h='Every cell stays at least one sixth';price='Order ≥ '+n;
        why='Put a tenth of the law on the odd plan. Mix it with constant and alternating components. Every absolute correlation is at most one third. The number of necessary delays still grows.';
        fine='The step correlations AB′ and BA′ differ. Interval rate '+a.alpha+' · allowance '+a.q+' · ratio '+m+'.';
        showWord();
        let values=row.floor,labels=['AC','AB','CB','BB′','AA′','CC′','AB′','CB′','BA′','BC′'];
        s+=line(8,192,472,192,pale);
        values.forEach((x,i)=>{let X=25+48*i,y=Q(x)*124;s+=rect(X-15,192-Math.max(0,y),30,Math.abs(y),y>0?teal:purple)+tag(X,256,labels[i])});
        stage('A ten percent component','The signed bars show all ten correlations of the whole mixture.',phase,
           'The odd row returns twice in the displayed period. The two-date component needs an even return.',s,268);
        head='What the noise floor allows';theory='Try increasing the number of rows. The lower bound grows even though every two-answer transcript remains common.';
        bars('diagram',['Lower bound','Witness order','Seed lower bound'],[n,order,m*m],[teal,purple,red]);
        res='No constant order works';note='A uniform cutoff depending only on this menu and floor fails. A cutoff computed from each rational input separately remains possible.';
        machine='Mixture percentages';scope='Only the initial law chooses the component. No extra randomness arrives during execution.';
        bars('resources',['Odd','Constant','Alternating'],row.mix.map(a=>100*Q(a[0])),[teal,purple,red])
    }else if(mode==='edge11'){
        contract='35678 · repeated C forces constant A';
        h='The zero budget restores a cutoff';
        price=t===12?'Both return at 12':'Minimum order 12';
        why='The C repetition rate is 1/36. AC equals −1/36. A repeat and an A match have joint probability zero at every offset. On each orbit either C alternates or A is constant.';
        fine='The first row of the mixture has mass 11/12. Its four dates must return together with the three dates of the other row.';
        showWord();
        [4,3].forEach((p,i)=>{
            s+=tag(20,163+i*36,'p'+p);
            seq(13).forEach(j=>{s+=badge(58+33*j,163+i*36,j%p,t===j,j%p?'#e8eeee':'#a9d9cc',29)})
        });
        stage(d.j?'Constant A':'Alternating C','The two clocks below advance together. Teal cells mark phase zero.',phase,
            'The upper strip follows the component of mass '+d.q+'. The total experiment uses a single permutation with disjoint orbits.',s,220);
        head='Two small graphs';theory='Freeze A at + or divide A and B by the alternating C. Either graph has four states. Simple cycles of these graphs suffice after one cancellation equation.';
        bars('diagram',['Graph states','Simple cycles','Common period'],[4,37,12],[purple,teal,red]);
        res='12 is sharp on the zero face';note='The step errors force a factor of four for any order below twelve. An eight-date cost check excludes both four and eight.';
        machine='A shared return';scope='Each bar gives a period. The browser follows one phase of the selected component. The full law includes all phases and both signs.';
        bars('resources',['Alternating C','Constant A','Together'],[4,3,12],[teal,purple,red])
    }else{
        let a=DATA.coverage11.masks[d.mask],v=DATA.coverage11.stats[a.template],unbounded=!!book.sweep[d.mask];
        contract='Residual menus · both local products specified';
        h='Inspect the nineteen remaining menus';price='Period 12 through '+a.radius;
        why='Bound the absolute value of every requested product mean, including AC, by this radius. Within that box, the verified inequalities decide feasibility. Every passing law fits period twelve.';
        fine='Template '+a.template+' · '+v.vertices+' vertices · '+v.cuts+' additional inequalities. The radius is sufficient. A larger range may also work.';
        showWord();
        ['BB′','AA′','CC′','AB′','CB′','BA′','BC′'].forEach((x,i)=>{let X=36+68*i,on=d.mask.includes(String(i+3));s+=tag(X,161,i+3)+badge(X,191,x,false,on?'#a3d9c8':'#e6e6e6',60)});
        stage('Menu '+d.mask,'Green comparisons are required. The strip shows a component of a feasible vertex.',phase,
          'Component mass '+d.q+' within this vertex. The box test checks every lag of the complete weighted plan.',s,213);
        head='Outside the certified range';theory='The growing-clock construction applies to eleven menus. Its proof survives adding any of the other step tests from the same law.';
        res=unbounded?'Unbounded minimum orders':'Uniform order still open';note='A minimum that grows with the rational input does not imply undecidability.';
        bars('diagram',['Certified radius','All 19','Floor example'],[Q(a.radius),.25,1/3],[teal,purple,red]);
        machine='Exact certificate counts';scope='Each vertex uses a mixture of cyclic words. Symmetry includes mathematical reversal of their indexing.';
        bars('resources',['Representatives','Vertices','Extra inequalities'],[v.reps,v.vertices,v.cuts],[purple,teal,red])
    }
 }else

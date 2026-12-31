 if(['tiles','window','bias','extent','cap','common','outside'].includes(mode)){
    const d=DATA.demo12[key],w=d.word,n=w[0].length,idx=t%n,pt=route[0],r=DATA.density12[d.j],p=r?.window;
    let s='',x=i=>47+(i+.5)*424/n,phase='Wait '+t+' · phase '+idx+' · '+(pt?'negative':'positive')+' sign';
    const ribbon=()=>{
        seq(n).forEach(i=>{
            s+=tag(x(i),18,i,idx===i?red:ink);
            w.forEach((v,j)=>{
                let y=50+j*31,b=((v[i]==='+')!==!!pt)?'+':'−';
                if(!i)s+=tag(20,y+2,'ACB'[j]);
                s+=badge(x(i),y,b,i===idx,b==='+'?'#cae6de':'#e9e5f7',424/n-3)
            })
        })
    };
    trace='The script waits forward. At most two of these answers are released, with a real undo at the first point. Moving the cursor backward replays the diagnostic.';
    contract='Three fair probes · one wait · all AC offsets';
    if(mode==='tiles'||mode==='window'){
        let ok=r.status==='yes',a=i=>w[0][i%n]==='+'?1:-1,b=i=>w[2][i%n]==='+'?1:-1;
        ribbon();
        seq(n).forEach(i=>{
            if(!i)s+=tag(20,151,'AB');
            s+=badge(x(i),149,a(i)*b(i)>0?'+':'−',idx===i,'#e4edef',424/n-3);
            if(i%p===0)s+=circ(x(i),177,5,red)
        });
        let L=sum(seq(p).map(i=>Number((idx+i)%p===0))),S=sum(seq(p+1).map(i=>a(idx+i)));
        if(mode==='tiles'){
            h='One defect every '+p+' dates';price='Minimum order '+n;
            why='The red dots mark outgoing edges where AB keeps its sign. On all other edges it flips. A single threshold sets the order of each pair of opposite A signs.';
            fine='Compare 1/5 and 1/6. An even denominator needs a second lap to return AB to its original sign.';
            stage('Rate '+r.rate+' · threshold '+d.i%p,'These answers share one starting spin and threshold. Change either using the variant selector.',phase,
                idx%p===0?'At this date the spin stays fixed. The oriented edge sum is one.':'The spin changes sign. The oriented edge sum is zero.',s,193);
            head='Cost of the exact construction';theory='Every seed lies in a coincidence of an A repeat and a defect at some two dates. Each such event has mass 1/'+r.seedLower+'.';
            bars('diagram',['Order','Min. seeds ≥','Points used'],[n,r.seedLower,r.points],[teal,purple,red]);
            res=r.seedLower+' or more seeds';note='The construction chooses between '+2*p+' rows, then samples a phase and a single common fair sign. The minimum order is exact. The seed bounds can differ.';
            machine='Positive margins';scope='All requested pair cells are positive. Every AC offset has the same mean '+r.x[0]+'.';
            bars('resources',['Defect rate','A repeat rate','Joint mass'],[1/p,1/p,1/p**2],[teal,teal,purple],v=>v===1/p?r.rate:'1/'+r.seedLower)
        }else{
            h='Can the rate be '+r.rate+'?';price=ok?'Realized at '+n:'Impossible';
            why='On this boundary, the average product of two centered windows must be nonnegative. Its forced value is (m t − 1) × ((m + 1) t − 1) for rate t and every positive integer m.';
            fine='Choose m = '+p+'. The product is '+r.product+'. Compare the nearest reciprocal rate to a point in the gap.';
            for(let u=0;u<2;u++)seq(p+u).forEach(j=>{
                let v=(idx+j)%n;
                s+=rect(x(v)-202/n,193+u*13,404/n,9,u?purple:teal)
            });
            stage((ok?'Test word':'Reference only')+' · 1/'+p,'Green counts defects over '+p+' dates. Purple sums oriented A over '+(p+1)+'. The last slot may wrap onto the first.',phase,
                'At the displayed reference rate the two centered sums are '+(L-1)+' and '+(S-1)+'. Orientation removes the common sign.',s,228);
            head='Two window lengths';theory='Mean counts before subtracting one at the selected target. A strict crossing of one proves impossibility.';
            let rate=ok?1/p:2/(2*p+1);
            bars('diagram',['m × rate','Boundary','(m + 1) × rate'],[p*rate,1,(p+1)*rate],[teal,red,purple]);
            res='Exact product  '+r.product;note=ok?'Here the first factor vanishes. A positive construction proves feasibility.':'No finite order can change the sign of this product. The table shows the neighboring feasible law.';
            machine='Location of this rate';scope='Only the reciprocal points pass on this curve. The general input problem remains open.';
            bars('resources',['Lower endpoint','Selected rate','Upper endpoint'],[1/(p+1),rate,1/p],[teal,red,teal])
        }
    }else if(mode==='extent'){
        const z=DATA.boundary12[d.j],v=z.p,frac=x=>{let a=String(x).split('/');return Number(a[0])/Number(a[1]||1)};
        h='The full repeat interval';price='Minimum order '+z.minimum;
        why='Keeping the same thresholds at neighboring paired starts gives the fewest A repeats. Reversing their rank on alternate pairs gives the most. All AC offsets stay fixed.';
        fine='At rate 1/'+v+' the excess in AA′ can range from zero to '+z.limit+'. Current excess '+z.v+'. Switch between endpoints and a one-third mixture.';
        ribbon();
        seq(n).forEach(i=>{
            if(w[1][i]==='-')s+=circ(x(i),144,5,red);
            s+=rect(x(i)-200/n,158,400/n,10,w[0][i]===w[0][(i+1)%n]?teal:pale)
        });
        stage('One row · scaled skew '+(v%2),'Dots mark defect edges. Green marks a repeat of A at the next date. All other edges flip A.',phase,
            w[0][idx]===w[0][(idx+1)%n]?'A repeats on this edge.':'A changes sign on this edge.',s,179);
        head='Probability of an A repeat';theory='The lower and upper bounds are exact for the whole law. The color strip above shows one selected component.';
        bars('diagram',['Lower','Selected','Upper'],[1/v,1/v+frac(z.v)/2,1/v+frac(z.limit)/2],[teal,purple,teal]);
        res='Exact AA′ = '+z.x[4];note='At the upper endpoint, any additional repeat would require fewer B repeats than the overlap inequality permits.';
        machine='Two distinct costs';scope='Row count includes the chosen sign thresholds before uniform phase and the final fair sign. The number of rows need not be minimal.';
        bars('resources',['Order','Rows'],[n,z.plans.length],[teal,purple])
    }else if(mode==='bias'){
        const z=DATA.drift12[d.j],v=d.p,odd=v%2!==0,ok=z.status==='yes';
        h='Which AB values survive?';price=ok?'Order '+z.minimum+' works':'Impossible';
        why='On the minimum-repeat boundary the permissible AB correlation is between −1/p² and 1/p² when p is odd. Even p forces zero.';
        fine='Compare 1/5 and 1/6 under the same scaled bias. The nearest even window has length '+(v-v%2)+'.';
        ribbon();
        stage((ok?'Constructed law':'Zero-bias reference')+' · p = '+v,'The sign table follows one row. AB is the average of the first and third signs multiplied together, over every phase and row.',phase,
            (ok?'Selected plan. ':'Reference only. ')+'At this phase the displayed product is '+(w[0][idx]===w[2][idx]?'+1':'−1')+'.',s,144);
        head='Even-window inequality';theory='Compare the magnitude of p² × AB with its upper bound. The bound drops from one to zero on even denominators.';
        let scale=z.scale==='2/3'?2/3:Math.abs(Number(z.scale));
        bars('diagram',['Magnitude','Upper bound'],[scale,Number(odd)],[purple,teal]);
        res='Requested AB = '+z.x[1];note=ok?'Uniform phase and a common fair sign give the whole law. A positive spin bias is possible only for odd denominators.':'No order can overcome the even-window inequality. Changing the start bias would change the supplied response.';
        machine='Minimum repeat rates';scope='The mean of oriented A is 1/p. Every A repeat on this face is positive after orientation.';
        bars('resources',['A repeats','Defects','Coincidences'],[1/v,1/v,1/v**2],[teal,purple,red])
    }else if(mode==='common'){
        h='The smallest common period';price='24 dates';why='Three different target laws test a single proposed period. One forces a multiple of three. Another forces a multiple of four. The third rules out twelve.';
        fine='Follow the clock to date 12, then 24. The tracks show explicit constructions. A separate exact certificate excludes every possible twelve-date plan for the third law.';
        [3,4,8].forEach((q,v)=>{
            let y=32+44*v;
            s+=tag(27,y+4,'P'+q,n===q?red:ink);
            seq(25).forEach(i=>{s+=rect(51+i*16.6,y-10,14,20,i%q?pale:teal);if(i===t)s+=circ(58+i*16.6,y,5,red);
                if(v===2&&i%4===0)s+=tag(58+i*16.6,y+32,i)})
        });
        w.forEach((v,i)=>s+=tag(98+i*140,188,'ACB'[i]+'   '+(((v[idx]==='+')!==!!pt)?'+':'−'),ink));
        stage('Three separate targets','Green marks return dates. The red markers track the same time on all three clocks.',phase,
            t%24===0?'All three are at phase zero.':t===12?'The eight-date word is halfway through a lap.':'Selected plan '+d.j+' has phase '+idx+'.',s,207);
        head='Testing a common clock';theory='Twelve is the first candidate multiple of three and four. Every constructed row length divides 24.';
        bars('diagram',['First candidate','Sharp period'],[12,24],[red,teal]);
        res='Price of one common period';note='No single target is claimed to need exactly 24. A common period must work for each target with its own preparation.';
        machine='Two independent minima';scope='Fix all twelve A answers and minimize over B,C. Then fix C instead and minimize over A,B. Both lower costs are zero. Plan 22 requires −12/19.';
        bars('resources',['A words','C words'],[4096,4096],[teal,purple])
    }else{
        let v=DATA.examples12.cases[d.j],bad=mode==='outside';
        h=bad?'Where the test stops':'Checking menu 35678';price=bad?'Impossible':'Period '+n+' works';
        why=bad?'The 82 inequalities characterize the region where 5q ≥ 2α. A negative margin needs further tests even if all 82 pass.':'Check 5q ≥ 2α, then test the 82 affine inequalities. A positive result gives a mixture of explicit periodic words.';
        fine=bad?(d.j?'This example is inside the region. An original cut already excludes it.':'The margin is −1/13. A new inequality uses an offset of five and gives −4/13.'):('Here q = '+v.q+', α = '+v.alpha+' and the margin is '+v.margin+'. Every offset is checked after mixing.');
        ribbon();
        stage(bad?'Reference only · plan 22':'Plan '+v.id+' · row '+(d.i+1),'A single component of the positive mixture. Gold tracks the selected phase.',phase,
            bad?'Both rejected targets use this feasible reference for the diagnostic below.':'This row carries weight '+d.wgt+' before choosing a phase and sign.',s,145);
        head=bad?'First separating test shown':'Certified intersection';theory=bad?'The extra test checks 16,384 edges and telescopes on every possible cycle.':'The 82 inequalities are necessary at every order. Eight further walls specify the range of the decision theorem.';
        bars('diagram',['Original cuts','Range walls','Vertices'],[82,8,90],[purple,red,teal]);
        res=bad?(d.j?'A base cut fails':'All 82 pass · lag five fails'):'Exact mixture at every lag';note='The existence of a plan is checked with rational weights. Failing to enter this range alone settles nothing.';
        machine='Size of the proof';scope='Each directed edge records endpoint history and a fresh triple. The proof uses integer inequalities on every edge.';
        bars('resources',['Original edges','Extra test'],[13440,16384],[teal,purple])
    }
 }else

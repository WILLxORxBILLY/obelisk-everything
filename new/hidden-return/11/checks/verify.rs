// Independent site and interval checks. All counts are integers.
fn intervals(w:&[[i32;3]]) {
    let n=w.len();
    let (mut alpha4,mut runs,mut occupied,mut x)=(0,0,0,0);
    let mut buckets=[0;6]; let mut supply=[0;6];
    let cut=|t:usize| w[(t+n-1)%n][1]==w[t%n][1] || w[(t+n-1)%n][2]==w[t%n][2];
    for t in 0..n {
        let [a,c,b]=w[(t+n-1)%n];let [f,d,g]=w[t];
        alpha4+= -2*(c*b+c*g) -2*(1+b*g)+a*g-b*f;
        x+=(g!=d) as usize;
        if c!=d {continue}
        for i in 0..n.div_ceil(2) {
            supply[i]+=(w[(t+2*i+1)%n][0]==d) as i32;
        }
        if g==d {continue}
        let h=(1..=n).find(|j|cut(t+j)).unwrap();
        let [y,_,z]=w[(t+h-1)%n];let [u,_,v]=w[(t+h)%n];
        if z==v && y==v && u!=v {
            runs+=1;occupied+=h;
            let i=(h-1)/2;
            assert_eq!(w[(t+2*i+1)%n][0],d);
            buckets[i]+=1;
        }
    }
    assert!(4*runs>=alpha4 && occupied<=x);
    for i in 0..6 {assert!(buckets[i]<=supply[i])}
    for j in 0..7 {
        let penalty:i32=(0..j).map(|i| 2*(j-i) as i32*supply[i]).sum();
        assert!((occupied as i32)+penalty >= (2*j+1) as i32*runs)
    }
}
fn odd(m:usize,hi:bool){
    let n=2*m-1; let mut totals=[0i64;10];let mut corr=vec![0i64;n];
    for row in 0..m {
        let h=2*row+1;
        let mut w=vec![[-1i64,1,-1];n];
        for t in 1..n {
            w[t][1]=-w[t-1][1];w[t][2]=if t==h {w[t-1][2]} else {-w[t-1][2]};
        }
        w[h%n][0]=1;
        let j=if hi {(row+1)%m} else {(row+m-1)%m};
        if j!=0 {w[2*j][0]=1}
        for t in 0..n {
            let [a,c,b]=w[t];let [x,y,z]=w[(t+1)%n];
            for (v,d) in totals.iter_mut().zip([a*c,a*b,c*b,b*z,a*x,c*y,a*z,c*z,b*x,b*y]) {*v+=d}
            for k in 0..n {corr[k]+=a*w[(t+k)%n][1]}
        }
    }
    let r=m as i64;let unit=r*n as i64;let k=2-r;let b=if hi {-k} else {3*k};
    assert!(corr.iter().all(|&t|t==k));
    let mut expect=[k,b,-r,2*r-unit,unit-4*r,2*r-unit,2*r-b,-r,-2*r-b,r-2*k];
    if !hi {expect[4]=totals[4]}
    assert_eq!(totals,expect)
}
fn main(){
    let mut count=0;
    for n in 1..=6 {
        let mut w=vec![[0;3];n];
        for code in 0..(1<<3*n) {
            for (j,v) in w.iter_mut().flatten().enumerate() {*v=2*((code>>j)&1)-1}
            intervals(&w); count+=1;
        }
    }
    for m in 2..=50 {odd(m,true);odd(m,false)}
    println!("Rust: {count} cyclic words, 98 endpoint plans, all offsets checked");
}

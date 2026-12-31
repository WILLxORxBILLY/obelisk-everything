// Independent integer replay, including lag windows longer than the input word.
fn windows(){
    let mut count=0;
    for p in 1..=8 {
        for j in 0..(1<<2*p) {
            let sign=|i:usize| 2*((j>>i)&1)-1;
            let a=|i:usize|sign(i%p);
            let b=|i:usize|sign(p+i%p);
            let mut x=[0i32;8];let mut y=x;
            for n in 1..=16 {
                let mut cost=0;
                for i in 0..p {
                    x[i]+=a(i+n-1);
                    y[i]+=(a(i+n-1)+a(i+n)+b(i+n)-b(i+n-1))/2;
                    if n%2==0 {
                        let left=x[i]-1;
                        let right=left+a(i+n)-a(i);
                        assert!(2*(y[i]-1)*right>=a(i)*b(i)+a(i+n)*b(i+n));
                    }
                    cost+=(y[i]-1)*(x[i]+a(i+n)-1);
                }
                assert!(cost>=0);count+=1;
            }
        }
    }
    println!("Rust: {count} cyclic trapezoid checks");
}
fn density(p:usize){
    let n=if p%2==1 {p} else {2*p};
    let mut totals=[0i64;10];let mut lag=vec![0i64;n];
    for j in 0..p {
        for first in [-1i64,1] {
            // Generate A at one slot directly from the incoming and outgoing edges.
            let mut w=Vec::new();
            let mut x=first;
            for i in 0..n {
                let t=i%p;
                let a=if x==1 {
                    if t==1 || (t+p-1)%p<=j {1} else {-1}
                }else if t==0 || t>j {1} else {-1};
                w.push([a,if t==0 {-1} else {1},a*x]);
                if t>0 {x=-x}
            }
            assert_eq!(x,first);
            for i in 0..n {
                let [a,c,b]=w[i];let [u,v,z]=w[(i+1)%n];
                assert_eq!(a+u+z-b,1-c);
                for (s,f) in totals.iter_mut().zip([a*c,a*b,c*b,b*z,a*u,c*v,a*z,c*z,b*u,b*v]){*s+=f}
                for t in 0..n {lag[t]+=a*w[(i+t)%n][1]}
            }
        }
    }
    let r=p as i64;let m=2*n as i64/r;
    let u=2*(r-1);
    assert_eq!(totals,[r-2,0,u,(r-2).pow(2),2*r-r*r,r*r-4*r,-u,-u,u,2*(r-3)].map(|i|m*i));
    assert!(lag.iter().all(|&v|v==totals[0]));
}
fn exclude(){
    // Independent recurrence: enumerate C, keep A,B in the path state.
    let k=[-23,-21,-8,-12,-1,-6,-1,0,1,-6,1,-2];
    let ab=[(-1,-1),(-1,1),(1,-1),(1,1)];
    let mut best=i32::MAX;
    for code in 0..4096 {
        let c=|i:usize| 2*((code>>(i%12))&1)-1;
        let mut d=[[1_000_000;4];4];
        for i in 0..4 {d[i][i]=0}
        for i in 0..12 {
            let field:i32=(0..12).map(|j|k[j]*c(i+j)).sum();
            let mut f=[[1_000_000;4];4];
            for (s,&(a,b)) in ab.iter().enumerate(){
                for (t,&(x,y)) in ab.iter().enumerate(){
                    let edge=127+a*field+2*a*b-78*c(i)*b+76*b*y+35*c(i)*c(i+1)+31*a*y-76*c(i)*y-27*b*x;
                    for h in 0..4 {f[h][t]=f[h][t].min(d[h][s]+edge)}
                }
            }
            d=f;
        }
        for h in 0..4 {best=best.min(d[h][h])}
    }
    assert_eq!(best,0);
    println!("Rust: all 4096 C words, A,B minimum 0");
}
fn main(){
    windows();exclude();
    for p in 5..=60 {density(p)}
    println!("Rust: both parity constructions at every offset p=5..60");
}

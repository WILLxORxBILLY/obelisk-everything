// Direct signed mass propagation. No prefix Laplacian or matrix library.
fn delta(n:usize,a:usize,b:usize)->Vec<i64>{
    let mut x=vec![0;n*n];
    for i in 0..2 { for j in 0..2 {
        x[(a+i)*n+b+j]=if i==j {1} else {-1};
    }}
    x
}
fn obs(x:&[i64],n:usize,k:usize)->i64{
    x.iter().enumerate().filter(|(i,_)|i%n<=k).map(|(_,q)|q).sum()
}
fn step(x:&[i64],n:usize)->Vec<i64>{
    let mut y=vec![0;n*n];
    for a in 0..n {for b in a..n {
        for (i,j) in [(a+1,b),(a.wrapping_sub(1),b),(a,b+1),(a,b.wrapping_sub(1))] {
            let k=if i>=n||j>=n {a*n+b} else {i.min(j)*n+i.max(j)};
            y[k]+=x[a*n+b];
        }
    }}
    y
}
fn main(){
    let mut tested=0;
    for n in 3..=18 {
        let m=n-1;
        for a in 0..m {for b in a+1..m{
            let mut x=delta(n,a,b);
            for t in 0..=m-1 {
                let mut choose=1;
                for k in 0..m {
                    let q=obs(&x,n,k);
                    if t<b-a || (t+b-a)%2==1 {assert_eq!(q,0);}
                    if t==b-a {
                        if k>=a&&k<=b {
                            assert_eq!(q,choose);
                            choose=choose*(b-k) as i64/(k-a+1) as i64;
                        } else {assert_eq!(q,0);}
                    }
                    tested+=1;
                }
                x=step(&x,n);
            }
        }}
    }
    let mut cert=[(0i64,0i64);10];
    let mut j=0;
    for a in 0..5 {for b in a+1..5{
        let mut v=delta(6,a,b);
        let mut sum=0;
        for t in 1..=6{
            v=step(&v,6);
            if t==2 {sum-=3*(obs(&v,6,1)+3*obs(&v,6,2)+obs(&v,6,3));}
            if t==4 {
                sum+=obs(&v,6,2);
                cert[j].0=obs(&v,6,0)-obs(&v,6,4);
            }
            if t==6 {cert[j].1=obs(&v,6,0)-obs(&v,6,4);}
        }
        // 6 X_04 = -3 (scaled readings y21+3y22+y23) + scaled reading y42.
        assert_eq!(sum,if a==0&&b==4 {6} else {0});
        j+=1;
    }}
    for (u,v) in cert {assert_eq!(3*v,23*u);}
    let mut v:Vec<i64>=delta(6,0,4).iter().zip(delta(6,0,2)).zip(delta(6,2,4))
        .map(|((&x,y),z)|248*x-24*(y+z)).collect();
    let mut norm=0;
    for t in 1..=4 {
        v=step(&v,6);
        for k in 0..5 {
            let w=obs(&v,6,k).abs();
            norm=norm.max(w*4i64.pow(4-t));
        }
    }
    assert_eq!(norm,3*256);
    println!("Rust checked {tested} direct cumulative cells, optimal gain witness and future contrast");
}

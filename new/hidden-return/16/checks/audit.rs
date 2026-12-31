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
use std::collections::BTreeSet;
fn main(){
    let axes:Vec<Vec<i64>>=include_str!("../data/mass.txt").lines()
        .map(|r|r.split_whitespace().map(|v|v.parse().unwrap()).collect()).collect();
    let mut counts:[BTreeSet<Vec<i64>>;5]=Default::default();
    let mut z=[0;10];let mut gap=0;
    for mask in 0..1024{
        let bit=|j:usize| ((mask>>j)&1) as i64;
        let mut x=vec![0;36];let mut n=0;
        for i in 0..6{for j in i..6{
            let row=&axes[n];n+=1;
            let q=row[0]+(0..10).map(|h|bit(h)*row[h+1]).sum::<i64>();
            assert!(q>=0);x[6*i+j]=q;
        }}
        assert_eq!(x.iter().sum::<i64>(),81);
        let mut packet=vec![];
        for t in 1..=6{
            x=step(&x,6);
            let v:Vec<i64>=(0..5).map(|j|obs(&x,6,j)).collect();
            if t<=4{packet.extend_from_slice(&v[..if t%2==1{3}else{2}]);}
            if t==4{counts[1].insert(v.clone());}
            if t==6{
                if mask==0{gap=v[0]-v[4];}
                assert_eq!(v[0]-v[4]-gap,69*(-3*bit(3)+bit(8)-bit(9)));
                counts[2].insert(vec![v[0]-v[4]]);
                counts[3].insert(vec![v[0]]);
                counts[4].insert(v);
            }
        }
        if mask==0{z.copy_from_slice(&packet);}
        for j in 0..10{assert_eq!(packet[j]-z[j],bit(j)*[1,1,1,1,1,1,1,3,1,4][j]);}
        counts[0].insert(packet);
    }
    assert_eq!(counts.map(|c|c.len()),[1024,8,6,14,16]);
    println!("Rust confirmed 1024 mass tables through tick 6, all ten packets and five answer counts");
}

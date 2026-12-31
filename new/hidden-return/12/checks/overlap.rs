// Independent threshold coupling and scaled integer audit.
fn main(){
    let mut count=0;
    for n in 1..=80i64 {
        for a in 0..=n {
            for b in 0..=n {
                // Two neighboring starts. Matching ranks minimize repeats,
                // opposed ranks maximize them. Equality gives a repeated B.
                let mut same=[0i64;2];
                for j in 0..n {
                    if (j<a)==(j<b) {same[0]+=1}
                    if (j<a)==(n-1-j<b) {same[1]+=1}
                }
                assert_eq!(same,[n-(a-b).abs(),(n-a-b).abs()]);
                count+=1
            }
        }
    }
    println!("Rank coupling: {count} pairs of threshold counts");
    let mut edges=0;
    for n in 1..=8 {
        for code in 0..(1<<2*n) {
            let s=|k:usize|2*((code>>k)&1i32)-1;
            let a=|i:usize|s(i%n);
            let b=|i:usize|s(n+i%n);
            let d=|i:usize|(a(i)+a(i+1)+b(i+1)-b(i))/2;
            if (0..n).any(|i| ![0,1].contains(&d(i))) {continue}
            for i in 0..n {
                let g=(a(i)-a(i+1)+b(i)+b(i+1))/2;
                let x=a(i)*b(i);
                let rep=i32::from(b(i)==b(i+1));
                if d(i)==1 {
                    assert_eq!(g.abs(),1);
                    assert_eq!(2*rep,a(i)+a(i+1));
                }else if x==1 {assert_eq!(g.abs(),2*rep)}
                else {assert_eq!((g,rep),(0,1))}
                let r=(1-d(i))*g.abs();
                for p in 0..=10 {
                    let l:i32=(1..=p).map(|j|d(i+11*n-j)).sum();
                    for q in 0..=10 {
                        let h:i32=(1..=q).map(|j|d(i+j)).sum();
                        assert!(g*(l-h)<=r+l*(l-1)+h*(h-1)+d(i)*(l+h));
                        edges+=1
                    }
                }
            }
        }
    }
    println!("Overlap constraints: {edges} cyclic edge checks, including repeated slots");
}

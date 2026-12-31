// Arithmetic independent of the generating code. Also checks the overlap charge
// on every short cyclic pair that satisfies the length-p window condition.
use std::io::{self,Read};
fn verify(n:usize,p:usize,a:&[i64],b:&[i64],d:&[i64]){
    let charge=|i:usize, l:usize, r:usize|{
        let prev:i64=(1..=l).map(|j|d[(i+n-j)%n]).sum();
        let next:i64=(1..=r).map(|j|d[(i+j)%n]).sum();
        let u=(i+1)%n;
        let g=(a[i]-a[u]+b[i]+b[u])/2;
        let slack=(1-d[i])*g.abs()+prev*(prev-1)+next*(next-1)+d[i]*(prev+next)-g*(prev-next);
        assert!(slack>=0);slack
    };
    let mut total=0;
    let mut adjacent=0;
    let l=(p-1)/2;let r=p-1-l;
    for i in 0..n {
        if d[i]+d[(i+1)%n]==2 {
            adjacent+=1;
            for j in 2..=p {
                assert_eq!((b[(i+n+j-p)%n],b[(i+j)%n]),(-1,1));
            }
        }
        total+=charge(i,l,r)+charge(i,r,l);
    }
    assert!(total>=4*(p as i64-3)*adjacent);
}
fn census(){
    let mut valid=0;let mut positive=0;
    for n in 2..=10 {
        for code in 0..(1<<2*n) {
            let s=|i:usize|2*((code>>i)&1i64)-1;
            let a:Vec<_>=(0..n).map(s).collect();
            let b:Vec<_>=(n..2*n).map(s).collect();
            let d:Vec<_>=(0..n).map(|i|{
                let j=(i+1)%n;
                (a[i]+a[j]+b[j]-b[i])/2
            }).collect();
            if d.iter().any(|&x|x!=0&&x!=1){continue}
            for p in 5..=n {
                if (0..n).all(|i|{
                    let t:i64=(0..p).map(|j|d[(i+j)%n]).sum();
                    (t-1)*(2*t-2+b[i]-b[(i+p)%n])==0
                }){
                    verify(n,p,&a,&b,&d);
                    if (0..n).any(|i|d[i]+d[(i+1)%n]==2){positive+=1}
                    valid+=1
                }
            }
        }
    }
    println!("Rust checked {valid} short admissible window tables, {positive} with adjacent defects");
}
fn replay(){
    let mut text=String::new();io::stdin().read_to_string(&mut text).unwrap();
    let mut words=text.split_whitespace();
    let mut count=0;
    while let Some(v)=words.next(){
        let p=v.parse::<usize>().unwrap();
        let n=2*p;let den=p as i64;
        let h=words.next().unwrap().parse::<i64>().unwrap();
        let mut cross=vec![0i64;n];
        let mut stats=[0i64;10];
        let mut adj=0;
        for _ in 0..p{
            let mut read=||words.next().unwrap().chars().map(|t|if t=='+' {1i64}else{-1}).collect::<Vec<_>>();
            let a=read();let c=read();let b=read();
            let d:Vec<_>=c.iter().map(|&t|(1-t)/2).collect();
            assert_eq!(d.iter().sum::<i64>(),2);
            verify(n,p,&a,&b,&d);
            for i in 0..n{
                let j=(i+1)%n;
                assert_eq!(a[i]+a[j]+b[j]-b[i],2*d[i]);
                adj+=d[i]*d[j];
                let [x,y,z]=[a[i],c[i],b[i]];let [u,v,w]=[a[j],c[j],b[j]];
                for (total,m) in stats.iter_mut().zip([x*y,x*z,y*z,z*w,x*u,y*v,x*w,y*w,z*u,z*v]){*total+=m}
                for k in 0..n{cross[k]+=x*c[(i+k)%n]}
            }
        }
        let l=(den-1)/2;let delta=h*(den*den-3*den+2-2*l*(den-1-l)-2*(den-3));
        let b=den%2;let u=2*(den-1);
        let expected=[den-2,b,(den-2)*b+u,(den-2)*(den-2)-delta,2*den-den*den+delta,
                      den*den-4*den+4,b-u-delta,(den-2)*b-u,b+u+delta,(den-2)*b+2*(den-3)+4];
        assert_eq!(stats,expected.map(|s|2*s));
        assert_eq!(adj,2);
        assert!(cross.iter().all(|&t|t==stats[0]));
        count+=1;
    }
    assert_eq!(count,72);
    println!("Rust checked {count} endpoint plans at all lags including independent scaled integer moments");
}
fn main(){census();replay()}

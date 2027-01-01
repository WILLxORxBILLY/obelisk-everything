//! Audit only. Neither prior controller data nor output columns enter synthesis.
mod fast { include!("generated.rs"); }
mod general { include!("reference.rs"); }
fn bit(x:u8,y:u8)->bool {
    fast::ROWS.iter().enumerate().fold(false,|s,(i,r)|s^((x>>i)&1==1 && (r&y).count_ones()%2==1))
}
fn main(){
    assert_eq!((fast::P,fast::GRAM,fast::ROWS,fast::AXES),(general::P,general::GRAM,general::ROWS,general::AXES));
    let mut n=0;
    let mut dead=0;
    let mut mask_count=0;
    for s in std::io::read_to_string(std::io::stdin()).unwrap().lines(){
        let (word,expected)=s.split_once(' ').unwrap();
        let mut c=[0;4];
        let mut grade=128;
        let mut flag=false;
        for k in word.bytes(){
            let a=(k-b'A') as usize;
            assert!(fast::allows(c,flag,a));
            if a<4{c[a]+=1;grade^=fast::AXES[a]}else{flag=true}
        }
        let paid=c.iter().sum::<u8>();
        let yes=fast::admissions(c,flag);
        assert!(!fast::trap(c));
        assert!(!fast::allows(c,flag,5));
        for i in 0..5{
            n+=1;
            let hit=bit(grade,fast::AXES[i]);
            let legal=if i==4 {paid==4&&!flag&&!hit}
                      else {hit&&c[i]<2&&(paid<4||flag)};
            let mut d=c;
            if legal&&i<4 {d[i]+=1}
            let trap=d[0]==2&&d[2]==2&&d[1]!=1&&d[3]!=1&&(d[1]==0||d[3]==0);
            if legal&&trap{dead+=1}
            assert_eq!(fast::trap(d),trap);
            assert_eq!(general::trap(d),trap);
            assert_eq!(legal&&!trap,yes[i]);
            assert_eq!(yes[i],general::allows(c,flag,i));
            assert_eq!(yes[i],expected.as_bytes()[i]==b'1');
            mask_count+=usize::from(yes[i]);
        }
    }
    assert_eq!((n,dead,mask_count),(1155,18,230));
    println!("Rust Gram-pair cross-check {n} offers, {mask_count} admitted, {dead} rejected solely for trap.");
}

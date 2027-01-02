S='<scratch>/shape/'
a=open(S+'a.lean').read(); j=a.index('open Finset Filter Topology')
names="mem_upTo pair_other W_succ finite_iff_shape total_shape shape_total walls edge_iff_flat line_angles triangle_of_total total_of_triangle corners edge_iff_half_turn other_is_hyperbolic one_x_one_y".split()
rest=''.join(open(S+x+'.lean').read() for x in 'bcde').replace("theorem triple {p q r : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q) (r0","theorem triple {p q r : ℝ} (r0").replace("triple (by linarith : 0 ≤ 2 * P x) (by linarith : 0 ≤ 2 * P y) (by linarith : 0 ≤ 2 * P (x + y)) h3","triple (by linarith : 0 ≤ 2 * P (x + y)) h3")
open(S+'ShapeOfWhatIsMade.lean','w').write(a[:j]+open(S+'header.txt').read()+a[j:]+rest+"end Shape\n"+"\n".join("#print axioms Shape."+n for n in names)+"\n")

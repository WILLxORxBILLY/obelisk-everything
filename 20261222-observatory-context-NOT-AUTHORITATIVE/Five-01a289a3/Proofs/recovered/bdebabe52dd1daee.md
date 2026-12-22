# How the pair graph recognizes affine equalities

In the setting of a corrected chart, let O be the identifiable ordinary class. For each vertex take the set of points in O adjacent to it. Keep every proper nonempty set whose complement in O also occurs. Then for x,y,z,w in O,

    x + y = z + w

holds exactly when every retained set meets the list x,y,z,w an even number of times, counting repetitions.

* The ordinary flat is closed under triple sums. If a vertex has a neighbor in O, it is a surviving singular point, since an internal triple of additions is forbidden. If its polar contact set contains all of O then the surviving point is in U, so its actual neighborhood contains all of O as well.
* Therefore the two polar cuts behind any retained complementary neighborhoods are proper, cover O, and cannot overlap. Otherwise take one point in each exclusive part and one in the intersection. Their triple sum belongs to O but has no contact on either side. Thus the observed cuts are exact. Every affine equality gives even parity in all these cuts by bilinearity.
* Conversely every polar character nontrivial on j occurs. Change its representing vector y by j if necessary to make it singular. This leaves the ordinary responses unchanged. The vector and all its ordinary translates pair nontrivially with j, so no singular point among these can be a deletion. Replacing y by y+a+b supplies the complementary cut after the same adjustment. Both cuts are nonempty by translation on O by j.
* The characters nontrivial on j separate every two ambient vectors. If their evaluations all agree, then the evaluations of every remaining character agree too, by adding a character nontrivial on j. Nondegeneracy finishes the argument. Hence parity across the retained cuts suffices.

The choice of j and of the two ordinary representatives a,b occurs only in the proof of separation. The complementary neighborhoods are computed directly from the projected graph. This avoids the closed shared-port route in the canon, which allowed arbitrary permutations of directions and supplied neither the extremal hypotheses nor the complete supporting neighborhoods used here.

The formal transport theorem is Orbit.Chart.affineShadow. It assumes preservation of the pair graph and ordinary class. The latter is read from graph degree as established by the extremal certificate.

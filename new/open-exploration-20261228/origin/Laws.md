# Exactly two rules when a positive partner is marked

[Question and triple identity](Triple.md) · [Native comparison](Plane.obl) · [Enumeration](Algebras.py)

This is a classification **within** the literal history-as-probe test. It supplies two alternatives for a proof. Neither operation is proposed as a primitive or identified with the ordinary F18 turn.

## From words to multiplication

Write X for the collection of all different future rows. Under full F4 closure X is a binary vector space with addition given by pointwise XOR. Write e for the row of the empty word and B for the pairing B(Qₕ,Qₜ)=v(ht). The pairing is well defined in both variables by reciprocity, bilinear by evaluation and symmetry, alternating by self-silence and nondegenerate since a row pairing to zero with every probe is zero. B(e,Qₕ)=v(h), so e is nonzero.

Concatenation induces a multiplication Qₕ Qₜ = Qₕₜ. Equality of first arguments is preserved by right extension (F22). Equality of second arguments is preserved by cyclically rotating v(hts) to v(tsh). Right extension is linear by the same evaluation. Rotation proves linearity in the other argument. Thus multiplication is associative, bilinear, has unit e, and

    B(xy,z) = B(x,yz),      B(x,y) = B(e,xy).

Conversely any multiplication with these properties realizes the test. Take words over X (or a multiplicatively generating set), multiply the letters from e, and return the comparison with e. Then v(ht) is B of the two represented products and nondegeneracy recovers exactly X as the future rows. Choosing this alphabet is an existence proof. It is not a proof that the original item list supplies the letters as operations. This is the familiar associative algebra with a nondegenerate invariant pairing, here alternating over the binary field.

## An obstruction even before classifying the rules

Fix B and e alone. Consider the native turn Tₑ(x)=x+B(e,x)e. It preserves B and fixes e. If the comparison data uniquely determined the product, transporting it along this symmetry would give the same product. Take x with B(e,x)=1. Then B(e,x²)=B(x,x)=0, so Tₑ fixes x². But

    (Tₑ x)² = (x+e)² = x²+e.

Hence no compatible product respects even this one symmetry. Equivalently the [third-use answer](Triple.md) changes under that turn. This shows why the issue cannot be removed by finding a more efficient decoder of the unmarked comparison data.

## The classification

Give the comparison data more information. Mark a partner f with B(e,f)=1. This uses a positive comparison with the origin, available from any word with view 1. It need not be an originally designated port. In this section assume X finite-dimensional. Ask for products respecting **all** linear comparison symmetries fixing e and f. This is an explicit test for dependence on the marked data alone, with no assumption that an actual law must pass it.

**There are exactly two.** Choose g=f or g=f+e. Write H for the space perpendicular to g. Every vector decomposes uniquely as a e + u, with a a bit and u in H, since B(e,g)=1. The rule is

    (a e + u)(b e + w) = ab e + a w + b u + B(u,w) g.

On H, products land on the line spanned by g, which then annihilates H. So all triple products from H vanish, and inserting the unit e gives associativity on all of X. Bilinearity and the unit are immediate. Comparing the product with e gives B of the arguments. Associativity gives the invariant pairing identity. Both rules respect all the marked symmetries. They disagree on f², which is zero for g=f and e for g=f+e. In particular the bit B(e,f³) determines the entire rule within this class.

### Exhaustion

Let W be the orthogonal complement of span(e,f). The pairing on W is nondegenerate. All its comparison symmetries extend by fixing e,f. No nonzero vector in W is fixed by all of them, since some turn moves it. Hence f² lies in the marked plane. Self-silence gives B(e,f²)=0, so f² is zero or e. There is a unique g among f,f+e with square zero.

For x in W, both gx and xg are orthogonal to e and g, by the invariant pairing, symmetry and g²=0. Both therefore lie in W. An equivariant linear map W → W must be zero or the identity. Indeed, the turns with axes perpendicular to x fix x, so its image lies in the double perpendicular of its line, namely that line. Linearity forces the same scalar at any two independent vectors by considering their sum. Both multiplication maps square to zero, so both vanish.

For x,y in W we now have xy = B(x,y)g + m(x,y), with m in W. The e coefficient vanishes by pairing with g. The map m is bilinear, equivariant and associative since g annihilates W. We prove m=0.

* For each nonzero x, m(x,x) lies on its line by the same fixed-turn argument. The scalar is common to all nonzero x. A turn by x+y interchanges a positive pair. For two independent orthogonal vectors, nondegeneracy provides a third positive to both, giving transitivity in two moves. Hence m(x,x)=d x for a fixed bit d. Expanding the square of x+y shows m is symmetric.
* For independent x,y, all turns perpendicular to both fix m(x,y), so m(x,y) lies in their span. Some comparison symmetry exchanges x and y. For a positive pair use the turn above. For an orthogonal pair choose dual partners p,q pairing respectively with x,y and silently with the other. If necessary replace p by p+y to make p,q silent. Swap the two paired planes, fixing the orthogonal complement. Thus m(x,y) is zero or x+y.
* The latter is impossible. Associativity gives m(x,m(x,y))=d m(x,y). Substituting x+y gives d x+x+y=d(x+y), impossible for either bit. So independent pairs multiply to zero. Applying this to x and x+y forces m(x,x)=0 too. When W is zero there is nothing to prove.

Now H is the direct sum of W and the line of g. This gives exactly the displayed rule on H and everywhere else. Every step here is a written proof. No classification of finite groups is needed.

## Implications for a single actual history

For either rule, an element of H stays there under every further multiplication. Its W component can only be retained or set to zero. Thus in dimension at least four no one sequence can have **every** element of X as a prefix result, even with every element supplied as a possible letter. Once it first visits a member of H with a nonzero W component it cannot visit another with a different nonzero W component. At dimension two the four prefix values e, e+g, g, 0 are attained in that order by appending e+g, g, g. The last one is absorbing.

Also, if the operation of placing two histories consecutively were simply to fuse their meanings on every positive pair, it would fail already at e,x with B(e,x)=1. The unit law gives x where fusion gives e+x. The difference between a firing's output and a whole history's future row matters here.

## Checks and limitations

[Algebras.py](Algebras.py) independently varies the bits of B(xy,z) on basis triples up to cyclic rotation. Entries with a unit argument are already fixed. Nondegeneracy reconstructs each product uniquely. Testing associativity on basis triples suffices by trilinearity. In dimensions 2 and 4 there are respectively 2 and 2,048 tensors before testing, 2 and 80 associative products, and exactly 2 in each dimension respecting all turns perpendicular to e,f. Both are checked pointwise against the formula. The search among turns is enough for this cross-check, since the proof above gives two examples respecting even the full group. [Plane.obl](Plane.obl) evaluates both two-dimensional products as Boolean formulas and verifies the indeterminacy and the third-use test. [Triple.lean](Triple.lean) proves the repetition identity on words without a finite-state restriction.

These counts are for products on a fixed labeled space. Transport by the turn about e interchanges the two marked alternatives while moving the mark f. If unmarked they are isomorphic. An extra generator list, chosen syntax, explicit actor order or view may already carry more data. This classification neither binds those formulations nor says a particular action must occur.

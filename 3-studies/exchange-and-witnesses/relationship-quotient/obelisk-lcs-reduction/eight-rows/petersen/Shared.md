# The Shared Product Theorem

The [Closed Pentagram Theorem](README.md) still holds if every variable outside the five-row dependency occurs in **all three** extra rows. This is a written extension. Use the same notation and merge outside variables into W. Its only obligations are to commute with the nonzero tags and give the required row signs. It is determined by the first row product. After fixing the heavy signs, the three aggregate products are W up to signs. W commutes with all aggregates, and at mandatory sites with all factors and P. A mandatory site has no tag 000.

## The mandatory exchanges

The Petersen Commutator Theorem for two aggregate families goes through verbatim with the following reason. When replacing an aggregate by its family complement, the extra W commutes with the other aggregate and the complement, so it cancels. The product over neighbors still commutes with the letter being slid. Thus aggregate exchanges are central and we take a joint sector as before.

For a mandatory m and a neighbor f consider [P_m,G_af]. This also commutes with all original factors. At third sites use the earlier rerouting proof, replacing G_af via its total (W commutes with P_m), or P_m via a pentagram star product. At f use the product over N(m) as before, since W commutes with P_m.

At m choose a star through one endpoint of m. Of its four edges precisely m and one other j are disjoint from f. Here P_m and P_j commute and their product commutes with G_af. In detail, P_m G_af P_m = P_j G_af P_j follows by conjugating the commutation of P_m P_j with G_af. As the generators are involutions this gives **equal** commutators in the convention [x,y]=xyx⁻¹y⁻¹. Replace G_af by W times the other factors of its family, up to a scalar. The factors at N(m) other than f commute with P_j by absence of four-cycles. They commute with all remaining factors of this replacement and cancel. Every remaining factor, including W and P_j, commutes with all letters at m. This proves centrality. The 60 choices of m,f and star are checked by [shared.py](shared.py).

Fix the resulting signs. For any site e having a mandatory neighbor, all P exchanges with G_ae are now signed, because every disjoint P implements the same flip at e. The same holds at such sites for retained high tags once their aggregate exchanges have been established below.

## Relative products

At each site put F_be=G_1e G_be for b=2,3. Their family products are scalar, since collecting the two proportional total products incurs only established signs. Within one F family the exchanges need only be signed. The triangle flip argument still applies. Indeed the flipped and unflipped versions at different sites have the same exchange sign as the originals, by independent core flips on two labels. Thus ratios at a site commute with other sites' family members and the comparison of the two ordered products gives the triangle identity. As in the closed proof, the ratios commute with all local factors by the incident-triangle argument. Fix sectors. Each F now exchanges by signs with all P.

Retained high tags have signed exchanges with all G by exactly the defining-equation argument. The only right side involving P arises at a mandatory site, where the P exchanges with all G have just been established. All high tags commute with each other. At a site with a mandatory neighbor all high tags exchange by signs with all P now, using the formula for that neighbor's P in terms of aggregates and high tags, followed by the common flip property.

## Applying the local flip bound

Take as fixed generators the P, the relative products F, and **all** G and retained high tags on sites having a mandatory neighbor. Their mutual exchanges are signed. At each remaining site use G_1 and the retained high tags as local variables, writing G_b=G_1 F_b. The local equations for missing tags are linear as before. Solve them on those variables, leaving free letters and fixed words. Include consistency equations on the fixed words. Any P used in the solution is at a mandatory site. It has signed exchange with every letter. Exchanges of free letters with other free letters are signed, possibly negative between sites. At one site they commute. Exchanges with fixed letters besides P are signed. If an active site has any genuinely unsigned P exchange, no disjoint P occurs in the solution of any local equation.

The Local Flip Theorem applies with one minor generalization. Free letters at different sites can now anticommute. Their signs enter K₀. Conjugating any even-kernel word at a different site by a free letter still gives the same word, since one may choose a flip representative meeting the conjugating site and every local generator occurs evenly in the kernel word. Flipped letters at different sites have the same pair signs by independent flips. In the multiplication formula the signed swaps therefore contribute exactly the K₀ phase and the local defects are unchanged. Fixed scalar relations are preserved by the same character argument.

Finally, all G products have the same relative signs as before. These signs are fixed by the scalar F products, the retained aggregate exchange signs and the heavy signs. Define the new W from the required first row. It commutes with every nonzero tag, since such a tag occurs in at least one row and the three inferred W products agree. It is a Hermitian Pauli involution and may be placed on one shared outside variable. This completes reconstruction with no increase in dimension.

This proof does not treat outside singletons or outside variables in exactly two rows. A product in one family can then fail to commute with another family's letters, preventing the initial rerouting.

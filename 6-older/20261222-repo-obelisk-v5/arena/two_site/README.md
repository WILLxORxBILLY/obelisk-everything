# Driving one setpoint and reading the other

**For some cells, the transfer from one setpoint to the other has non-real zeros, on every connected arena host at four bins. A chain or tree with positive masses and conductances, driven and read at single nodes, has only real zeros. So no such rival reproduces those transfers.** That rival class is restricted.
- The flat sheets, the tables and the cylinder have non-real zeros at the same cells.
- Which cells have them depends on the host and the diagonal convention.
- The pattern across cells does not single out the cone.
- A block chain with signed couplings reproduces every fixed-port history of a finite self-adjoint host, by a hand proof (block Lanczos) in the [pairing theorem](../../reviews/research-frontiers/pairing-theorem.md#different-send-and-receive-ports-a-block-chain-is-exact-on-the-reachable-space).

The single-port ceiling ([OPEN](../../OPEN.md#what-the-december-5-research-team-established)) covers a port where the drive and the read coincide. This page covers the case that OPEN.md lists as outside the theorem: a drive at one place and a read at another, within one cell.

## The transfer

A cell with exterior bins (i, j), i > j, has its setpoints on the surface bins (j, j) and (i, i).

Every pad here is a single site, so it matches the point pads of the tree statement.
- **Two-sided hosts:** the pad is one surface half on one sheet, exterior or interior. The two halves of a surface bin are not linked, so a pad made of both halves sums two sheets. A positive chain with two-node pads can have non-real zeros, so such a pad is outside the tree statement.
- **Tables and the cylinder:** the pad is the surface bin itself.

Heat enters pad P and is read at pad Q:

    W(s) = χ_Qᵀ M (sM + L)⁻¹ M χ_P,

where M holds the site volumes and L is the link Laplacian. The numerator of W is computed exactly by rational evaluation and interpolation, after cancelling its common factors with det(sM + L). Its distinct real zeros are counted exactly with a Sturm sequence.

## Why trees have real zeros

By Cramer's rule, the (P, Q) cofactor of sM + L is, up to sign, the product of the conductances on the path from P to Q times the determinant of sM + L restricted to the vertices off that path. On a tree, removing the path leaves subtrees grounded where they touched it. Their pencil sM′ + L′ is symmetric with L′ positive semidefinite, so its zeros are real and nonpositive. The script also checks 200 random positive trees.

## Results at n = 4

Each entry is the number of distinct non-real zeros for the cell with setpoints on surface bins (a, b).

| Host (pad sheet) | (0,1) | (0,2) | (0,3) | (1,2) | (1,3) | (2,3) |
|---|---:|---:|---:|---:|---:|---:|
| OrderedTable | 2 | 2 | 0 | 4 | 2 | 2 |
| FlatMeridian (either sheet) | 0 | 2 | 0 | 4 | 2 | 0 |
| MatchedCylinder | 0 | 2 | 0 | 4 | 2 | 0 |
| WeightedTable | 0 | 2 | 0 | 4 | 2 | 0 |
| OrderedTableHalfDiagonal | 0 | 2 | 0 | 4 | 2 | 0 |
| Cone3D, exterior sheet | 2 | 2 | 0 | 4 | 2 | 2 |
| Cone3D, interior sheet | 0 | 2 | 0 | 4 | 2 | 0 |
| Cone3DExactArea, exterior sheet | 2 | 2 | 0 | 4 | 2 | 2 |
| Cone3DExactArea, interior sheet | 0 | 2 | 0 | 4 | 4 | 0 |

The pattern across hosts:
- The cell on bins 1 and 2 has non-real zeros on every host.
- The cell on bins 0 and 3 has only real zeros everywhere.
- The exterior sheets of both cones match the plain ordered table cell for cell. The flat sheets, the cylinder and the half-diagonal tables match the cones' interior sheets, except at cell (1,3) under integrated areas.

MonotoneNull has no links and is omitted.

## Provenance

Two reviewers in the December 5 deep review found the Cone3D(4) non-real zeros independently, using pads made of both surface halves ([record](../../reviews/2026-12-05/deep-review.md)).
- One counted the zeros exactly by interpolation and Sturm.
- The other located them in high precision at −4.382 ± 0.519i and −1.019 ± 0.303i.
- An independent verifier then pointed out two limits of that evidence: the claim had been checked for one cell only, and two-half pads sit outside the tree statement.
- This script uses single-site pads, covers all six cells, and runs on every host.

## What it does not settle

- **Flat and cylindrical rivals.** Whether a two-site transfer separates the cone from them is open.
  - Against an unrestricted rival it cannot: the block chain of the [pairing theorem](../../reviews/research-frontiers/pairing-theorem.md) reproduces it.
  - The next comparison is another declared restricted class, such as positive planar networks with the two setpoints as boundary nodes.
  - One tool for that comparison is classical two-port RC synthesis, with Curtis–Ingerman–Morrow theory for the static limit.
- **Behaviour near A.** How the complex zeros move as cells approach A is open.
- **Physical access.** Whether a cell can drive at one setpoint and read at the other is open, as it is for every instrument here.

## Run it

```sh
python3 arena/two_site/zeros.py --check
```

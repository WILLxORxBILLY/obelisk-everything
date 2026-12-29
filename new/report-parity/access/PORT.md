# What one side of a meeting can learn

**An indefinitely repeated, reversible exchange can hide a specified marking forever.** In [Port.lean](Port.lean) both participants change on every meeting of the exhibited runs. Every meeting is positive. The receiver gets enough information to reconstruct every comparison allowed by this interface. Even its entire infinite sequence of private states and incoming messages fails to determine the other item's original marking or its current marking at any specified time.

## The two inputs

Use the [six-site pair geometry](ACTORS.md). Name four grid sites $00,01,10,11$ and two end sites $E_0,E_1$. The specified marking of a pair is one exactly when it contains $E_1$. The five edges from $E_1$ to the other sites form the complete positive start of [the five-name example](SYMMETRY.md). Their positive products give all remaining pairs. The marking is the same extra marking there, one on the five starts and zero on the other ten pairs. The geometric identification is by hand. The Lean example works directly on the six sites.

The sender's entire state is an actual pair $\{p,E_h\}$ for grid site $p$. Its bit $h$ is the endpoint of the item. The seven named contacts are the six pairs within the grid and $\{E_0,E_1\}$. Two equally long positive histories start at $\{00,E_0\}$.

| Contacts in order | Intermediate pair | Final pair | Mark |
|---|---|---|---:|
| $00$–$01$, $01$–$11$ | $\{01,E_0\}$ | $\{11,E_0\}$ | 0 |
| $E_0$–$E_1$, $00$–$11$ | $\{00,E_1\}$ | $\{11,E_1\}$ | 1 |

These histories precede the receiver's involvement. It starts in the same private state in both cases. Someone supplied the old contact lists could distinguish them.

## What goes across the port

The proof imports the original `Expr`, `after`, `future`, `meet`, `meets` and `inside_stays_inside` from `c84066ae:obl-20261223/checks/Obl.lean`, lines 346–404. Each side takes what the other puts out, using the two states **before** the meeting.

The sender puts out $p$. These two bits are precisely its comparisons with row one and column one. They determine the answers for all seven contacts (`encoded`, `honest`). The sender takes a named contact by the actual pair turn. At a positive comparison it takes symmetric difference with the contact, otherwise it stays put (`actual_turn`). Grid contacts change only $p$. The end contact changes only $h$. Thus for **every** future list of contacts the two inputs have the same port outputs (`futures`).

The source sovereignty theorem now gives identical receiver states after any number of meetings for **every** receiver using these ports, including adaptive receivers with arbitrary private memory (`sovereign`). The outgoing contacts are determined by those states. Theorem `same_record` also includes all incoming messages. The original `recover_iff` rules out a decoder of the starting mark (`no_decoder`). In fact $h$ stays opposite at every time (`opposite`, `no_current_decoder`).

## A continuing reversible exchange

The concrete receiver starts by sending the end pair. It exchanges the end contact with the row indicated by the first incoming bit and XORs the second bit into its memory. The row turn changes the sender's column, while the end turn changes its end site. Each step changes the receiver's actual contact. Theorems `step` and `forever` prove positivity and both changes throughout either run. Each local update at fixed input is an involution. The joint meeting has the explicit two-sided inverse `back` on the whole product state space (`reversible`).

This receiver is an `Expr` controller. Only the sender is required here to follow the pair turn. The exchange supplies no theorem about an execution requiring both private updates to be mutual F18 turns, or about a record exposing the sender's old derivation. The impossibility concerns the **other side**. The sender has its own full item.

## What changes the answer

Allow the additional contact $\{00,E_1\}$. Its comparison with either final input in the table is exactly that input's mark (`named`). It lies outside the seven contacts (`outside`). This one test separates these two particular inputs. It makes no promise of one-test decoding on every pair. In particular the seven-contact restriction is a choice of interface for a counterexample. It is no restriction on the full attainable geometry.

## Check

Lean 4.36.0. With the original `Obl.olean` on `LEAN_PATH`, run `lean -j2 -DwarningAsError=true Port.lean`. Exit 0. The [18 axiom reports](logs/Port.log) use only standard Lean axioms. The original `Obl.lean` has SHA-256 `83bd7b9f3df08cb479b63b4461accd763b284663871377ae4fc34f97d12b8bb5`.

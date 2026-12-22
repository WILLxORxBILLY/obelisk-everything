# W2-02: Location designs for MERIDIAN (end to end)

Agent: wave 2, seat 2. Started 14:57:44 CDT 2026-10-10; written about 15:07. Everything here is PROPOSED unless tagged otherwise. Nothing is a ruling. A is the axiom; V is the score. This file never quotes A's word string (cite RULINGS 12:54) and never names what V's inputs measure (cite "the OS mapping"). It builds on W1-08 (location), W1-07 (leakage), W1-09 (registration) and W1-02 (theory), and adds new host checks.

Not done: no web fetches (external URLs carried from W1-08, still unfetched); no test of Secure Enclave ssh keys; no check of whether uid 502 can browse Time Machine snapshots of uid-501 folders.

---

## 1. Findings

### New host facts (checked this session, 14:58)

- **H1 FACT.** `/Users/founder` is `drwxr-x---+ founder staff` (mode 750, group staff). `~/exports` is `drwxr-xr-x` (755). `~/.hermes` is 700. Every local macOS user has primary group `staff` (gid 20), so **any new standard user created for the closed system could read `~/exports` (which includes this swarm folder and RULINGS.md) and any group- or world-readable file under `/Users/founder`**. Splitting users alone does not hide outer files; the modes have to change too. (`ls -ld`, `id`)
- **H2 FACT.** `williammiller` (uid 501, admin) is in `staff`, so a checker running as uid 501 can read uid 502's group-readable files without sudo. Writing into uid 502's home from uid 501 needs sudo or a hand-off folder. (`ls -ld`; F2 in W1-08 for the other direction: uid 502 is denied `/Users/williammiller/Documents`, and `/Users/williammiller/Desktop` is 700 with an ACL.)
- **H3 FACT.** FileVault is on. That protects data at rest only. It gives no protection between processes of a logged-in user. (`fdesetup status`)
- **H4 FACT.** Time Machine backs up to a local `Seagate` volume (last backup 2026-10-10 14:16; APFS, owners enabled, so permissions are kept). Any outer MERIDIAN file is copied there. Whether uid 502 can browse snapshots of uid-501 folders is not checked: **OPEN**. (`tmutil destinationinfo`, `diskutil info`)
- **H5 FACT.** OpenSSH 10.3p1 and `/usr/lib/ssh-keychain.dylib` are present. git 2.50.1 is present (W1-08 F4). gpg, age and minisign are absent. No `~/meridian` exists yet. iCloud Drive status could not be read as uid 502 (`brctl`: access denied).
- **H6 FACT (record).** Where MERIDIAN's file lives is still a PROPOSAL. 4b settled only that the closed system never sees A's word string. (SYSTEM-BOUNDARY 02:47, l.661)
- **H7 RULED, not ratified.** `MERIDIAN.md` sits at the new repository's root: "board, Will only". The README line under it uses human text and uses A for the score. (ARCHITECTURE-20261009 l.29 and l.32; 10-08 05:16, 05:18, 18:29)

### Carried from wave 1 (each one used below)

- **C1 PROPOSED (W1-08 D1).** On one macOS user, any file Hermes can read the leads can read too. Confidentiality from the leads and access for Hermes cannot both hold. Integrity can, through a signing key the agents cannot use.
- **C2 PROPOSED (W1-08 D2; W1-07 S1).** A hash of MERIDIAN inside is a confirmation oracle unless its salt is out of the leads' reach. The candidate sentence is already readable on uid 502 (02:47 4e).
- **C3 FACT about the theory (MODEL M1).** A is fixed through an invocation, and its label Â may be reworded. So edit versus switch has to be declared; it cannot be read off a diff. V is indexed by invocation (21:24; 23:10 refinement 1).
- **C4 PROPOSED (W1-07; W1-09 R1, R4).** The parts that must be sealed **from Hermes as well as the leads** are the held-out control points, the Kerckhoffs key or rotating case set, and the commitment salt. The registration map goes to the producer, never to the leads (W1-02 T3).
- **C5 PROPOSED (W1-08 F18).** A hash chain written by one user can be rewritten by that user unless its head is anchored somewhere the user cannot write.

### Derived (conditional coherence; premises stated)

- **D1.** *Premises:* C1, C4, H2. *Then:* MERIDIAN's contents divide by **who must read them**, and that division sets the location:
  - **Will-only tier:** salt, held-out control points, Kerckhoffs key, chain anchor, signer list master. A uid-501 700 folder holds this **today** with a real boundary (F2), and nobody loses access they need.
  - **Hermes tier:** L1 text, the L2 standard, the L3 standard, profiles, logs. Hermes must read it, so on one user the leads can read it too. Only signatures protect it today; it gets confidentiality only after Phase 1.
  - **Producer tier:** the registration map and the operative `inv`. Today it can sit in the Will-only tier, because the producer is not running. Once the producer user exists, it gets read access through a group.
  - **Inside tier:** the README and any form files. They are agent-readable by definition.
- **D2.** *Premises:* H1. *Then:* Phase 1 (a separate user for the closed system) must also set `~/meridian` and `~/exports` to 700 (or remove group read from `/Users/founder`), or create the closed-system user with a primary group other than `staff`. Otherwise the split gives nothing.
- **D3.** *Premises:* C5, H2. *Then:* a uid-501 job that records the head hash of `INVOCATIONS.log` in the Will-only tier makes rewriting the uid-502 log detectable, **even with no hardware key**. A signature adds authorship. The anchor alone gives tamper evidence.

---

## 2. Shared mechanics (used by every design)

- **Identifiers.** `inv-NNNN` is a monotonic counter that changes only on a switch of the operative profile and is never reused, even when Will switches back to an earlier profile. `rev` is a content hash that changes on every edit. Every V window and every report type carries `inv` (keeps 21:24 and 23:10 refinement 1).
- **Edit versus switch.** *Switch:* Will changes `OPERATIVE` and records `kind=switch`, and a new `inv` is issued. *Edit:* any other change, recorded as `kind=edit level=1|2|3`. **Default Level-1 policy (a), frozen:** any byte change to L1 is a switch. This removes the risk of a "same A" edit laundering a replacement of A. Policy (b), a declared same-A rewording (M1 allows it), waits for W1d declaration 12. W1-09 R4(c) supplies an evidence test for (b): the edit is a rewording only if no control-point classification flips.
- **Inside registration line.** It is the only MERIDIAN-derived content in the README: `meridian: inv-0007 c:<64 hex> seq:<n>`, where `c = SHA-256("MERIDIAN/v1" ‖ salt_inv ‖ canonical(profile))`. The salt is fresh for each invocation and kept in the Will-only tier. **I propose one commitment per profile, not one per level** (a change from W1-08 R3): it leaks less about which level changed, and per-level `rev`s stay outside. `seq` counts README versions.
- **Receipts.** Hermes sets the README and records it as an external input (Q1). Will appends `inv | README blob hash | repo commit` to `RECEIPTS.log`, signed or anchored. A read-only checker compares hashes only and flags three cases: a README blob with no receipt, a stale `inv` or `c`, and a V stream whose `inv` differs. Changes are detected, not prevented, because guards are down by ruling.
- **Rule for the outward direction.** Never send an outer git object id or an unsalted hash inward (C2).
- **Hermes's copy.** Always a cache stamped `(inv, rev)` and re-verified against the canonical copy before use. Never canonical. This keeps Will's 13:46 "I edit".

---

## 3. Five designs

### Design A: signed outer repository on the agents' user (W1-08 R1, as is)

```text
~/meridian/               uid 502, no remote
  OPERATIVE  profiles/P-xxxx/{L1,L2,L3}.md  INVOCATIONS.log  RECEIPTS.log  .allowed_signers
  git: gpg.format=ssh, commit/tag gpgsign=true, key = Will's ed25519-sk (touch + PIN)
new-repo/README.md        registration line only (+ formal README body, per W2-03)
```
- Who reads: Will, Hermes, and in fact the leads (C1). Who writes: Will, by signed commits. Edit and switch are signed commit trailers; a switch also gets a signed `inv-NNNN` tag. The salt is in **the same uid-502 space**, so the commitment does not hide (C2), unless the salt goes to uid 501, which is then really Design B.
- Today on one user: integrity yes (with the hardware key), confidentiality no. Separate user: becomes Design C.
- Price: cheap. One security key plus about an hour of setup. Will signs at the machine. The weakness: everything Kerckhoffs needs is readable by the leads.

### Design B: tiered vault, Will-only tier in uid 501 (works today)

```text
/Users/williammiller/meridian-vault/        uid 501, mode 700. A real boundary today (F2)
  salts/inv-NNNN.salt                        commitment salts
  heldout/                                   sealed control points, Kerckhoffs case set (W1-07, W1-09)
  map/registration-map.v<k>                  inside symbols -> outside content (W1-02 T3); to the producer later
  anchors.log                                head hash of ~/meridian/INVOCATIONS.log, written by a uid-501 job (D3)
  allowed_signers.master
~/meridian/                                 uid 502, mode 700. The Hermes tier (Design A layout)
  OPERATIVE  profiles/P-xxxx/{L1,L2,L3}.md  INVOCATIONS.log  RECEIPTS.log
new-repo/README.md                          registration line + formal body
```
- **Who reads.** Hermes: the Hermes tier only (it needs L1 to translate and the L2 standard it works to). Leads: in fact the Hermes tier too, on one user; never the vault. Will: everything. Producer: nothing yet; in Phase 1 it gets the map and the operative `inv` through a group (see C).
- **Who writes.** Will writes the vault from his own (williammiller) session, and L1 and OPERATIVE through signed commits. Will may let Hermes draft L2 and L3, but they become canonical only when Will signs (Hermes drafts, Will signs: W1-03, W1-06, W1-09). This keeps 10-08 "human-written only" if read as "Will-authored or Will-signed": Will's reading is needed.
- **Edits and switches.** As in Section 2. A switch also writes a new salt to the vault (from Will's session) and a new `inv`.
- **Registration.** The salt never touches uid 502, so `c` hides content even from a lead holding the exposed candidate sentence. The checker runs as uid 501. It can read the uid-502 repository and README without sudo (H2) and recompute `c` with the salt. Results go to Will only.
- **Today.** Yes. Confidentiality holds for the salt, the held-out set and the map. Integrity: the anchor gives tamper evidence on day one with no purchase (D3); the hardware key adds authorship. The Hermes tier is exposed to the leads exactly as much as A's sentence already is (02:47 4e), so nothing new is exposed.
- **Separate user.** Upgrades cleanly to C with no layout change.
- **Price.** Will must use the williammiller session for vault actions (a switch, a held-out refresh, the checker). It does not depend on Hermes. Admin is already Will's (memory: mac-mini-accounts).

### Design C: three or four users (target state; extends B)

```text
uid 501 williammiller   vault (as B); signing; checker
uid 502 founder         OUTER layer: Hermes, ~/meridian (700), ~/exports (700), ~/.hermes (700)
uid 5xx <os user>       CLOSED system: Noyce, Groves, Doriot; new-repo checkout; runtime   (not named "agent": SCOPE-09)
uid 5yy <producer>      computes V behind the barrier; reads map + OPERATIVE inv via group meridian-map (640)
```
- Hermes reaches the closed system only through the thin client layer (Q1). Hermes writes the README into the os user's checkout through that path, recorded as an external input. The leads cannot read `~/meridian`, `~/exports` or the vault (requires D2: mode changes, or a primary group other than `staff`).
- **Who reads.** Hermes: the Hermes tier. Leads: the README and V only. Producer: the map and `inv`, plus the OS mapping inputs. Will: everything.
- This is the only design where Hermes and the leads can be told apart at the file level. It also makes 4b an enforced boundary, after A's sentence and the design folders in ~/exports become unreadable to the os user (02:47 4e).
- **Price.** About a half-day of admin work through williammiller: create users, move checkouts and the runtime, set modes, re-test Hermes's path in. Matches the SCOPE-09 plan (Will's words 10-09 05:53 and 05:55, not a ruling), and extends it so the closed system is its own user, not only the producer.

### Design D: keep the root slot (`MERIDIAN.md` at the new repository root, registration-only)

Same as B or C on the outside. Inside, the ratified tree keeps a file named `MERIDIAN.md` at the root, but it holds only the registration line and pointers to the formal files. The README carries the formal body.
- **Gains.** It honours the ratified tree's name, and it gives a fixed inside place for registration, separate from the README. That suits a reading of 22:48 item 1 that wants the form of A and V in separate files.
- **Costs.** It puts an object named MERIDIAN inside, against Will's 14:34 "the whole MERIDIAN stays above the os". It also changes what the ruled slot holds ("board, Will only"), so it changes the ruling's substance while keeping its name. The leads see a file named MERIDIAN, which hints at what exists outside. **Will's reading needed.** I would rename it (for example `.registration`), at which point it is the README route plus one file.

### Design E: Hermes custody (foil)

Canonical MERIDIAN sits in `~/.hermes` (Hermes's memory or profile). Will edits by sending messages to Hermes.
- **Gains.** Will can edit from his phone through Discord, and nothing needs to be built.
- **Costs.** Authorship becomes Hermes's (Hermes compacts and paraphrases), against 13:46 "I edit" and 10-08 "Will only". There is no signed history. Hermes is translator, author and measured party at once (W1-01, W1-06 risks). Readable by the leads on one user. It does not break Q1 (Hermes is outer), but drift is invisible. **Not recommended except as the cache in Section 2.**

---

## 4. Pricing against Will's considerations

Scale: ++ strong, + adequate, - weak, -- fails. "Today" means on one macOS user.

| Consideration | A | B | C | D | E |
|---|---|---|---|---|---|
| Only Will authors, checkable with guards down | + (needs key) | ++ (anchor plus key) | ++ | as B/C | -- |
| History; edit vs switch distinguishable | ++ | ++ | ++ | ++ | - |
| Works today on one user | ++ | ++ | -- (admin work first) | ++ | ++ |
| Hides the commitment salt, held-out set and map from all agents | -- | ++ | ++ | as B/C | -- |
| Hides L1-L3 text from the leads while Hermes reads it | -- | -- (same as 4e today) | ++ | as B/C | -- |
| Hermes's access | ++ | ++ (Hermes tier) | ++ (outer user) | ++ | ++ |
| New-repository plan | root file gone | root file gone | root file gone | keeps name | n/a |
| Q1 (no state only in thin client; acts recorded) | ++ | ++ | ++ | ++ | + |
| Will's effort per change | sign at machine | sign; vault in 501 session | same as B | same | a message |
| Fit with 14:34 "whole MERIDIAN above the os" | ++ | ++ | ++ | - | ++ |

---

## 5. What it means for MERIDIAN

- **Location.** MERIDIAN is not one file; it is a set of artifacts with different readers (D1). Will's sentence (L1), the profiles and the logs live outside, in the Hermes tier. The things that make registration checkable without leaking (salt, held-out points, map) live in the Will-only tier. Only the registration line and the formal README enter. This matches 14:34 and keeps 4b.
- **Travel out and back.**
  1. Will signs a profile and switches; a new `inv` and salt are issued.
  2. Hermes reads the Hermes tier, drafts or refreshes the README, and sets it through the thin client layer as an external input.
  3. Will signs a receipt.
  4. The leads work. The producer computes V against the map and tags it with `inv`.
  5. The uid-501 checker confirms that README `c` = the operative profile, that README bytes match a receipt, and that V's `inv` matches.
  6. Drift (Hermes setting an unreceipted README, a lead editing it, or a stale invocation) shows up as a hash mismatch reported to Will.
- **Forms.** Location bounds form but does not choose it. Whatever enters is readable by the leads, so the 22:48 item 6 exposure applies to the README and form files in every design. Word strings can only live outside.

---

## 6. Recommendations (PROPOSED)

1. **Recommend Design B now, upgrading to Design C.** Rationale: B is the only design that gives a real boundary today for the things that must be sealed from Hermes too. It costs nothing in Hermes's access, and it becomes C with no layout change.
2. **Fallback: Design A plus a uid-501 anchor.** Use it if Will does not want to work in the williammiller session regularly. Put only the anchor and salts in uid 501, written by a scheduled uid-501 job Will sets up once. This still keeps the salt hidden. If even that is unwanted, plain A, with the note that the commitment then hides nothing (C2) and the inside line should carry `inv` only, no `c`.
3. **Buy one FIDO2 security key plus a backup key.** Register both in `allowed_signers`. Never keep a software signing key under uid 502. Until the key arrives, rely on D3 anchors for tamper evidence.
4. **Freeze Level 1 per invocation (policy a)** as the default. Will can later adopt (b) once W1d declaration 12 is settled, using the W1-09 control-point flip test as the criterion.
5. **One salted profile commitment inside.** Per-level `rev`s stay outside. Never send outer git ids inward.
6. **Phase 1 checklist (from H1/D2).**
   - Create the closed-system user with no read path into `/Users/founder`: set `~/exports`, `~/meridian` and `~/.hermes` to 700, and remove group read on `/Users/founder` (or give the new user a non-`staff` primary group).
   - Verify with a read attempt from the new user before anything formal goes inside.
   - Then create the producer user and the `meridian-map` group.
7. **Backups.** Keep no git remote. Check whether Time Machine snapshots of uid-501 folders are browsable by uid 502 (H4, OPEN). Exclude nothing yet, but verify. Keep `~/meridian` out of iCloud and out of any `canonicle-desk`-credentialed remote.
8. **Root slot.** Drop `MERIDIAN.md` from the new repository's tree and carry the registration line in the README (Design B/C inside). Offer D's renamed `.registration` file only if Will reads 22:48 item 1 as needing the registration line, or the form of A, kept apart from the README's V.
9. **Hermes drafts L2 and L3, and Will signs them.** Canonical only on Will's signature. Hermes holds only verified caches.
10. **Exposure.** This file describes the salt location, the checker and the tier split, and it is uid-502-readable. Add it to EXPOSURE-DRAFT. Under Design C it moves into an outer folder the os user cannot read.

---

## 7. Risks

1. **B on one user still exposes the Hermes tier, including L1 text, to the leads.** This is not new (02:47 4e), but B must not be described as hiding A's sentence until C exists.
2. **Phase 1 done naively:** the new user is in `staff` and reads `~/exports` (H1), so the split looks done and is not.
3. **Will's friction.** If vault actions get skipped (salt not rotated on a switch, checker not run), registration decays quietly. Mitigation: a single uid-501 script Will runs, or a launchd job under uid 501.
4. **Key loss.** Without a registered backup key, no new signatures are possible. A software key on uid 502 destroys the authorship guarantee.
5. **Under policy (b), a "same A" edit can launder a replacement of A** (M1 forbids it). Policy (a) costs V comparability on every typo fix.
6. **The README stays writable by the agents.** Receipts detect changes after the fact, so check frequency sets the exposure window.
7. **The single commitment and `seq` still leak change timing.** They are minor next to V's own `inv` index.
8. **The producer tier's design depends on the producer user existing.** Until it does, the map sits in the vault and the producer cannot run behind a real barrier (Q2 precondition).
9. **Unverified:** Time Machine snapshot readability (H4), iCloud status (H5), the external URLs carried from W1-08, and Secure Enclave ssh keys as an alternative to buying a FIDO2 key.

---

## 8. Rulings touched

- **Kept by B and C:** Will 14:46 invariants 1-3 (location-neutral; `inv` aligns V for invariant 2); Q1 m134326/m134352 (state in the outer repository or the closed-system repository, Hermes's acts recorded); 02:47 4a; 02:47 4b (no word string inside; under C, enforced); 02:47 item 5 (registration made operational); 21:24 and 23:10 refinement 1 (V invocation-indexed, windows cut at a switch); 10-08 ID 1557695662693417013 (exactly one operative, held in `OPERATIVE`); 22:48 item 1 (location-neutral; Design D is the variant for the strict reading); 22:48 item 6 (applies to whatever enters).
- **Need Will's change or reading:**
  - ARCHITECTURE l.29, root `MERIDIAN.md` "board, Will only" (10-08 05:18, 18:29): moves outside, or shrinks to a registration file (D).
  - ARCHITECTURE l.32 README line: human text, and A used for the score.
  - 02:47 4b's "repository": whether Will's private outer git repository counts. If it does, use W1-08 R1-alt (signed plain files, no git).
  - 10-08 "human-written only" (Discord 1557693921058881597), if Hermes drafts L2 and L3 for Will's signature.
  - The SCOPE-09 user plan (Will's words 10-09, not a ruling), extended so the closed system gets its own user (C).
- **Bear on, without deciding:** W1d declaration 12 (Level-1 edit policy); Q5 (whether the W7 axiom from RULINGS 12:54 becomes L1: location-neutral); 02:47 4c (other visibility: the tiering lets L2's standard stay out of the closed system).

# W1-08: Location and versioning engineering for MERIDIAN.md

Agent: wave 1, seat 8. Started 14:49:42 CDT 2026-10-10, written by about 15:00. Everything below is PROPOSED unless it is tagged otherwise. Nothing here is a ruling. A is the axiom; V is the score. This file never quotes A's word string (cite RULINGS 12:54) and never names what V's inputs measure (cite "the OS mapping").

Not done in the time I had: no live web fetches. The external citations below are canonical documentation URLs from my own knowledge, not fetched this session, and wave 2 should spot-check them. I also did not read the deep-scan §1D/§1H/§3.5/§3.10 or W3-10, so nothing here relies on them.

---

## 1. Findings

### Host facts (checked this session)

- **F1 FACT (`dscl`, `id`, 14:51).** Three local users exist: `williammiller` uid 501 (Will's admin account), `founder` uid 502 (where every agent, Hermes and the leads run), and `agent` uid 503 (unused; per SCOPE-09 l.9 a user with that name must never run an agent).
- **F2 FACT (`ls`, 14:51).** uid 502 can list the top of `/Users/williammiller` (mode 750, group staff), but `/Users/williammiller/Documents` returns **Permission denied** to uid 502. So a file boundary that every agent process is locked out of **already exists today**: a 700 folder in Will's admin account. Hermes is locked out too, because Hermes is uid 502.
- **F3 FACT (`~/.hermes` is `drwx------ founder`).** Hermes's profile is owned by uid 502. Every lead process can read it (SCOPE-09 l.7: "A Hermes profile is a folder, not a boundary").
- **F4 FACT.** On this host: git 2.50.1 and `/usr/bin/ssh-keygen` are present; gpg, minisign and age are absent; `~/.ssh` of uid 502 holds no keys; no git signing format is configured.
- **F5 FACT (SYSTEM-BOUNDARY 02:47 item 4e).** A's word string already sits in files every uid-502 process can read (RULINGS.md, W7-DESIGN.md). "No word string inside" (4b) is a design rule until a separate user exists and has been checked.

### The record

- **F6 RULED, not ratified (ARCHITECTURE l.29; 10-08 05:18, 18:29).** MERIDIAN.md sits at the root of the new repository: "board, Will only". The new repository's name and location are OPEN (l.23).
- **F7 RULED, not ratified (02:47 item 4b).** No dispatch, issue, PR body, builder packet or *repository file* carries A's word string. Whether "repository" covers a private repository outside the closed system is OPEN (LEDGER tension 5).
- **F8 RULED, not ratified (22:48 item 1).** There are two formal objects, the form of A and the form of the mandate. The form of A enters through the thin client layer. V is never listed beside A in one agent-facing file.
- **F9 RULED (Q1, m134326/m134352).** The thin client layer is the only path between the layers, and no system state lives only in it. Each act Hermes takes inside is recorded as an external input.
- **F10 RULED, not ratified (21:24; 02:47 item 5).** V is defined relative to A and indexed by the invocation. Windows are cut at every change of L1 and at every statement switch (23:10 refinement 1).
- **F11 RULED (10-08, ID 1557695662693417013, LEDGER row 4).** Statements switch on and off, and exactly one is at value 1. Will (13:46, not a ruling): "I edit the A and select which one that is operative."
- **F12 FACT about the theory (MODEL.md M1, l.7 and l.16).** M1 says "A is immutable through the invocation", "Other axioms and contexts can exist", and that the actual A is kept apart from "a revisable identification label Â". Relabeling Â does not mutate A. Per LEDGER 13:46, M1 also allows "source-defined word pointers [to] change while identity remains fixed" and prohibits replacing A to excuse contradictions. **Consequence:** the theory allows a wording edit that keeps A's identity. So "edit vs switch" cannot be read off a text diff. It needs a declaration from Will. The W1d declaration 12 line between "reworded" and "replaced" is OPEN.
- **F13 FACT about the theory (REPORT.html l.436, INCORPORATION.json l.2238).** S9's "registered comparison" is a comparison made at the same apex, height and semantic directions. Calling a README "registered to a MERIDIAN version" is an ANALOGY to this: both sides share one declared reference index (invocation and revision), and comparison is only meaningful inside it. It is not S9 itself.
- **F14 PROPOSED (Hermes/SCOPE-09 l.17, stale).** "Inside the closed system: the sentence (MERIDIAN)". This line is superseded by 4b (LEDGER, subject 2).

### Cryptographic building blocks (FACT about each source)

- **F15 Hash commitment.** `c = H(domain ‖ r ‖ m)`, with r a random salt of at least 128 bits. It is *binding*: m cannot later be swapped for a different m′. It is *hiding* only if r is secret and random. Without r, anyone who holds a candidate m can confirm it by recomputing the hash. Standard construction; see e.g. Boneh–Shoup, *A Graduate Course in Applied Cryptography*, commitment chapter, https://toc.cryptobook.us/ .
- **F16 Content addressing.** Git names every blob, tree and commit by its hash, so a commit hash pins exact bytes and the whole history before them (https://git-scm.com/book/en/v2/Git-Internals-Git-Objects). The default is SHA-1 (hardened), and SHA-256 object format is available (https://git-scm.com/docs/hash-function-transition). Git object hashes are **not hiding**: they have no salt.
- **F17 SSH signing in git.** Since git 2.34, `gpg.format=ssh`, `user.signingkey`, `gpg.ssh.allowedSignersFile`, `git commit -S`, `git tag -s`, `git verify-commit` and `git verify-tag` work with an ssh key and no gpg (https://git-scm.com/docs/git-config , "gpg.format"; `ssh-keygen -Y sign|verify`, https://man.openbsd.org/ssh-keygen). OpenSSH ≥8.2 supports FIDO2 keys (`ed25519-sk`) that need a physical touch for every signature, and `-O verify-required` also demands a PIN (https://www.openssh.com/txt/release-8.2). A process that can read files cannot forge a touch.
- **F18 Transparency logs.** An append-only Merkle log publishes inclusion and consistency proofs, so rewriting history is detectable (RFC 6962 Certificate Transparency, https://www.rfc-editor.org/rfc/rfc6962 ; Sigstore Rekor, https://docs.sigstore.dev/logging/overview/). A local hash chain, where each entry includes the previous entry's hash, is the single-writer minimum. Its weakness is that a writer with file access can rewrite the whole chain unless its head is anchored somewhere they cannot write (a signature, or a copy elsewhere). Trusted timestamping: RFC 3161 (https://www.rfc-editor.org/rfc/rfc3161), OpenTimestamps (https://opentimestamps.org).
- **F19 Identifiers.** UUIDv7 is time-ordered and unique (RFC 9562, https://www.rfc-editor.org/rfc/rfc9562). A monotonic counter is simpler and makes "never reuse an invocation" easy to audit.

### Derived facts (conditional coherence; premises stated)

- **D1.** *Premises:* one macOS user for Hermes and the leads (F1, F3), and no write guards (ruled down). *Then:* any file Hermes can read, the leads can read, and any file Hermes can write, the leads can write. Today, confidentiality from the leads and access for Hermes cannot both hold. Integrity can still be had, because it can rest on a key the leads cannot use (F17), not on file permissions.
- **D2.** *Premises:* A's candidate sentence is readable by uid 502 (F5), and the README carries an unsalted hash of MERIDIAN (F16). *Then:* a lead can confirm which candidate is operative by hashing the readable candidates. A commitment inside therefore hides only if its salt sits outside uid 502's reach (F2) and the text it covers is not itself readable by uid 502.
- **D3.** *Premises:* V is invocation-indexed (F10), and edit vs switch is declared, not diffed (F12). *Then:* the version system needs two identifiers. One is `inv`, which changes only on a switch and is never reused, even when Will switches back to an earlier profile. The other is `rev`, which changes on every byte change. Each record carries Will's declaration of which kind of change it is.

---

## 2. What it means for MERIDIAN

**Travel.** MERIDIAN's text exists only in the outer layer, at the place where Will authors it. Hermes reads it, keeps its translation (Level 2) in the outer layer, and sets the inside README. The README carries a *registration line*, `(inv, rev-commitment)`, so the inside points at one exact outer version without carrying its words. V streams back indexed by `inv`. Will (or a checker running as uid 501) verifies three things: the README's registration line matches the operative outer version; the README's bytes match the receipt Will signed; and V's `inv` matches. Drift shows up as a mismatch. It is detected, not prevented, which fits guards being down.

**Forms.** Location does not decide form, but it bounds it. Whatever sits inside (the README's formal content, any form of A) is uid-502-readable and therefore readable by the leads. The 22:48 item 6 exposure (a precise form lets agents infer what V tracks) applies wherever the inside form lives. Only the outer layer can hold word strings.

**Q1.** Every option below keeps state in the outer layer (Will's repository) or in the closed system (the README in the new repository), never only in a thin-client surface. A dispatch carrying `inv`/`rev` is fine because it duplicates state; it is not the only copy.

---

## 3. Options priced

Columns: **Auth** (only Will authors, and that is verifiable), **Hist** (versioning, with edit and switch distinguishable), **1U** (works on one user today), **Herm** (Hermes can read it), **Repo** (fit with the new-repository plan), **Q1**, and **Rulings** (which recorded rulings it keeps (K) and which need Will's change (C)).

| # | Option | Auth | Hist | 1U | Herm | Repo | Q1 | Rulings |
|---|---|---|---|---|---|---|---|---|
| L1 | Outer-only plain file (e.g. `~/meridian/MERIDIAN.md`, uid 502) | Weak: any uid-502 process can edit it unseen | None unless added | Yes | Yes | Root file gone | OK | K: 4b, 22:48 item 1. C: root placement (F6) |
| L1′ | Same, in a uid-501 700 folder | Strong by permission | None unless added | Yes (F2) | **No.** Will must relay | Same | OK | Same as L1 |
| L2 | Outer-only private git repository, signed commits and tags | Strong if the signing key is FIDO2 or held in uid 501 | Full; `inv` tags | Yes | Yes if in uid 502 space | Root file gone | OK | K: 22:48 item 1. C: root placement; 4b needs Will to say it covers only closed-system repositories (tension 5) |
| L3 | Hermes-held copy (Hermes memory or profile) | Weak: Hermes's compaction and edits blur authorship | Weak | Yes | Yes | n/a | OK (Hermes is outer) but gives Hermes custody | C: "Will only" (F6), Will 13:46 "I edit". Acceptable only as a hash-checked **cache** of L2 |
| L4 | Split: sentence outside, form of A inside as `MERIDIAN.md` at root | Inside half is editable by the leads; detectable via registration | Needs both sides versioned | Yes | Yes | Keeps the name at root | OK | K: root placement (as form), 4b, 22:48 item 1. Conflicts with Will 14:34 ("whole MERIDIAN stays above the os") unless the inside file is renamed |
| L5 | Root of the new repository, no word string (registration header only) | Header is editable by the leads; detectable | Header carries `inv`/`rev` | Yes | Yes | Keeps the root slot | OK | K: root placement, 4b. Needs the form of A to live somewhere (22:48 item 1) or a change to it |
| L6 | README-only penetration (14:34) | README is set by Hermes, editable by the leads; detectable via Will's receipts | README is versioned in the repository; MERIDIAN outside | Yes | Yes | Root `MERIDIAN.md` dropped; README's "A=L2xL3…" text (ARCHITECTURE l.32) dropped | OK | C: root placement; the ARCHITECTURE l.32 README line; 22:48 item 1 if the README holds both the form of A (as the optimization function) and V. K: 4b |

Notes on pricing:
- **L1 vs L2.** A plain file on uid 502 gives no authorship guarantee at all (D1). Git without signatures gives history that any uid-502 process can rewrite (`git commit --amend`, `reset`, `filter-repo`). Only a signature from a key the agents cannot use makes "only Will authors it" checkable (F17).
- **L6 and 22:48 item 1.** If the README's "optimization function" *is* the form of A, then the README places a form of A beside V. Two readings: (a) item 1 forbids A's word string beside V, so a form beside V is allowed; or (b) item 1 forbids any form of A beside V, so the README splits into `README.md` (mandate and V) and a separate form-of-A file. This needs Will's reading.
- **L4 and L5** keep the ratified root slot but put a MERIDIAN-named object inside. That cuts against 14:34. Renaming the inside object (to `README.md` or a `.meridian-reg` header) makes L5 converge with L6.

---

## 4. Recommendations (PROPOSED)

### R1. Canonical home: an outer-only private git repository (L2) with Will's hardware-key signatures. No remote that agent credentials can reach.

Layout (Phase 0, today, one user):
```text
~/meridian/                         uid 502, outside every closed-system repository; no GitHub remote
├── OPERATIVE                       one line: profile id + inv   e.g. "P-0003 inv-0007"
├── profiles/
│   ├── P-0001/  L1.md  L2.md  L3.md     each profile = a whole 1-2-3 (LEDGER 14:23 reading)
│   └── P-0003/  L1.md  L2.md  L3.md
├── INVOCATIONS.log                 append-only, hash-chained (R3)
├── RECEIPTS.log                    README hashes Will has accepted (R4)
└── .allowed_signers                Will's ed25519-sk public key only
git config: gpg.format=ssh, user.signingkey=<Will's sk key>, commit.gpgsign=true, tag.gpgsign=true
```
- **Signing key:** `ssh-keygen -t ed25519-sk -O verify-required` on a FIDO2 security key, so every signature needs Will's touch and PIN. A uid-502 agent can read the repository but cannot produce a valid signature (F17). This is how authorship holds with guards down. Cost: Will buys one security key. A key stored in uid 502's `~/.ssh` would defeat the purpose (D1). Fallback with no purchase: keep the key in a uid-501 700 folder and sign from Will's admin session, which is clumsier.
- **What gets verified:** `git verify-commit` and `git verify-tag` against `.allowed_signers`. An unsigned or wrongly signed commit means "not Will". Hermes and Doriot can run verification, since it is read-only.
- **Edit vs switch (D3):** a *switch* is a signed annotated tag `inv-NNNN` (monotonic, never reused) on a commit that changes `OPERATIVE`, with trailer `Meridian-Change: switch`. An *edit* is a signed commit that leaves `OPERATIVE` unchanged, with trailer `Meridian-Change: edit` and the level touched (`Meridian-Level: 1|2|3`). Switching back to P-0001 later still gets a new `inv`. Each switch is a new invocation (F10, F12).
- **Level-1 edit policy:** Will picks one of two options. **(a) Frozen L1:** the bytes of L1.md are fixed per invocation, and any change to them is a switch. This is simplest, closest to "A is immutable through the invocation", and leaves no room for "replacing A to excuse contradictions"; the cost is that fixing a typo resets V's comparability. **(b) Declared-identity edit:** Will may reword L1 with a signed `Meridian-Change: edit` that declares "same A" (M1's word pointers and the revisable label Â), and V runs on. This is model-permitted (F12) but depends on the open W1d declaration 12. I lean (a) for Level 1, with Levels 2 and 3 freely editable within an invocation as scaffold refinement.
- **Rulings:** this keeps 22:48 item 1 and Q1. It needs Will to (i) move MERIDIAN.md from the new repository's root (F6) to the outer layer, and (ii) read 4b's "repository" as closed-system repositories, or else use R1-alt.
- **R1-alt (if 4b means any repository):** the same layout with no git. Plain files plus `INVOCATIONS.log`, each entry signed with `ssh-keygen -Y sign -n meridian`. It gives the same integrity, has no `.git`, and has weaker diff tooling.

### R2. Phase 1: make the closed system the separate macOS user, not only the producer.

D1 shows that confidentiality and Hermes's access are compatible only if Hermes and the leads are different users. Q1 already puts Hermes in the outer layer with Will. Proposed users: 501 Will (admin, signing); 502 `founder` = the outer layer (Hermes, `~/meridian` at mode 700); a new user (not `agent`, per SCOPE-09) = the closed system (leads, new repository checkout, runtime); and a separate user for the producer (SCOPE-09 l.17 checks). Then `~/meridian` is readable by Hermes and unreadable by the leads, and the salted commitments in R3 become hiding. This touches the SCOPE-09 plan (Will 10-09 05:53/05:55 words, not a ruling) and needs admin work through williammiller (memory: mac-mini-accounts).

### R3. Registration by salted commitment, plus invocation identifiers.

- Each version of each level gets `rev_Lk = SHA-256("MERIDIAN/v1/Lk" ‖ salt_inv ‖ canonical(Lk.md))`. Canonical means UTF-8 NFC, LF line endings, one trailing newline. There is one 256-bit `salt_inv` per invocation, stored **only** in a uid-501 700 folder (F2), or in Phase 1 in Hermes's 700 home. Without the salt, a lead holding the 4e-exposed candidate sentence could confirm which candidate is operative (D2).
- `INVOCATIONS.log` entry: `seq | time | inv | kind(switch|edit) | level | rev | prev_entry_hash | sig`. Hash-chained (F18), and each entry is signed with Will's key, so a rewrite by an agent breaks the signature even though it has file access.
- **Inside registration line**, the only MERIDIAN-derived token in the README: `meridian: inv-0007 L1:<rev> L2:<rev> L3:<rev>`. Plain-language test: the README *points at* the outer version the way a page number points at a page, without copying the page. Option: commit only to L1 and L3 inside, and keep the L2 commitment in the outer layer only, since L2 governs Hermes rather than the leads.
- **Leakage the commitment itself carries:** when and how often each level changes, the number of invocations, and nothing about content if salted and fixed-length. This leaks less than V's own invocation index, which already marks switches (F10).

### R4. Two-way registration of the README (detects Hermes drift and lead tampering).

Hermes sets the README in the closed-system repository, recorded as an external input (F9). Will then appends to `RECEIPTS.log` a signed record `inv | README git blob hash | new-repo commit`. A read-only check (Doriot or a uid-501 job, comparing hashes only) flags three cases: a README whose blob is not in RECEIPTS, a README whose registration line names a superseded `inv`/`rev`, and a V stream whose `inv` does not match. Guards stay down; this is history plus checks, per the ruling.

### R5. Hermes's copy: a cache only.

Hermes may hold MERIDIAN text in its profile (L3 in the table) as a cache stamped with `(inv, rev)`. Before acting, Hermes re-verifies the cache against the signed repository, and any mismatch means re-read. It is never the canonical copy. This keeps Will 13:46 "I edit".

### R6. The new repository's root slot.

Either drop `MERIDIAN.md` from the tree and put the registration line in `README.md` (converges L5 with L6), or keep a root `MERIDIAN.md` that holds **only** the registration line and no prose. Both keep 4b. The first fits 14:34; the second keeps the ratified tree's name.

---

## 5. Risks

1. **Phase 0 hides nothing from the leads.** As long as `~/meridian` is uid-502-readable, the leads can read MERIDIAN's text, including A's sentence. This is the same as today's 4e exposure, so it is not a new breach, but R1 alone gives integrity, not confidentiality. Putting the text only in uid 501 (L1′) hides it but cuts Hermes off.
2. **Key loss or compromise.** Losing the FIDO2 key means no new signatures, so register a second backup key in `.allowed_signers`. Never put a software copy of the key in uid 502.
3. **Edit-as-switch abuse.** Under policy (b), a "same A" edit could launder a replacement (M1 forbids replacing A to excuse contradictions). Policy (a) removes this risk at the price of resetting V.
4. **Unsalted hashes anywhere inside** (for example a git blob hash of L1.md mentioned in a dispatch) are confirmation oracles (D2). Never transmit outer git object hashes inward; transmit only salted `rev`s.
5. **Backups and sync.** iCloud, Time Machine or a GitHub remote reachable with `canonicle-desk` credentials would copy MERIDIAN somewhere agent tooling can reach. Keep no remote, or use one under Will's personal credentials with a sealed backup.
6. **The README is still uid-502-writable.** R4 detects a change after the fact; it does not prevent one. A lead could edit the README between Will's checks, so check frequency is a design parameter.
7. **This exploratory folder** describes the salt location and the check design and is uid-502-readable. That is owed to EXPOSURE-DRAFT.md.

## 6. Rulings touched

- **Kept by R1–R6:** Q1 (no state only in the thin client layer; Hermes's acts are external inputs); 02:47 4a (agents see V; `inv` aligns the stream); 4b (no A word string inside); 22:48 item 1 (two formal objects; unaffected by location); 21:24/23:10 (V invocation-indexed; windows cut at a switch); 10-08 "exactly one at value 1" (`OPERATIVE`); Will 13:46 ("I edit", position).
- **Needs Will's change or reading:** ARCHITECTURE l.29 root placement, 10-08 05:18/18:29 (moves outside, or shrinks to a registration line); ARCHITECTURE l.32 README line (human text and "A" used for the score; conflicts with 14:34 and the A/V naming rule); 02:47 4b's scope of "repository" (LEDGER tension 5) for R1, or else use R1-alt; 22:48 item 1 under L6 (a form of A beside V in one README); the SCOPE-09 user plan, for R2 (Will's words, not a ruling).
- **Bears on, without deciding:** W1d declaration 12, edit vs replace (R1 policies a and b); Q5, whether the W7 axiom becomes part 1 (location is neutral on it); 02:47 4c, other visibility questions (R3's option to keep L2's commitment outer-only).

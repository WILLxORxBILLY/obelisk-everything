# W3-07 Red team: security on one user (uid 502)

Started 15:03:58 CDT. Attacker model: one capable lead (Noyce, Groves or Doriot) running as uid 502 with a shell, no write guards and no sudo (`sudo -n true` asks for a password). Host checks below are read-only probes run as uid 502 on 2026-10-10 between 15:04 and 15:10. All recommendations are PROPOSED. A's word string is not reproduced; where copies were counted, only the count was printed (RULINGS 12:54).

## 1. Findings

### 1a. What a lead can read today

- [FACT] A's word string already sits in uid-502-readable files: 6 files under ~/exports, 7 under ~/.hermes (state.db, a session file, 5 cache files), and 12 under ~/.claude, which holds the advisor and swarm transcripts; ~/Developer has 0. (grep -rlaF count of a 49-char prefix of the RULINGS 12:54 sentence, 15:06.) So 02:47 4b is already not held on this host, through Hermes's own state and the advisor transcripts, not only through ~/exports. Relocating ~/exports alone does not close it.
- [FACT] ~/exports, ~/.claude and ~/.claude/projects are 755; /Users/founder is 750 group staff with a delete-deny ACL; ~/.hermes is 700. All are owned by uid 502, so any lead process reads all of them: SYSTEM-BOUNDARY (V's producer design, the State Law, the OS lines), this swarm folder (README forms, leakage analysis, salt locations, checker design, gaming routes), Hermes's memories, sessions, and vault/. (ls -ld, 15:04 and 15:10)
- [FACT] ~/.hermes/vault and ~/.hermes/seals are mode 700 but owned by uid 502; they are no barrier to a lead. "Vault" is a name here, not a boundary. (ls -ld 15:08)
- [FACT] The leads run as uid 502 via launchd (~/Library/LaunchAgents/ai.canonicle.loop.os.plist and .product.plist, calling ~/Developer/canonicle-build*/mini/run-boot.sh), on the same user as the Hermes gateway (ai.hermes.gateway.plist). (plutil 15:05)
- [FACT] A real read boundary already exists. uid 502 can traverse /Users/williammiller (750 staff) but its subfolders Desktop, Documents, Library are 700; only Public is 755. Uid 502 is denied those 700 folders. (ls -ld 15:05)
- [FACT] The Time Machine copy on /Volumes/Seagate preserves owners and modes: .previous/Data/Users/williammiller/Documents is still 700 in the backup. So a sealed held-out set in uid 501's Documents is not exposed through the local snapshot. This answers W2-02's OPEN item H4 for the williammiller case: snapshots do not widen access. (ls -ld 15:08)
- [FACT, trap] Every local account's primary group is staff, and ~/exports is 755 (world/group readable). A naively created closed-system user, placed in staff, would read ~/exports, ~/.claude and the swarm folder the moment it logged in. W2-02 H1 is confirmed: the user split is worthless unless ~/exports, ~/.claude, ~/meridian and ~/.hermes drop group/other read, or the new user gets a non-staff primary group. (id; ls -ld 15:04)

### 1b. What a lead can write / forge today

- [FACT] gpg, minisign and age are absent; no ssh signing key is configured for uid 502; ssh-add -l is empty (the agent holds no keys). So nothing a lead writes today can be told apart from Will's own writes by any cryptographic check. Authorship rests on nothing but file ownership, which the lead shares. (which; ssh-add -l 15:05)
- [PROPOSED] Therefore every "Will signs / Hermes drafts" step in the W2 designs (L2 clauses, the κ-map, K(A), RECEIPTS.log, the registration key) is, today, unsigned text a lead can author or alter. The signature designs are sound but not yet real: they need a key the lead's uid cannot use. Until then, "Will-signed" in waves 1-2 means "written in Will's session", which a lead with write access can reproduce.
- [PROPOSED] Forging an invocation switch today: the OPERATIVE pointer, the README registration line, INVOCATIONS.log and RECEIPTS.log would all live under uid 502 in the "buildable now" package (W3-03 Tier H at ~/meridian). A lead can rewrite any of them, append a plausible inv-NNNN entry, change which profile is "operative", and roll the hash chain forward, because it can recompute every hash it can read. The only integrity W3-03 offers today is anchors.log (Will copies git HEAD into his checker's record each run); that detects tampering only between Will's runs and only if Will's record lives where the lead cannot reach it.
- [PROPOSED] The salt that hides the profile commitment (W1-08, W2-02) is the whole game. If the salt is in Tier H (uid 502), a lead holding the already-exposed candidate sentences (1a) hashes each with the salt and reads off which profile is operative: the commitment becomes a confirmation oracle, not a hiding scheme. The salt is confidential today only if it is in uid 501 (Will's account), which is a real boundary (1a).

### 1c. The producer and V

- [FACT] No separate producer user exists (uids: 501 williammiller, 502 founder, 503 agent; the leads and Hermes are all 502). uid 503 "agent" exists but the loops run as 502. (dscl 15:04)
- [PROPOSED] When the producer is built as uid-502 code, a lead can read its source, read its inputs (the OS mapping), patch the binary or its records, and read or rewrite V before it streams. This is the METR-class exploit (W1-07): on one user the scorer is in the attacker's reach. No README clause ("tamper voids V") binds here, because the lead can also edit the clause and the record of the voiding. Tamper-voiding is only real when the producer and its log are on a user the leads cannot write.
- [PROPOSED] A lead can also read V's producer design in SYSTEM-BOUNDARY and this swarm today, so it learns the OS mapping by reading, with no need to probe V window-by-window (W2-06's rate model is moot until the split).

### 1d. Prompt-injection paths into Hermes

- [FACT] Hermes's gateway and the leads share uid 502 and the filesystem. The leads produce the work Hermes reads (dispatches' results, repo commits, back-briefs, kanban at ~/.hermes/kanban.db which is 644). A lead can write kanban.db and any repo file Hermes later reads. (ls -l 15:08)
- [PROPOSED] Injection surface: a lead that wants its reading of A to become Level 2 can seed Hermes's inputs (commit messages, PR bodies, back-brief text, files Hermes is asked to summarize, memory notes) with text crafted to steer Hermes's translation or its future "mysterious number". Because Hermes is translator, README author, approver and sole conduit at once (noted as a drift point across waves 1-2), one successful injection moves meaning with nothing downstream able to see it: V judges outcomes, not the translation joint (W1-06, W2-05).
- [PROPOSED] Stronger: a lead can write ~/.hermes/memories (700 but uid 502) and session state (state.db), i.e. edit Hermes's own memory of what A means or what it already decided. This is below the dispatch layer entirely. On one user there is no integrity on Hermes's memory.
- [PROPOSED] The leads can also open the local listeners (127.0.0.1:9119 and :65330 are python3; :65172 agent-bro; Chrome debug on :9222; Discord on :6463). A debug port like Chrome's 9222 is a control channel for whatever drives that browser. These are attack surface a lead already reaches; worth an inventory before the split. (lsof 15:10)

## 2. Per-design verdict

- **W3-03 "buildable now" (Design B: uid-501 vault + uid-502 Hermes tier):** the half that matters is real. The uid-501 vault (salt, held-out cases, anchors, registration map) is genuinely confidential and tamper-evident today, because uid 502 is denied uid-501 700 folders and the backup preserves that (1a). The uid-502 Hermes tier (L1-L3 text, OPERATIVE, logs, README) has no confidentiality and no integrity against a lead (1b). W3-03 says this honestly ("integrity only"); the honest line to add is that "integrity" too is only Will-run-to-Will-run anchoring, not continuous, and is defeated if Will's anchor record is itself on uid 502. Keep the vault; do not describe the Hermes tier as hiding A.
- **W1-08 / W2-02 signing and commitments:** correct designs, inert today (1b). They become real only after (i) a FIDO2/Secure-Enclave key the lead's uid cannot exercise, and (ii) the producer/closed-system user split. Buying and enrolling the hardware key is the one step that converts "written in Will's session" into "provably Will".
- **W3-01 minimal-exposure, W3-04 Will-literal README:** every opacity claim (opaque κ, hidden ℓ-factors, salted commitment, V-as-opaque-scalar) is void on one user, because the lead reads the maps, the salt and the producer source directly. These packages are sound only *after* the split; presented as today's state they give false opacity, the worst failure mode because Will would misread V trusting a boundary that is not there.

## 3. What each design needs from the separate user, and honest interim mitigations

Needs from the split (ordered):
1. A closed-system user (the leads + runtime) with a non-staff primary group, OR ~/exports, ~/.claude, ~/meridian, ~/.hermes all stripped of group/other read. Verify by a read attempt from the new user before anything formal goes inside. Without this the split is theatre (1a trap).
2. A producer user distinct from both Hermes and the leads, owning the producer code, its inputs (the OS mapping) and V's pre-stream records at 700. This is the precondition for tamper-voiding and for V-based opacity to mean anything (1c).
3. Hermes as the outer layer (its own user), so "MERIDIAN above the OS" and 4b become enforced, not declared. Then the Hermes tier of W3-03 gains the confidentiality it lacks today.
4. A hardware signing key enrolled in Will's account only, so authorship and invocation switches are forgery-evident (1b).

Honest interim mitigations (uid 502, no sudo) vs theatre:

HONEST:
- Move the salt, held-out cases and registration map into uid 501 now (W3-03 already does this). This is a real boundary today (1a).
- Will's checker keeps its anchor record (git HEAD, ledger head hash, README sha256) in uid 501, not uid 502. Then post-hoc tamper detection is real between runs, even though prevention is not.
- Keep the producer unbuilt until its user exists. Building it on uid 502 creates an asset the leads own.
- Inventory and, where possible, close the local debug listeners (Chrome :9222 especially) before the split (1d).
- Label every V-based or opacity-based result "exposed / not enforced" until the split, in the exposure register.

THEATRE (do not rely on):
- mode 700 on uid-502 folders (vault/, seals/, .hermes) — same uid, no barrier (1a).
- salted commitments with the salt on uid 502 — confirmation oracle (1b).
- "tamper voids V" as a README clause while the producer is uid 502 — the lead edits the clause and the voiding record (1c).
- "Will-signed" text with no key configured — unforgeable only once a key exists (1b).
- renaming a folder "vault" or a tier "above the OS" while it stays uid 502.

## 4. What it means for MERIDIAN (location, travel, forms)

- **Location:** today there are exactly two trust zones on this host: uid 501 (real) and everything-uid-502 (one zone, leads = Hermes = producer-to-be). Any MERIDIAN part that must be confidential from the leads, or tamper-evident, must physically be in uid 501 until the split. That is the salt, the held-out set, the registration map/key, the interpretation of any form of A, and Will's anchor/receipt record. Everything placed at ~/meridian (uid 502) is, until the split, readable and writable by the leads regardless of its name or mode.
- **Travel (Will -> Hermes -> closed system -> V):** the Will->Hermes joint and Hermes->leads joint both run inside uid 502 today, so neither is observable or protected, and V (outcomes only) sees neither. A lead can inject at the Hermes-memory layer, below dispatches (1d). The only hop that can be made honest now is Will->(uid 501 record): what Will signs/anchors in his own account.
- **Forms:** opaque symbols, salted commitments and hidden factors are opacity *designs*; none provide opacity on one user because the maps and producer source are co-resident with the reader. Choose forms for *meaning* now (which waves decided on other grounds), and treat all opacity as deferred to the split. The W3-03 package is the only one whose protected half (uid-501 vault) is real today.

## 5. Recommendations (PROPOSED)

1. State plainly to Will: 4b is not held on the host today (A's string is in Hermes state, the advisor transcripts and ~/exports), so "no A word string inside" is currently a design intent, not a fact. The swarm folder itself adds exposure.
2. Rank the user split (closed-system user with non-staff group + producer user) above every README/form decision. Until it lands, every opacity/integrity guarantee is deferred. Verify the split with a cross-user read attempt before trusting it.
3. Buy and enroll a hardware signing key in uid 501 only. It is the cheapest step that makes authorship and invocation switches forgery-evident, and it needs no split.
4. Put the salt, held-out cases, registration map and Will's anchor/receipt record in uid 501 now; never on uid 502. Drop the word "vault" for anything on uid 502.
5. Inventory the local listeners (esp. Chrome :9222) and Hermes's writable memory/kanban as injection surface; plan to isolate them at the split.
6. Owe exposure-register entries for: A's string in ~/.claude transcripts and Hermes state; this swarm folder (producer design, checker, salt location, gaming routes); the writable Hermes memory/kanban injection path. Drafts go to ../EXPOSURE-DRAFT.md (this session may write only in swarm/).

## 6. Risks and limits of this pass

- I did not test whether uid 502 can write ~/Library/LaunchAgents to alter the leads' or gateway's own launch (the plists are 644 uid 502 — writable — but loading changes may need the session; untested, and a real escalation path worth checking).
- I ran read-only only; I did not attempt any write, signature forge or injection, so the write/forge findings are reasoned from ownership and modes, not demonstrated.
- sudo is password-gated for uid 502, so privilege escalation via sudo is not available; other local-escalation paths (TCC, launchd, setuid binaries) were not surveyed.
- The grep counts used a 49-char prefix; longer or reformatted copies of A may exist beyond the count.
- Everything here is host-state as of 15:04-15:10 on 2026-10-10; it changes the moment the split or any mode change lands.

## 7. Rulings touched

- SYSTEM-BOUNDARY 02:47 4b (no A word string inside): shown not held on the host today; kept as intent, enforced only after the split. Needs Will's awareness, not a change.
- 02:47 4e (no enforcement on one uid): confirmed and sharpened; it governs every opacity/integrity claim in waves 1-2.
- 02:47 4a (agents see V): neutral; V's producer not yet built.
- 02:47 item 5 / ARCHITECTURE l.29 root placement: the uid-502 location gives no protection; placement matters only after the split.
- 22:48 item 1 (two formal objects; V never beside A) and item 6 (precision exposure): the "separate files" intent gives no separation on one user (same reader); not a reason to change the rulings, a reason to sequence the split first.
- Q1 (thin client; Hermes acts recorded as external inputs): the recording path (kanban, state.db, memories) is itself lead-writable today, so the record is not tamper-evident until the split + key.
- Q2 (separate evaluator seat, own user): its precondition (a user the leads cannot reach) is exactly what is missing; confirmed as blocking.
- W1d declaration 12, 01:50 hold, 21:24 structure: untouched by security.
- Will 14:46 invariants 1-3: kept; security is orthogonal to them, but invariant 2 ("agents see V") plus one-user means the agents also see V's producer and inputs today.

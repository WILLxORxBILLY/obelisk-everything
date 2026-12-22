# Obelisk · Implementation edition

Private working materials, 20 December 2026. The main conversation is indexed through its seven public exchanges ending at message row 6046. This folder stands beside the prior editions. It does not replace a production system.

**Begin the bounded private implementation. Keep live external effects and production release gated.**

## Read

* [Phone PDF](output/pdf/Obelisk.pdf) contains the blueprint, appendices and a tappable handoff example. Page 2 is the contents. The top of every page links to contents, decisions and the handoff.
* [Offline interactive reader](index.html) includes a budget simulator, 20 acceptance tests and an explorer of 407 interpretations and 3,936 finite bindings. Open locally in a browser. It needs no server. Source anchors outside the reader require the local sibling folders.
* [Blueprint](Blueprint.md) contains the argument and proposed interfaces. [Decisions](Decisions.md) separates the six authority questions, twenty recommendations and 33 individual register dispositions. [Implementation audit](Implementation.md) preserves the full compatibility grammar and discrepancies. [Coverage](Coverage.md) separates fresh checks from earlier evidence.

## Implement

1. Freeze the finite-1 subset from section 5. Version and test the canonical interface in section 11. Keep the 32-word reader as an explicitly identified compatibility profile.
2. Capture each formulation, version and occurrence as specified in sections 12–13. Record typed prerequisites, scope and grants at the point of work. [Database](evidence.sqlite) and [example queries](queries.sql) illustrate the private projection. Use `current_decision` for this edition.
3. Test the inquiry and handoff in sections 6–10. [TwoTap](TwoTap.obl) implements the finite order-21 successor circuit. The [profile](Handoff.json) and [transfer check](handoff.log) are simulated evidence. The account of required rights is a design proposal.
4. Use [the acceptance matrix](tests.tsv) and section 15 to evaluate the service. Tests listed as requirements have no implicit passing status. No pilot deployment, real remote migration or public release is authorized by these materials.

## Check

The [verification log](register.log), [Lean output](proofs.log), [browser checks](qa.log) and [phone navigation check](phone.log) cover different questions. Verify the files from this directory with `shasum -a 256 -c SHA256SUMS`. Full regeneration uses the original workspace and the steps in Coverage. For PDF regeneration create `tmp/pdfs` and `output/pdf` within the edition folder first. Keep the private database, schedule tables, source locations and original research excerpts inside an authorized boundary.

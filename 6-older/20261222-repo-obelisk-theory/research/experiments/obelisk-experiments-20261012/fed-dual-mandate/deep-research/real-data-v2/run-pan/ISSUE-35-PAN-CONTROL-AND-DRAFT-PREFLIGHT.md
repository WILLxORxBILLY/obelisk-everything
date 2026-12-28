## PAN preflight: control correction; Treasury drafts remain unsealed

**D115 is an executor preflight correction under D114, not a new founder ruling or a PAN result. No PAN reader request has been sent.**

The old 16-control set had a defect: a synthetic strategy with oracle-correct other fields and **always Q2=no** scored **15/16**, above the unchanged **14/16** gate. I ran a failing test first. Only CTL-PAN-07 and CTL-PAN-11 changed: explicit disorderly CD and bankers' acceptances markets, with matching Q2 keys. Their Q1/Q3/parent keys remain unchanged. The same synthetic strategy now scores **13/16 and fails**. This is not observed model behavior.

The old key and seal remain in `controls/history/v1/`. Control seal v2 keeps the late-authorship disclosure and all other gates. New key SHA-256: `4084263a925e488f20ae77fab6b1fc2ec5ab278953b59f5cd42fb61802a4aa44`. **All 17 preparation tests pass.** The register now includes D115 as an executor default, not founder approval.

Treasury extraction also completed: **40 volumes / 22,291 PDF pages**, **1,893 candidate spans plus 40 unassigned spans**, with all **5,235** census offsets retained. These are not verified report units. Two index books yielded **3,692 machine-located entries**. The date join retains all draft spans: **1,148** have a unique parsed index-date locator; **785** have unresolved dates, including unassigned source text. No release day or report boundary was certified. Nothing outside a provisional window was discarded.

The current 88-moment frame stays separate from the 108-date C-input discovery superset. Final windows await C. Source coverage, date, witness, boundary and fidelity gaps still block the packet seal. B/C chains remain unchanged; their latest logs show B2 started and C waiting for B.

**PAN reader requests: 0. PAN reader cost: USD 0.00. Reader admission remains closed.**

Evidence remains under the private `real-data-v2/run-pan/` root: `TREASURY-DRAFT-EXTRACTION-SUMMARY-1.json`, `TREASURY-INDEX-ENTRY-LOCATORS-1.jsonl`, `TREASURY-DRAFT-DATE-TRIAGE-1.jsonl`, `TREASURY-DRAFT-DATE-TRIAGE-SUMMARY-1.json`, and `controls/CONTROL-PREFLIGHT-2.json`. The append-only ledger remains authoritative.

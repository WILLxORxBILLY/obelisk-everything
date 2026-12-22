# Run plan B (placement): sealed for Will's approval

**Seal:** `run-b/INPUT-SEAL-B.json`, sha256 `00c4cbbdf66b29977acd0e82df2c64fb33cc6cfc3d02d8c4e18405493ba604fc`, covering 558 files (inputs, 535 B1 packets, keys and code). Admission is closed. `run_b.py open` refuses to run until `run-b/LAUNCH-AUTHORIZATION.json` names Will's approval and this hash.

## What is placed

- **180 contents** (D80–D84, D102, D103, D106). The partition gives **137 calibration and 43 held-out**.
- **Layers in the 180:** P 20, R 23, S 20, O 106, M 11.
- **Poles:** I 115, G 28, O 19, L 10, M 8. Poles O and L are short of the target of 20; D90 is not triggered.
- **Toolkit families:** U 57, 4 46, 3 42, 2 27, 5 7, 1 1. Family 1 (policy rate and open-market operations) has 1 item; the targets are soft (D83).
- **Act texts:** 58 acts. Their descriptions were checked by the second custodian: 48 ok, 8 on the source-text fallback, and 2 corrected to the fallback.
- **Screening labels** come from the Codex custodian (D105). The head's blind check agreed on layer for 62% of 45 items, above the declared 60% threshold. Agreement on the random 30 alone was 53%.

## Stages and size per family

| Stage | Content | Requests per family |
|---|---|---|
| B1 | Calibration (degree 24), bridges, H0 diagnostic, held-out locating (12 each), 5% repeats, on three axes | 528 |
| B1 | Role labels, 196 items | 7 |
| Fit | Davidson per axis, `fit_guard` gate, held-out location, 95% joint region by bootstrap (F2), giving the top-up list | 0 |
| B2 | Top-up (12 g + 12 o per triggered item), then 720 test pairs per axis, frozen after the top-up list | about 194 at a 12% trigger rate; 248 at 30% |
| **Total** | | **about 729 to 783**, under the cap of 816 |

## Caps and guards (D104)

- **DeepSeek cap:** USD 14.90 and 816 requests. At A1's mean cost (USD 0.01795), the expected spend is USD 13.1–14.1. Reaching either cap stops the run, and partial results are reported.
- **OpenAI** (Codex, gpt-6.1-sol) and **Anthropic** (Cursor, Claude Sonnet 5.5 300K High) take the same number of requests on their subscription routes.
- **Guards:** A1's runner logic. D78 retries with the same bytes only. The model check stops a family. The failure-streak stop applies. At most two loops run at a time, under launchd.

## Disclosed

- **Power:** the G2 power is 0.64 at 720 test pairs (D104), and it was computed for 60 held-out items; there are 43 (D106).
- **Blinding:** the readers recognised the source in A1 (OpenAI 185 of 187, Anthropic 156 of 187), so blinding is not demonstrated.
- **Identity:** exact-name act keys split some programmes; identity is verbatim only (D100).
- **Abstentions:** the eight INS term fields that failed R0 abstain in the maps.

## On Will's approval

1. Write `LAUNCH-AUTHORIZATION.json` with his words and the seal hash.
2. `open`.
3. B1: DeepSeek with Anthropic, then OpenAI.
4. Fit, then freeze.
5. B2.
6. `close`, then the results and costs go to Will on #35.

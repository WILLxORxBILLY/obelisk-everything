# Review of the surface-test protocol (agent-written, independent reviewer, 2026-11-11)

Reviewed: `scratchpad/notes/SURFACE-TEST-PROTOCOL.md`, read against `theory/conjectures/C-040-the-surface-ledger.md`, `theory/conjectures/C-045-the-interiors-store.md` and the scout's `EDGE-S2-encyclopedia.md`. I wrote none of these. How I know each thing: [PAGE url, 2026-11-11] means opened today through the fetch tool, which returns a small model's summary of the page and not the raw page. [MEMORY] means recalled and not checked today. ARGUED means my own reasoning.

Look-ups against a public interface: **one**. It was `GET wikiwho-api.wmcloud.org/en/api/v1.0.0-beta/rev_ids/Bauxite/?editor=true&timestamp=true`, a generic mineral article, to see the editor-field format, whether the data are current, and the size of the response. I read it in two parts from the fetch tool's cache; that was one request. I also opened the service's OpenAPI specification (`?format=openapi`). That is a documentation page, not a data request.

## Verdict

1. The plumbing is mostly sound. The service exists and is current, it has the fields the protocol needs, and the two-stage discipline is right. Two plan items break as written: getting the article list (enumerating the marker categories is far more than 300 requests), and the client identity (Wikimedia's policy asks for contact information).
2. The test is close to a foregone conclusion. Published work already shows a large rise, and blanking and status-quo norms push towards a rise mechanically. The design labels "rises" as hardening, but C-045's own law with loss does not fix that sign.
3. Only "no dependence" would count against the conjecture, and even that only weakly. As framed, this is an application that picks a sign, not a test of the theory, and it should be presented that way.
4. The decision rule is under-specified (which subset decides, what happens when subsets disagree), over-stratified for the likely data, and underpowered for the 0.8 to 1.25 band at the sizes in view.
5. Fixable before any fetch. The must-fix list is at the end.

## Data source facts

**WikiWho (word-history service).**
- It is hosted at `wikiwho-api.wmcloud.org` and lists 70 language editions, English included, each labelled "v1.0.0-beta" [PAGE https://wikiwho-api.wmcloud.org/, 2026-11-11]. Since August 2021 it has been maintained on Wikimedia Cloud Services by Community Tech and the Wiki Education Foundation. Issues go to the Phabricator tag #wikiwho [PAGE https://www.mediawiki.org/wiki/WikiWho, 2026-11-11]. GESIS hosting is ending; "only Wikimedia will continue its support". The code is GPL-3.0 [PAGE https://github.com/gesiscss/wikiwho_api_public, 2026-11-11].
- **Endpoints** [PAGE https://wikiwho-api.wmcloud.org/en/api/v1.0.0-beta/?format=openapi, 2026-11-11]:
  - `all_content/{title or page_id}`: every token ever present. It has an optional `threshold` ("only tokens that are deleted more times than threshold").
  - `rev_content`, `latest_rev_content` and `range_rev_content/{title}/{start}/{end}`.
  - `rev_ids/{title or page_id}`, with `editor` and `timestamp` flags.
  - The token flags are `o_rev_id`, `editor`, `token_id`, `in` and `out`. Tokens also carry `str`, the token string, which the protocol's "nobody reads any text" will have to filter or ignore.
  - The only documented errors are 400, 408 (request timeout) and 503. No rate limit, size limit or usage policy is stated anywhere I read.
  - The specification warns that revision order is by timestamp, not by revision number, and that "these two can very rarely be conflicted".
- **Field meaning** [PAGE https://ar5iv.labs.arxiv.org/html/1703.08244, 2026-11-11, the TokTrack paper by the same group]:
  - `out` is the list of revisions that deleted the token, and `in` the list of revisions that reinserted it, in time order, each `in` following an `out`. They are revision ids. To get who and when, join them to `rev_ids`.
  - Tokens are whitespace-delimited. Special characters are both tokens and delimiters, wiki markup ("[", "]", "|", "{{") counts as tokens, and case is ignored.
  - The editor field is the user id. Unregistered editors appear as "0|" followed by the IP; my look-up showed `0|<IPv4>` and `0|<IPv6>`, and plain digits for registered editors.
- **Currency.** The look-up returned revisions from 2001-05-17 up to 2026-10-31, so the English data are current to within days for that article. The response was about 108,500 characters for roughly 1,100 revisions, about 100 bytes per revision.
- **Accuracy.** The 95% figure is from the 2014 paper's evaluation "on fairly revision-rich articles" [PAGE github, mediawiki]. It measures the attribution of who first wrote a token. It does not measure whether `in`/`out` deletion and reinsertion events are correct, and the TokTrack paper does not re-evaluate it [PAGE ar5iv]. The protocol's "at least 95% accurate" therefore overstates what is known about the outcome variable.
- **How matching works** [PAGE ar5iv]. Each revision is split into paragraphs and sentences, which are hashed and matched against *all* earlier revisions; a plain text diff is the fallback. This is why reverts to much older versions are handled: the restored paragraph matches an old hash and its tokens get an `in`, not a new origin. Moves across articles are not tracked. Moves within an article are not discussed. Errors on frequent short tokens and markup are not evaluated.
- **Prior counts useful for planning** (all English articles up to 2016) [PAGE ar5iv]:
  - 61.5% of edits remove or reinsert something; 38.5% only add.
  - 14.8% of revisions fully revert another editor, and 50.7% partially revert someone (any token restored or removed).
  - Identity reverts (whole-page hash match) are 8.9% of revisions.
  - The paper uses a 48-hour survival cut-off, citing Halfaker.
- **Size** (ARGUED). The average article in TokTrack has about 2,600 token instances, but articles with 200 to 1,500 edits are much larger. I estimate 2 to 15 MB of `all_content` JSON per article and about 0.02 to 0.15 MB of `rev_ids`, so roughly 100 to 600 MB for 40 articles. The 500 MB ceiling is plausible but could bind at the top of the edit range. A first-time computation on an uncached article may return 408 and need a retry, which counts against the request budget.

**The encyclopedia's own interface.**
- Revert tags `mw-undo`, `mw-rollback`, `mw-manual-revert` and `mw-reverted` [PAGE https://www.mediawiki.org/wiki/Manual:Reverts, 2026-11-11]:
  - `mw-manual-revert` and `mw-reverted` exist from MediaWiki 1.36.
  - Manual-revert detection searches only the last 15 revisions by default.
  - `mw-reverted` is added by a job after the reverting edit is saved, only if no more than `$wgRevertedTagMaxDepth` edits were reverted and only when the reverting edit is auto-approved. It is never added to log dummy revisions.
  - The page states no deployment date. I recall deployment to Wikimedia wikis in the second half of 2020 [MEMORY]. The tags are applied when an edit is saved, so earlier history has none (ARGUED from the page, which describes no back-fill).
  - **So tool and undo tags cover only about the last five to six years of any article.** Before that, tool-made undoing has to be read from edit-summary patterns and user groups, a different rule in different years.
- Automated accounts. The current bot group can be listed; former bots and the "name or group" double source are a known wrinkle [EDGE-S2, PAGE mediawiki_history_dumps]. Historical bot status per edit is in the history dump, not cheaply in the API [EDGE-S2].
- Client identity: "Scripts should use an informative User-Agent string with contact information, or they may be blocked without notice". Generic agents may get HTTP 403 [PAGE https://foundation.wikimedia.org/wiki/Policy:Wikimedia_Foundation_User-Agent_Policy, 2026-11-11]. **The protocol's "generic client name and no personal detail" is not compliant.** Will has to choose a contact (a wiki user page, a project web page, or an address) or accept the risk of a block. That is his decision, not the agent's. I found no numeric rate limit. The etiquette is serial requests and `maxlag` [EDGE-S2].
- Temporary accounts replacing displayed IPs from 2025 [MEMORY, EDGE-S2]. These change what "unregistered" means for recent arrivals, and the WikiWho editor format for them is **not checked**.

**Is 300 requests and 500 MB sensible?** Megabytes, yes. Requests, no, for one specific reason (ARGUED):
- The protocol's frame is "pages carrying a variety-of-English marker". Listing those through the category interface is about 426,000 / 500 ≈ 850 requests for British English and about 1,480 for American English [counts from EDGE-S2].
- The 200 to 1,500 edit filter needs an edit count per candidate. The plain interface gives that only by paging the revisions, so several requests per candidate, and many candidates fail.
- The per-article part fits: 2 WikiWho calls, 1 to 3 revision-list pages with `tags|sha1|user|userid|timestamp|size|comment`, 1 protection-log call, about 5 to 7 per article, roughly 250 for 40 articles.
- Fix: declare a frame that can be enumerated cheaply, such as named monthly subcategories, or a fixed list of page ids checked 50 per request, plus a fixed candidate cap. Or drop the marker requirement (see Secondary measures). Then re-cost it.

## The mapping

- **"That spot" as the displaced words.** Defensible as the most local reading, and computable straight from `out` lists, because the displaced tokens of revision r are those with r in `out`. What it leaves out:
  - **Pure additions.** In 2016 that was 38.5% of edits [PAGE ar5iv], and it includes much vandalism. Their spot is the insertion point, which needs token positions, which `all_content` does not give. It would need `rev_content` of the parent revision, one request per arrival, which does not fit the budget.
  - **The article-level store.** C-045 puts a store under a *patch*, so the article or the section is at least as natural a reading as the very words.
  - **Formatting tokens**, unless filtered.
  - Say plainly that the test covers displacing arrivals only, about three in five.
- **"Accepted work already at that spot" as how long the words had stood.** This is the weakest link, and it touches the sign of the result (ARGUED).
  - Standing time measures *time*, not *work*. Words that stood five years in a quiet article had no arrivals at all.
  - Under C-045 item 1, a store with loss λ and no light decays towards ρ* = 0. So **under the protocol's own hardening law, long-untouched text should be soft, not hard.** The reading predicts "falls" for exactly the text the protocol expects to "rise".
  - "Number of later edits survived" is nearer to accumulated exposure, but it is collinear with article activity.
  - **The protocol must state, before data, which C-045 store it means** (cumulative with no loss, or decaying at some λ) and derive the predicted sign from it. Otherwise "rises means hardening" is a label chosen after the fact.
  - Cleanest operational store:
    - **Exposure:** the count of *kept* arrivals that touched the displaced tokens or their paragraph, a cumulative store.
    - **Decayed version:** the same count weighted exp(−λ·age), with λ fixed from the pilot's revert-time scale and declared.
    - **Separately as covariates:** origin age (from `o_rev_id`) and continuous standing age (time since the last `in`).
  - These two ages differ for text that was vandalised and restored. Restoration resets "time since last in", which makes heavily vandalised text look young. The protocol does not say which age it means.
- **"Sent back" as defined is not yet distinguishable from ordinary later editing.**
  - Common tokens ("the", "of", "[[", "|") get reinserted by unrelated later rewrites, and WikiWho will record that as an `in`.
  - Proposed definition of sent back: within W hours, a single revision by a different editor (not a self-revert) that reinserts at least 90% of the arrival's displaced *word* tokens and removes at least 90% of its added word tokens. Word tokens means alphabetic, not markup.
  - Validate it in the pilot against whole-page identity reverts found mechanically by `sha1` in the revision list, which is ground truth for full reverts. Also report a looser "partial" outcome (at least 50%) as a sensitivity check.
  - **Kept:** not sent back within W, with arrivals in the last W hours before the data cut-off excluded (censoring).
- **Window.** Most reverts are fast, and 48 hours is the field's convention [PAGE ar5iv]. Primary: 48 hours on the clock, not a count of revisions, because a revision count speeds up in busy articles and couples the window to recent activity. Sensitivity: 7 days. The pilot measures the time-to-revert distribution; it does not choose W by the outcome contrast.
- **Recent activity.** At article level (30 days) it is too coarse for "that spot". Add a spot-level measure from the displaced tokens' own histories: their number of earlier `out` events, which is "arrivals at that patch". The protocol must also separate *all* recent arrivals from *kept* recent arrivals; see the panel section for why.
- **Ownership.** "Largest contributor" must be computed as of the arrival time, not over the whole history; using later edits leaks future information.

## Ways it could mislead (could come out "rises" whatever is true)

| Mechanism | Handled by the planned grouping and exclusions? | What would handle it |
|---|---|---|
| **Blanking and mass vandalism** displace a large share of the article, so they displace old text by construction, and they are almost always reverted | Partly. The size-of-displacement and editor-kind groups help, but within one article a blanking still lands in the "old" third against small copyedits in the "young" third | Exclude arrivals removing more than X% of the article or more than N word tokens (X and N from the pilot). Make the primary population small displacements, say 1 to 50 word tokens |
| **Survivorship:** old text is text that survived and so tends to be good; arrivals against it tend to be worse | No | Hold the arrival fixed. **A within-edit design:** among tokens displaced by the *same* edit, are old ones more likely to be restored than young ones (partial restorations)? Editor, time, tools and activity are then identical. Add an editor fixed effect wherever editors repeat |
| **Status-quo norms** (restore the stable version while a dispute is discussed): a written norm, not an interior change | No. It is indistinguishable from "hardening" by design | Say so. It is the panel's first objection (below) |
| **Edit kind:** deletions are reverted more than rewordings, and old text is more often deleted outright than reworded | Size group only | Group by kind: pure removal versus replacement (some added tokens), mechanical from token counts |
| **Section position:** the lead and infobox are old, watched and defended | No. `all_content` gives no positions | Not fixable within budget. Filter markup tokens to remove infobox and template structure, and declare the rest a limitation. Or fetch the parent `rev_content` for a fixed random subsample of arrivals |
| **Protection and traffic:** semi-protection changes who can arrive, and high-traffic pages are both old-texted and quickly reverted | Article group and activity, partly | Protection status at arrival time, one log call per article. The 1,500-edit ceiling excludes the worst high-traffic pages; declare the population |
| **Tooling over time** (the anti-vandal bot from 2010, filters, pending changes, revert tags from about 2020, temporary accounts from 2025): age rises with calendar time inside an article | The year group handles the level, not tool *identification*, which is uneven by year | Either restrict the primary analysis to arrivals after the tags exist (say from 2021-01-01) or use one mechanical rule for all years (`sha1` identity reverts plus a frozen edit-summary pattern list). Fix the data cut-off date |
| **Matching errors on old tokens:** markup and frequent tokens, and text moved inside the article being read as remove plus re-add | No | Word tokens only, and validate against `sha1` reverts in the pilot. A move inside an article can create spurious displaced old tokens that are "restored" at once; exclude restorations within the same revision |
| **Owners defending their words** (old text often has a present author) | Yes, if the restricted subset decides | Keep, with ownership as of arrival time |
| **Choosing the population for the secondary measure** (variety-marked pages) | No | Do not let the secondary measure set the frame |

## The decision rule and power

**Identifiability.**
- The rule says "rises" needs the full set *and* the restricted set (or the three subsets, depending on how it is read). It does not say which set decides "no dependence", or what happens when the full set rises and the restricted set is inside the band.
- That leaves the result open to choice after the fact. Name one primary analysis, the restricted one, and treat the rest as reported but not deciding.
- Thirds also need definition: cut-points pooled across articles or within each article, and on which age.

**Over-stratification.**
- Article × year × activity level × displacement size × editor kind is about 5 × 3 × 3 × 3 ≈ 135 cells per article, with perhaps 5 to 15 events per article (below).
- A combined odds ratio over groups uses only cells with both an old and a young arrival and at least one event. Most cells will be singletons, so information collapses.
- Better: conditional logistic regression with the article as the group, and year, log activity, log size, editor kind, protection and spot-level earlier `out`s as terms in the model. Exposure as a continuous log store, with thirds reported. Article-cluster bootstrap with B fixed and a fixed seed.

**Expected events per article (ARGUED, from the 2016 shares above).**
1. An article of about 500 edits has about 300 displacing edits.
2. About 10 to 15% of edits are fully reverted, so about 30 to 45 sent back.
3. Removing bot and semi-automated anti-vandal reverts (my recollection is that they are the majority on English articles [MEMORY]) and owner undoings leaves **roughly 5 to 15 qualifying events per article**.
4. The two compared thirds hold two-thirds of those.
5. If the built-in undo button counts as a "tool", almost nothing is left. **Define "tool" as bots plus named semi-automated anti-vandal tools, not undo or manual restoration.**

**Power (ARGUED).**
- For a 95% range inside 0.8 to 1.25 around 1, you need a standard error of log-odds of at most about 0.11. Events dominate, so that needs roughly 300 to 400 events in the compared groups, more with clustering (design effect about 1.5 to 2), so about 500 to 700.
- At about 6 to 10 per article, **"no dependence" needs about 70 to 120 articles.**
- A rise of the published size (odds ratio of 3 or more) would show with about 15 to 25 articles.
- The design therefore detects "rises" easily and can hardly ever declare "no dependence" at 40 articles. That asymmetry favours the outcome the theory survives.
- Smallest Stage 2 that can reach any of the three verdicts: **about 100 articles**, re-costed at about 6 requests each, about 600 requests and an estimated 1 to 1.5 GB. Fix the number from the pilot's event count before Stage 2, with no interim looks and no optional stopping.

**Better rule.**
- Primary estimand: the conditional log odds ratio per doubling of the store, in the restricted population of small displacements.
- Verdicts:
  - "rises" if the 95% range is above 0;
  - "falls" if it is below 0;
  - "no dependence" if it lies inside ±log 1.25;
  - otherwise uninformative.
- The full-set and other analyses are descriptive only.
- Add the within-edit token analysis as a second pre-declared estimand with the same verdict logic. If the two disagree, report that as the result.

## What to freeze before Stage 2

**Written down, hashed and reviewed before any Stage 2 request:**
1. **Store and sign.**
   - Which C-045 store the exposure stands for (cumulative or decaying, and λ if decaying).
   - The predicted sign under hardening and under softening, derived from that store.
2. **Article frame and selection.**
   - The frame.
   - The arithmetic rule and its seed.
   - The edit-count range.
   - The replacement rule for timeouts and failures.
   - The data cut-off timestamp: drop all revisions after it.
3. **Tokens and arrivals.**
   - Which tokens count (word tokens; the exact regular expression).
   - Displaced and added token sets per revision.
   - The blanking exclusion (X, N).
   - Self-revert and same-revision-move exclusions.
   - Censoring at the cut-off.
4. **Outcome.**
   - The "sent back" thresholds (90% / 90%).
   - "Another editor".
   - W = 48 hours.
   - The partial-revert variant.
5. **Tools and editors.**
   - The bot and tool rule: sources, edit-summary pattern list, year range.
   - The editor-kind definition, including temporary accounts.
   - Ownership as of arrival time.
6. **Covariates and model.**
   - Each covariate's definition and functional form.
   - The model.
   - Bootstrap B and seed.
   - Software commit.
7. **Decision and size.**
   - The primary population.
   - The decision rule with its precedence.
   - The sample size with no interim analysis.
   - The analyses reported but not deciding.

**What the pilot must measure to set those** (and nothing else):
- Field behaviour and timeouts.
- Requests and megabytes per article.
- Qualifying events per article in the restricted population, which sets Stage 2 size.
- The share of reverts that are bot or tool made, by year.
- The distribution of time to revert, which sets W.
- The distribution of the store and of the two ages, which sets cut-points and λ.
- The share of blanking-size arrivals, which sets X and N.
- How well WikiWho-derived "sent back" agrees with `sha1` identity reverts (both kinds of error).
- Tag coverage by year.

**The pilot must not compute the old-versus-young sent-back contrast.** Have the code withhold it, or the measures get tuned on the answer after all.

## What a panel would say

1. **"You knew the answer."**
   - The published work the protocol cites already shows a fifteen-fold rise.
   - The encyclopedia's own norms tell editors to restore the stable version.
   - Blanking produces a rise mechanically.
   - A rise therefore confirms nothing specific to the theory. Honest answer: yes.
2. **"Both directions confirm you."**
   - C-040 itself says the sentence "does not say which way the surface's answer then moves". Rises supports hardening, falls supports softening.
   - **Only "no dependence" counts against the conjecture**, and even that only against the narrower claim that taken-in work changes *the share sent back*. C-040 leaves "how that share depends on the store" open and Will's, so the interior could change without the share moving.
   - The design is also least able to deliver "no dependence" (power section), and prior evidence makes it unlikely.
   - Plainly: **as designed, this is not a test of the theory.** It is a measurement of the sign and size of one dependence in one record, under one declared mapping. Its honest use is to choose between C-045's branches for this record, and to show that the bookkeeping can be put onto real records with no reader. That is worth doing, but it must be called that before the panel, not after.
3. **"Your mapping picks the sign."**
   - With loss, C-045's hardening law makes long-untouched text soft.
   - "How long it stood" is therefore not the store, and the protocol's label "rises = hardening" contradicts its own instance law unless the store is declared to have no loss. That must be fixed in writing first.
4. **"Recent activity is your mechanism, not your rival."**
   - In C-045 the resting store is set by the light reaching the patch (item 1: ρ* = κI/(κI + λ)), so controlling for recent arrivals partly controls away the hardening mechanism.
   - The contrast the ledger actually draws is between arrivals **taken in** and arrivals **sent back**. Recent activity mixes the two.
   - **What would make this a test with a real chance of failing:** pre-register C-045's distinctive predictions:
     - (a) At equal recent arrivals, the *kept* share of them predicts the chance of being sent back, but the sent-back share does not.
     - (b) The effect of past kept work decays with time since that work, at a rate consistent across articles, so no effect of deep history beyond the decay scale. A lasting effect of deep history would, by C-045 item 3, require softening somewhere.
   - Both could come out against the hardening-with-loss law. That is the only place where this record could embarrass the theory.
5. **"Selection and generality."** Variety-marked articles between 200 and 1,500 edits, displacing edits only, one encyclopedia. Answer: declared population, one application, no claim beyond it. C-040's "nothing has been run on real records" becomes "one record, one mapping".

Also check the prior-art description. My recollection is that Halfaker and others (2009, "A jury of your peers") studied ownership, meaning editors reverting removals of their own words, and editor experience [MEMORY]. The protocol's statement that the study "did not separate" ownership should be re-read in the paper before the panel cites it.

## Secondary measures

- **Variety-of-English departure.**
  - A distraction for this test. It is reader-free and interesting, but it measures a style rule, not the store.
  - It is the reason the frame is restricted to marked pages, which costs about 2,300 enumeration requests and biases the sample towards better-developed articles.
  - Its word-list pitfalls (Oxford spelling, proper names, quotations, chemistry spellings) need their own validation [EDGE-S2].
  - Drop it from Stage 2, or run it later on its own frame.
- **"The store forgets."** Keep it and **promote it to a pre-declared estimand.**
  - It is the one place the theory (C-045 items 1 to 3) makes a prediction that can fail: decay of the effect of past kept work at fixed recent arrivals.
  - It is computable from `out`/`in` histories with no extra requests.

## Must fix before any fetch

1. **Store and sign:** declare which C-045 store the exposure stands for (cumulative, or decaying at λ). Derive the predicted sign under hardening and softening from it before data. Separate kept arrivals from all arrivals.
2. **Accounting for the theory:** state in the protocol that only "no dependence" counts against the conjecture, that prior evidence makes "rises" likely, and that the primary purpose is to choose a sign. Add the decay and kept-share predictions as the parts that can fail.
3. **One primary analysis:** one population (restricted: no bot or tool undoing, no owner undoing, small displacements, blanking excluded), one estimand, and a decision rule with precedence when subsets disagree.
4. **"Tool" defined:** bots plus named semi-automated anti-vandal tools, not undo. One identification rule across years, or restrict to the years with revert tags.
5. **"Sent back" defined mechanically:** word tokens only, at least 90% restored and at least 90% of additions removed, a single revision by another editor, a 48-hour clock window, censoring at a fixed data cut-off. Validate against `sha1` identity reverts in the pilot.
6. **Ages specified:** origin age versus continuous standing age. Ownership and largest contributor computed as of arrival time.
7. **Frame redone:** a frame enumerable within budget. Drop the variety-marker requirement for the main test, and re-cost the requests.
8. **Client identity:** the User-Agent needs contact information under Wikimedia policy. Will chooses what to give.
9. **Model:** conditional logistic regression with the article as the group, rather than the five-way cell grouping. Stage 2 sized from the pilot's event count, at roughly 100 articles, with the budget restated (about 600 requests, about 1 to 1.5 GB). Will approves the new ceiling.
10. **Pilot blind:** the pilot never computes the old-versus-young sent-back contrast.
11. **Prior-art claim re-checked:** re-read the Halfaker 2009 ownership claim before it goes in front of a panel.

## Not checked

- The 2014 WikiWho paper's own evaluation: what the 95% measured, the gold-standard size, failure cases. I saw only secondary statements.
- How WikiWho treats moves within an article, revision-deleted text, and temporary-account editor ids.
- Typical `all_content` size for an article of 200 to 1,500 edits. This is estimated, not measured; one look-up of `all_content` in the pilot will settle it.
- WikiWho caching behaviour and the timeout rate on first computation.
- The revert-tag deployment date on English Wikipedia. Whether `mw-reverted` fires reliably there, given its auto-approval condition. Whether English Wikipedia's patrol settings affect it.
- Numeric API rate limits (none found) and any 2026 changes to Wikimedia's expectations of automated clients.
- The share of reverts made by bots and tools on mid-sized English articles. The rough figure above is from memory.
- The Halfaker 2009 paper's content and the 0.016 to 0.25 figures.
- The session's earlier measurement notes cited by C-040 (`records/runs/20261111-order-and-watch/...`). These were outside my permitted reading.

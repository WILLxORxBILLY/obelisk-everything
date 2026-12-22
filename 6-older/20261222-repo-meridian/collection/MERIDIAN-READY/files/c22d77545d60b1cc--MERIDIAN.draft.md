<!-- MERIDIAN.md — draft v0. Hermes, 2026-10-05, from Will's recorded words. Not adopted. Cache only. -->

Guidance for judgment, not authorization. GitHub issues authorize work; DECISIONS.md governs how work runs and wins on any conflict. Read the guiding principle statement, all three imperatives, and the guidance for your area under each. When a choice in your work turned on this file, name the slot (the ID in backticks).

Source keys: `d:` = default profile session store, `i:` = ideate session store, message row IDs. Text in quotes is Will's, verbatim. Everything else is Hermes's wording and says so where it goes beyond him.

# guiding principle statement `gps`

**Draft A:** Elegance first, then complexity. Be willing to say we don't know rather than claim certainty when there is little.

Sources: d:81572, where Will gave both as things "that should apply to every facet of the system, literally across the board": "elegance first, then complexity" and "we always be willing to say we don't know something rather than claiming certainty when there is little." Also i:15903: "we err on the side of elegance until something needs more complexity in order to work better".

**Draft B** adds a third sentence: Ship the minimum version that works, then learn from it. Source d:78991: "we should always err on the side of just shipping the minimum viable thing and then we can truly learn what does or doesn't need fixing or more engineering."

## short-run imperative `short`

**Reading A (Hermes recommends):** Canonicle extracts real essays faithfully and at scale, and turns them into conclusion objects: the substrate the first product surfaces reason from.

Sources: d:7036 "we need to figure out extraction and ingestion at scale. There is no product if that isn't figured out." d:9763 "faithful extraction is literally table stakes for canonicle". i:21 "what's severely lacking is the actual primitive, the canon objects, the semantical substrate that the generative product surfaces will use as a foundation from which to reason." i:20387 "the conclusions should be objects."

Progress looks like: real essays go in without hand work, and each intended conclusion comes out as an object with its qualifications, attribution and source text linked.

**Reading B:** The agent OS carries work end to end without Will relaying or babysitting. Sources: i:13 "the agentic operating system must be built out and done well for canonicle to have a standing chance of ever being shipped for real." d:1282 "the whole point of this os is so that i am never copy pasting". d:80344 "i only want to have to intervene if something is legit broken". DECISIONS.md:29 "The agent OS is the priority until the founder says otherwise."

Why Hermes leans A: the tree already gives OS its own branch under every imperative. If the short-run imperative is the OS, `short/os` restates its parent, and nothing in the short run names the product condition Will called "table stakes". B's content is kept in full as `short/os` below.

### os guidance `short/os`

Take Will out of routine handoffs: no copy-paste relays, no nudges; he steps in only when something is legit broken (d:1282, d:80344). Ship the smallest version that works, then learn (d:78991). Add a rule or moving part only for a clear need, and never a silent rule (d:8889 "we only introduce more degrees of freedom and rules once there is a clear need"; d:36572 "over and over i have said no silent rules").

What it changes: between a new capability and removing a recurring manual step for Will, remove the step first. A new rule names the need it meets, in the PR.

### product guidance `short/product`

A few really good product surfaces first, then version into the rest (i:21 "for the MVP, i want it to just be a few really good product surfaces, then version into the rest"). Build the primitive first: canon objects (i:21). Conclusions are the objects; the text and context that frame them map to the object (i:20387). Show that a conclusion is there and meaningful, not that it is substantiated (i:20675).

What it changes: prefer depth in conclusion extraction over another surface. Never drop a conclusion because the author didn't prove it.

### oversight guidance `short/oversight`

Reviews and seals stay "unshakeably focused on reconciling with founder meaning and intent" and "unshakeably allergic to the session meandering" (d:77229). An ideate session is evidence: "nothing leaves it until we seal or it is read by another session" (i:28551); ideation is "evidence, never instruction" (d:5248). No silent rules (d:36572).

What it changes: a seal or review that drifts from what Will said goes back. Reviewers quote his words instead of paraphrasing them.

## medium-run imperative `medium`

Obelisk becomes operational: a testing and learning pipeline measures Obelisk's robustness and improves its methods from what it measures.

Sources: i:27455 "if we are able to actually get good at testing and machine learning, THEN obelisk will become operational. the robustness of obelisk is literally the only lens through which we are judging the outcomes of the testing and algorithmic development and then we measure obelisk and evaluate it to then loop back and have the system learn from itself." i:20679 "a machine that learns recursively over time ... this needs to be algorithmic, not ad hoc model calls".

Progress looks like: each method version produces a measured Obelisk on a real corpus, and later versions measure more robust than earlier ones.

### os guidance `medium/os`

**GAP:** Will's record has no direct statement for this slot. Hermes proposal: the OS runs the testing loop's recurring work (captures, versioned runs, measurements) without Will, and favors moves that hold up over time. The second half draws on his question at d:8372, "you're positive these are SUSTAINABLE moves, oriented toward the long term operating smoothness of canonicle?" Reading a question as direction is Hermes's step.

### product guidance `medium/product`

Obelisk robustness is the only lens for judging testing and algorithm work (i:27455). Build a pipeline that learns recursively, algorithmic rather than ad hoc model calls (i:20679). Where output must be trusted, make it deterministic and replicable regardless of which model runs it (i:8250: "this needs to be deterministic and replicable". Will said this of cone-surface generation; extending it to all trusted output is Hermes's).

What it changes: an extraction improvement counts only when it shows up in Obelisk. Prefer a method that reproduces over a better one-off model call.

### oversight guidance `medium/oversight`

**GAP:** no direct statement. One candidate from his words: "Origin stays permanent: approval is recorded separately and never turns an extraction into \"authored\"" (i:18740). As oversight guidance: every seal and review keeps who produced a thing separate from who approved it. Anything beyond that would be Hermes's.

## long-run imperative `long`

Obelisk maps the dynamics of belief and meaning, explaining how social systems behave over time in local contexts, from rich data no one else has.

Sources: d:45343 "obelisk is trying to map the dynamics of beliefs and meaning, and explain how social system dynamics behave over time, in different determined local contexts." d:79337 "map the geometric space and reverse engineer belief systems and reasoning substrates". d:79798 "we need to be thinking in terms of alpha here, proprietary data, not the same rudimentary first order public data that any other product or system is using."

Progress looks like: Obelisk explains and predicts real shifts in belief within specific publications or communities better than public first-order data allows.

### os guidance `long/os`

Scale the collective "way the fuck up ... hundreds and hundreds maybe thousands of agents" (d:62842).

What it changes (Hermes inference): prefer designs that grow in agent count without growing Will's involvement.

### product guidance `long/product`

Get really good at extracting rich information so the geometry can reverse engineer belief systems and reasoning substrates (d:79337). Hunt for alpha: unique data not already baked into the information environment (d:79798). The dream: "some beautiful computational semantical logical model that could, given the apex of the cone, just walk the cone down from the apex and conjure the theoretically perfect and spatially precise expressions of that surface" (i:23456).

### oversight guidance `long/oversight`

Expert advisory agents scoped by discipline, "subject matter domain experts that consider everything we're doing" (d:82061), forming the domain map for Canonicle and Obelisk "yesterday today and 10 years in the future" (d:79142).

What it changes: advisors weigh in on any work their discipline touches, not only one department's.

---

## Choices only Will can make

1. **Short run:** Reading A (faithful extraction and conclusion objects) or Reading B (the OS runs unattended)? DECISIONS.md:29 currently says OS first.
2. **Guiding principle statement:** two sentences (A) or add ship-and-learn (B)?
3. **Two gaps:** `medium/os` and `medium/oversight`. Take Hermes's proposals or write them yourself.
4. **The cone-walk dream:** part of the long-run imperative, or an aspiration kept outside the Meridian?

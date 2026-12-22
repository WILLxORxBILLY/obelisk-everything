# P4. Text predicting text: what exists for making a body of text "predict" something unseen, with language models as the machinery

2026-11-30. Third pass, practical lane. Sources only; the suggesting is left to the head agent.
All web pages were fetched on 2026-11-30 with curl. Marks: no mark = I read the passage in the
source itself; `[partial]` = I read the named sections only, not the whole paper; `[snippet]` =
I saw only a passage returned by a paper-search tool; `[unconfirmed]` = I could not confirm it on
the vendor's own page; `[mine]` = my inference or arrangement, not the source's statement.

## Read in full

"Read" here means: text extracted from the PDF or page and the listed parts read. No long paper
was read end to end including every appendix; the third column says what was.

| Source | URL | What was read |
|---|---|---|
| Delétang et al. 2023/24, "Language Modeling Is Compression" (ICLR 2024) | https://arxiv.org/abs/2309.10668 | Sections 1–5 in full; Appendix B.1 opening. Appendices A, C not read. |
| Cilibrasi & Vitányi 2005, "Clustering by Compression" | https://arxiv.org/abs/cs/0312044 | `[partial]` Abstract, Section 1, Section 3 (definitions 3.1–3.2, NCD properties, Theorem 3.6 statement), Sections 5.2–5.3. Proofs, quartet method and other experiments not read. |
| Jiang et al. 2022, "Less is More: Parameter-Free Text Classification with Gzip" | https://arxiv.org/abs/2212.09410 | `[partial]` Abstract, Section 1, passages on NCD, compressor comparison, stated drawbacks. |
| Valmeekam et al. 2023, "LLMZip" | https://arxiv.org/abs/2306.04050 | `[partial]` Abstract, Section I, Section IV results passages. |
| Ethayarajh, Choi, Swayamdipta 2022, "Understanding Dataset Difficulty with V-Usable Information" | https://arxiv.org/abs/2110.08420 | `[partial]` Abstract, Sections 2.2–2.4, 3 (Definition 3.1 and after). |
| Blier & Ollivier 2018, "The Description Length of Deep Learning Models" | https://arxiv.org/abs/1802.07044 | `[partial]` Section 3.4 (prequential code), Definition 3, Table 1. |
| Halawi, Zhang, Yueh-Han, Steinhardt 2024, "Approaching Human-Level Forecasting with Language Models" | https://arxiv.org/abs/2402.18563 | Sections 1–8 in full; Appendix A.2, D (retrieval step), E.2 passages. Other appendices not read. |
| Karger et al. 2024, "ForecastBench" (ICLR 2025) | https://arxiv.org/abs/2409.19839 | Sections 1–6 in full. Appendices not read. |
| Zou et al. 2022, "Forecasting Future World Events with Neural Networks" (Autocast) | https://arxiv.org/abs/2206.15474 | Sections 1–4.1 in full; Section 5 (IntervalQA) passages. Supplementary not read. |
| Paleka, Goel, Geiping, Tramèr 2025, "Pitfalls in Evaluating Language Model Forecasters" | https://arxiv.org/abs/2506.00723 | `[partial]` Abstract, Section 1 in full, Section 2.1 passage, closing recommendation passage. |
| Yang et al. 2025, "LLM-as-a-Prophet … Prophet Arena" | https://arxiv.org/abs/2510.17638 | `[partial]` Abstract, Section 1, parts of Section 2; Appendix B.4 `[snippet]`. |
| Schoenegger et al. 2024, "Wisdom of the Silicon Crowd" | https://arxiv.org/abs/2402.19379 | `[partial]` Abstract, hypotheses, Section 2 methods, Section 3 main results passages. |
| Jang et al. 2022, "TemporalWiki" | https://arxiv.org/abs/2204.14211 | `[partial]` Abstract, Sections 1–3, 5.3 opening. |
| Liška et al. 2022, "StreamingQA" | https://arxiv.org/abs/2205.11388 | `[partial]` Abstract, Sections 1–2.2. |
| Lazaridou et al. 2021, "Mind the Gap: Assessing Temporal Generalization in Neural Language Models" | https://arxiv.org/abs/2102.01951 | `[partial]` Abstract, Section 1, Section 2.2–2.3, Section 3.1 passages. |
| Panickssery, Bowman, Feng 2024, "LLM Evaluators Recognize and Favor Their Own Generations" | https://arxiv.org/abs/2404.13076 | `[partial]` Abstract, Sections 1–2. |
| Wang et al. 2023, "Large Language Models are not Fair Evaluators" | https://arxiv.org/abs/2305.17926 | `[partial]` Abstract, Section 2 (conflict rate). |
| Zheng et al. 2023, "Judging LLM-as-a-Judge with MT-Bench and Chatbot Arena" | https://arxiv.org/abs/2306.05685 | `[partial]` Section 3.3 (limitations of LLM judges), Section 3.4 passages. |
| Atil et al. 2024, "Non-Determinism of 'Deterministic' LLM Settings" | https://arxiv.org/abs/2408.04667 | `[partial]` Abstract, Section 1, setup passage. |
| Chauvin et al. 2025, "Log Probability Tracking of LLM APIs" | https://arxiv.org/abs/2512.03816 | `[partial]` Abstract, Section 1; one background passage `[snippet]`. |
| Anthropic, "Create a Message" API reference | https://platform.claude.com/docs/en/api/messages/create | Whole page searched (151 KB markdown); body-parameter list read. |
| Anthropic, glossary ("Temperature") | https://platform.claude.com/docs/en/about-claude/glossary | Entry read in full. |
| Anthropic, "Migrating to API version 2026-10-21" | https://platform.claude.com/docs/en/api/migration-2026-10-21 | Section "Sampling parameters are removed" read in full. |
| Anthropic, "Model deprecations" | https://platform.claude.com/docs/en/about-claude/model-deprecations | Overview and "API parameter deprecations" read. |
| Anthropic, "Model IDs and versioning" | https://platform.claude.com/docs/en/about-claude/models/model-ids-and-versions | Read through "Dateless IDs are pinned snapshots". |
| Anthropic, "Models overview" | https://platform.claude.com/docs/en/about-claude/models/overview | Pricing and cutoff rows. |
| OpenAI, OpenAPI specification (`openai/openai-openapi`, `openapi.yaml`, v2.3.0, last commit 2026-11-30) | https://github.com/openai/openai-openapi | Searched for `logprobs`, `top_logprobs`, `seed`, `system_fingerprint`, `echo`; those entries read. |
| OpenAI, Chat Completions reference | https://developers.openai.com/api/reference/resources/chat | `system_fingerprint` entry read (page text extracted). |
| OpenAI, "Advanced usage" guide | https://developers.openai.com/api/docs/guides/advanced-usage | "Reproducible outputs" and "Token log probabilities" read in full. |
| OpenAI, "Text generation" guide | https://developers.openai.com/api/docs/guides/text | Snapshot-pinning passage. |
| OpenAI, "Deprecations" | https://developers.openai.com/api/docs/deprecations | Rows for `gpt-3.5-turbo-instruct`, `davinci-002`, `babbage-002`. |
| OpenAI cookbook, "Using logprobs" and "Reproducible outputs with the seed parameter" | https://github.com/openai/openai-cookbook/tree/main/examples | Markdown cells read. |
| llama.cpp, server README, perplexity README, build guide | https://github.com/ggml-org/llama.cpp (`tools/server/README.md`, `tools/perplexity/README.md`, `docs/build.md`) | Entries for `n_probs`, `seed`, `cache_prompt`, `post_sampling_probs`; perplexity README opening; "Metal Build". |
| Hugging Face transformers, "Perplexity of fixed-length models" | https://github.com/huggingface/transformers/blob/main/docs/source/en/perplexity.md | Read in full. |
| MLX LM README | https://github.com/ml-explore/mlx-lm | Opening only. |

## Part I

### 1. A body of text as a predictor through a language model

**1.1 The equivalence (Delétang et al.).** A language model that assigns probability to the next
token is, with arithmetic coding, a lossless compressor, and the compressed length of a text is
its log-loss. In the paper's words: "the expected message length in bits of an optimal entropy
encoder is equal to the negative log2-likelihood of the statistical model" (Section 1,
https://arxiv.org/abs/2309.10668). With infinite precision "the arithmetic code has length
−⌈log ρ(x1:n)⌉ + 1 bits, whereas the optimal code length is − log ρ(x1:n) bits" (Section 2).
And: "minimizing the log-loss is equivalent to minimizing the compression rate of that model
used as a lossless compressor with arithmetic coding" (Section 2). The converse construction is
also given: any compressor c defines a predictor by ρ(x_i | x_<i) = 2^(ℓc(x_<i) − ℓc(x_<i x_i))
(Section 2, "Compression-Based Sequence Prediction").

*What is computed, on what.* Raw compression rate = compressed size / raw size, on 1 GB each of
enwik9, ImageNet patches and LibriSpeech, chunked into 2048-byte sequences; models were
Transformers trained on enwik8, Llama 2 (7B) and Chinchilla 1B/7B/70B (Section 3, Table 1).
Chinchilla 70B reaches 8.3% on enwik9 against gzip's 32.3% unchunked (Table 1).

*The role of context.* The paper's setting is "offline compression … performed in-context, with
a fixed set of model parameters" (Section 1). Its Section 3.5 shows the rate falling as more of
the sequence is in the window: "most compression rates decrease quickly with increasing sequence
length, indicating that the models learn some data statistics in-context, without any
gradient-based training". The paper does not use the phrase "side information" and does not run
an experiment in which one document is placed in context to shorten the code of a different
document; its in-context experiment is within one 2048-byte sequence. `[mine]`

*Stated limits.* Context length: "Transformers can only compress a few kilobytes … while
requiring a lot of compute" (Section 1). Model size: counting parameters in the code length,
"a foundation model can only achieve non-trivial (adjusted) compression rates when evaluated on
datasets in the order of TBs (or more)" (Section 3.3). Training-set overlap: "it is still
possible (but unlikely) that some images or audio samples were encoded into text on some
websites" (Section 3.2). Tokenisation changes the number: larger vocabularies helped small
models and hurt larger ones (Section 3.6, Table 2).

**1.2 Memorisation moves the number (LLMZip).** With LLaMA-7B and arithmetic coding, the
measured rate was 0.7101 bits/character on 1 MB of text8 and 0.8426 on 100 KB of a book released
on 25 May 2023 (Section I, https://arxiv.org/abs/2306.04050). The authors' reading: "Since the
text8 dataset is derived from Wikipedia, it is likely that our results for the text8 dataset are
optimistic" (Section IV). The same model gives a lower code length to text it was probably
trained on.

**1.3 The classical version (Cilibrasi & Vitányi).** NCD(x, y) = (C(xy) − min{C(x), C(y)}) /
max{C(x), C(y)}, where C is the compressed size under a real compressor and xy is the
concatenation (eq. 3.1, https://arxiv.org/abs/cs/0312044). Its reading as a conditional: "the
distance NCD(x, y) between x and y is the improvement due to compressing y using x as previously
compressed 'data base,' and compressing y from scratch" (Section 3.2), and "the NCD between x
and y is 1 minus the ratio of the information x about y and the information in y" (Section 3.2),
with the information defined as C(y) − C(y|x). It is a metric only for a "normal" compressor
(idempotency C(xx) = C(x), monotonicity, symmetry C(xy) = C(yx), distributivity; Definition 3.2),
each up to an O(log n) term.

*Known artefacts in the source itself.* (a) Symmetry fails for stream compressors: "the initial
file x may have regularities to which the compressor adapts; after crossing the border to y it
must unlearn those regularities" (Section 3.1). (b) Window: the language experiment used gzip
only on "text sequences of sizes not exceeding the length of the sliding window gzip uses (32
kilobytes)" (Section 5.2). (c) Values above 1 occur: "in our experiments gzip and bzip2 achieved
NCD's above 1" (Section 3). (d) Style over content: Russian novels in the original clustered by
author; in English translation "the clustering is now partially based on the translator. It
appears that the translator superimposes his characteristics on the texts, partially suppressing
the characteristics of the original authors" (Section 5.3). (e) It measures similarity, not
truth: "the normalized information distance represents similarity according to the dominating
shared feature between the two objects being compared" (Section 1).

*A later use and its limits.* Jiang et al. classify text by gzip-NCD plus k-nearest-neighbour
and give the intuition "C(x1x2) − C(x1) can be interpreted as how many bytes we can save to
encode x2 if we know x1" (Section 1, https://arxiv.org/abs/2212.09410). They name two drawbacks
of the direct conditional form C(d_c d_u) − C(d_c): the compressor's limited window means it
"cannot take full advantage of those samples", and "compressing d_c d_u can be really slow"
`[partial]`.

**1.4 "How much does context x reduce the code length of target y" as a named quantity.**
- Pointwise V-information (Ethayarajh et al.): "PVI(x → y) = − log2 g[∅] (y) + log2 g′[x] (y)"
  (Definition 3.1, https://arxiv.org/abs/2110.08420), i.e. "the difference in the
  log-probability these models place on the gold label" with and without the input. In that
  paper g and g′ are two separately fine-tuned models and y is a class label, not a document.
  PVI "can be negative" and depends on the model family: the same instance can have a different
  PVI under a different V or a different dataset distribution (Section 3). `[partial]`
- PMI between a text and its source documents with one pretrained model: PMI(S; D) = MLL(S|D) −
  MLL(S|∅), where MLL is the mean per-token log-likelihood of S (attributed to Tam et al. 2022
  in Manevich et al., EMNLP Findings 2023) `[snippet]`. The same form, log P(r|d,h) − log P(r|h),
  is used as a faithfulness score for dialogue responses, computed with BLOOM or GPT-2 (Nandwani
  et al., EMNLP 2023) `[snippet]`. Both normalise by length (mean over tokens). I did not read
  either paper.
- Stated exactly `[mine]`: for a causal language model p, target tokens y_1..y_T and context x,
  L(y|x) = −Σ_t log2 p(y_t | x, y_<t) bits; L(y) the same with x absent; the difference
  L(y) − L(y|x) is the pointwise mutual information estimate under p, and (L(y) − L(y|x)) / L(y)
  is 1 − NCD-style ratio from 1.3 with C replaced by L. This arrangement is mine; no source I
  read runs it on document pairs with a large language model.

**1.5 Artefacts, collected from the sources above.**
- Length: perplexity is a per-token average and longer documents shift it ("Some months have
  longer documents, which lead to higher perplexity", Lazaridou et al., Section 2.2,
  https://arxiv.org/abs/2102.01951). A total in bits grows with length; a mean hides it.
- Style and authorship: 1.3(d).
- Verbatim overlap: idempotency C(xx) = C(x) is a required property (Definition 3.2), so a
  target copied from the context costs almost nothing. `[mine]` as applied to language models;
  Delétang et al.'s in-context curve (Section 3.5) is the corresponding observation.
- Memorisation by the scoring model: 1.2.
- Tokeniser and implementation: "perplexity is **not** directly comparable between models,
  especially if they use different tokenizers" and "llama.cpp numbers are **not** directly
  comparable to those of other projects" (llama.cpp perplexity README,
  https://github.com/ggml-org/llama.cpp/blob/master/tools/perplexity/README.md).
- Where the difference sits: Lazaridou et al. found the degradation concentrated on proper nouns
  and numbers, and TemporalWiki measures perplexity "on proper noun tokens determined by a
  Part-of-Speech (POS) tagger" (Section 5.3, https://arxiv.org/abs/2204.14211) for that reason.

Per item: **unit supplies** a context text (and the target must be fixed by someone else);
**hidden** is the target text, hidden only in the sense that it is not in the context and, if
the scoring model was trained before it existed, not in the weights; **number** is bits (or bits
per token/character), optionally as a difference or ratio; **cost** is one forward pass over
context + target per score, on a model that exposes probabilities for supplied text; **failure**
as listed.

### 2. Do current APIs expose what that needs

**Anthropic Messages API.** The "Create a Message" reference, searched in full, contains no
occurrence of "logprob", "log prob" or "likelihood", and no `seed` parameter
(https://platform.claude.com/docs/en/api/messages/create, fetched 2026-11-30). Its body
parameters are `max_tokens`, `messages`, `model`, `cache_control`, `container`, `diagnostics`,
`inference_geo`, `metadata`, `output_config`, `service_tier`, `speed`, `stop_sequences`,
`stream`, `system`, `thinking`, `tool_choice`, `tools`. Absence from the reference is what I
confirmed; I found no vendor sentence that says "log-probabilities are not returned".

**OpenAI.**
- Chat Completions `logprobs`: "Whether to return log probabilities of the output tokens or not.
  If true, returns the log probabilities of each output token returned in the `content` of
  `message`" (openapi.yaml, `CreateChatCompletionRequest`,
  https://github.com/openai/openai-openapi, fetched 2026-11-30). `top_logprobs`: "An integer
  between 0 and 20 specifying the maximum number of most likely tokens to return at each token
  position". The guide: "provides the log probabilities of each output token, and a limited
  number of the most likely tokens at each token position"
  (https://developers.openai.com/api/docs/guides/advanced-usage).
- These are probabilities of tokens the model generated, not of a text the caller supplies.
  `[mine]` The legacy Completions endpoint has `echo` ("Echo back the prompt in addition to the
  completion") and `logprobs` (0–5) in the specification; whether the two together return
  log-probabilities for the supplied prompt is `[unconfirmed]` from the pages I read.
- Which models: the specification lists `gpt-3.5-turbo-instruct`, `davinci-002`, `babbage-002`
  as the Completions models. The deprecations page lists all three in a row reading "Sep 28,
  2026 … gpt-5.6-terra … Sep 26, 2025", which I read as shutdown on 28 September 2026 announced
  26 September 2025 (https://developers.openai.com/api/docs/deprecations); the column order is
  my reading of extracted text. Per-model support for `logprobs` in Chat Completions (in
  particular for reasoning models) is `[unconfirmed]`: the specification says "Parameter support
  can differ depending on the model … particularly for newer reasoning models" and points to the
  reasoning guide, in whose extracted text I found no list.
- A third-party measurement: "we found that 23% of reachable endpoints on OpenRouter … return
  logprobs when requested" (Chauvin et al., Section 1, https://arxiv.org/abs/2512.03816).

**Open-weight models run locally (Apple silicon).**
- Hugging Face transformers: "we can simply pass the `input_ids` as the `labels` to our model,
  and the average negative log-likelihood for each token is returned as the loss"; targets can
  be masked with `-100` "so that they are ignored", which is how a context prefix is excluded
  from the score (https://github.com/huggingface/transformers/blob/main/docs/source/en/perplexity.md).
  The page warns that chunking without overlap "will typically yield a higher (worse) PPL
  because the model will have less context".
- llama.cpp: a `perplexity` tool "can be used to calculate the so-called perplexity value of a
  language model over a given text corpus" (perplexity README). The server's `n_probs`: "the
  response also contains the probabilities of top N tokens for each generated token" (server
  README), again for generated tokens. Apple GPU: "On MacOS, Metal is enabled by default. Using
  Metal makes the computation run on the GPU" (docs/build.md).
- MLX LM is "a Python package for generating text and fine-tuning large language models on Apple
  silicon with MLX" (README). Whether it documents a log-likelihood scoring call is
  `[unconfirmed]`; the PyTorch MPS notes page I could not fetch as text `[unconfirmed]`.
- This machine reports "Apple M4" with 24 GB of memory (local `sysctl`); `llama-cli`,
  `llama-server` and `ollama` are not on the path; the repository's toolbox lists `torch` and
  `transformers` environments. No model was run for this note; I have no measured throughput.

**Cost.** Hosted, for scale only: the Anthropic models page lists $8/$40, $4/$20 and $2/$10 per
million input/output tokens for the three larger current models, "Batch API requests are 50%
off" (https://platform.claude.com/docs/en/about-claude/models/overview). Local scoring costs
compute time only; Delétang et al. call Transformer compression "(already very long) running
time" (Section 3.1).

### 3. Language models making explicit forecasts that are scored

**3.1 Autocast (Zou et al. 2022).** *Questions:* 6,707 from Metaculus, Good Judgment Open and
CSET Foretell, "either true/false, multiple-choice, or involve forecasting a numerical quantity
or date" (Section 3, https://arxiv.org/abs/2206.15474), each with start and close dates, the
crowd's time-series of forecasts, and the resolution. *Hiding the answer:* the questions are
about past events, so "ML models could answer them simply by memorizing what happened"; the
remedy is a dated news corpus so that "a model can be exposed only to news from before the
outcomes being forecast" (Section 1), and a train/test split by date, with the caveat "if a
model is pre-trained on data from after mid-2021, this will also not simulate forecasting
faithfully" (Section 3). *Number:* accuracy for T/F and multiple choice; for numerical answers a
separate dataset and "RMS Calibration Error" over confidence intervals (Section 5). *Result:*
best model 65.4% on T/F against the crowd's 92.4% (Table 2). *Cost/scale:* news corpus "more
than 200GB".

**3.2 Halawi et al. 2024.** *Questions:* binary, from five platforms, each with "a background
description, resolution criterion, and 3 timestamps: a begin date … a close date … and
(eventually) a resolve date" (Section 3.1, https://arxiv.org/abs/2402.18563); 5,516 after
curation, 914 in test. *Hiding the answer:* (i) model cutoff: "every question in the test set is
from June 1, 2023 or later, after the training cut-off of our base LMs" (Table 2 caption; the
body of Section 3.1 prints "June 1, 2024" once, which conflicts with the abstract, Section 1
and the caption); (ii) dated retrieval: they "query a historical news corpus to retrieve
articles between the question begin date and a specified retrieval date" (Section 3.2), keep a
whitelist of sites with timestamps and "discard it if the date is not available or outside the
retrieval range" (Appendix D); (iii) retrieval dates are set from begin and close dates, not the
resolve date, because otherwise "this would leak information, since the retrieval date would now
depend on the resolve date" (Section 3.2); (iv) a 20-question probe found "no evidence that the
post-training phase leaks further information" (Appendix A.2). *Number:* "the Brier score …
defined as (f − o)², where f ∈ [0, 1] is the probabilistic forecast and o ∈ {0, 1} is the
outcome"; "an (unskilled) forecast of .5 attains a Brier score of .25" (Section 3.2). Their
standard errors assume independence, "so this likely underestimates the true error". *Results:*
without retrieval "Most models' scores are around or worse than random guessing (.25)" (Section
3.4); the full system .179 against the crowd's .149 (Section 6.1). *Calibration:* base models
"are less calibrated" zero-shot; the system is "naturally well calibrated", RMS calibration
error .42 against the crowd's .38 as printed (Section 6.1). *What fails:* hedging — the system
"rarely outputs low probabilities", and "We hypothesize that this stems from our model's
tendency to hedge predictions due to its safety training" (Section 6.2); it trails the crowd
most when the crowd is confident and at later dates. *Cost:* relevance filtering on title and
first 250 words is used because full reading "is costly in run-time and budget", "saving 70%
cost" (Section 4.1); each forecast is an ensemble of six model calls after retrieval and
summarisation (Section 4.3).

**3.3 ForecastBench (Karger et al.).** *Hiding the answer by construction:* it "is comprised
solely of questions about future events that have no known answer at the time of submission"
(Abstract, https://arxiv.org/abs/2409.19839). Its stated reasons against backtests: "knowledge
cut-offs are usually estimated using the time range of pre-training data. Such estimates may not
be accurate, and post-training may inject further post-cutoff knowledge into the model" (Section
1). *Questions:* from prediction markets and from datasets through "a fixed question template"
(Section 3.1.1), e.g. whether a series will rise by the resolution date; 1,000 released every
two weeks, half of them Boolean combinations of two questions; dataset questions asked at eight
horizons from 7 days to 10 years (Section 3.2). Teams get the set "24 hours before the due date"
so that there is "less time to be able to game the system". *When it resolves:* market questions
at platform resolution, and "Until then, we evaluate performance by calculating the squared
distance between the forecasted value and the platform's crowd forecast" (Section 3.3); dataset
questions at each horizon. *Number:* Brier. *Results:* superforecasters 0.096, public 0.121, top
model 0.122 on the 200-question human subset (Section 5.2, Table 2); "Access to recent topical
news related to the questions did not improve performance"; "LLMs are significantly worse at
combination questions". *Cost:* the 1,000-question cap exists so "costs for testing LLMs on the
benchmark are capped"; superforecasters "are expensive" (footnote 5).

**3.4 What goes wrong in such evaluations (Paleka et al. 2025).** `[partial]` "The gold standard
for evaluating a forecaster involves running it on unresolved questions, waiting until the
questions resolve, and then scoring the predictions. However, this approach is impractical for
rapid model evaluation" (Section 1, https://arxiv.org/abs/2506.00723). Named problems with
backtests: *logical leakage* (a question that has already been graded constrains its own answer;
"at least 3.8%" of Halawi et al.'s set are such early-resolving questions, Section 2.1);
*unreliable date-restricted retrieval* ("date metadata on documents is often inaccurate", and
"the retrieval model itself has typically been trained on future data"); *cutoffs* ("more of a
guideline than a guarantee"); *piggybacking* on human forecasts present in training data or
retrieval; *gaming through betting* — committing to one outcome of a shared latent event "has a
much higher chance of topping the benchmark than a calibrated strategy"; and metrics: "Brier
scores over-emphasize performance on questions with" (sentence truncated in what I read).

Per item: **unit supplies** a probability (and optionally a rationale) for a stated question;
**hidden** is an outcome fixed after the forecast (ForecastBench) or after the model's training
and the retrieval date (backtests); **number** is a Brier score per question, averaged;
**cost** is retrieval plus several model calls per question, and waiting time until resolution;
**failure** is leakage, hedging toward the middle, poor joint probabilities, and
winner-selection rewarding correlated bets.

### 4. Predicting the next item in a stream from the same source

- **Time-stratified language modelling (Lazaridou et al. 2021).** *Unit:* a model trained on a
  corpus up to a date. *Predicted:* the text of later documents from the same sources (WMT news,
  arXiv abstracts): "we evaluate LMs trained on the past based on their ability to predict future
  articles that are published after the time period of their training data" (Section 2.2,
  https://arxiv.org/abs/2102.01951). *Number:* perplexity, reported relative to a control model
  trained on the test period, because absolute perplexity over time "is an unreliable measure".
  *Resolves:* when the later documents exist. *Finding:* models "perform worse in the realistic
  setup of predicting future utterances from beyond their training period, and … model
  performance becomes increasingly worse with time" (Abstract). They add that evaluating on
  future data "circumvents test data contamination" (Section 1). `[partial]`
- **TemporalWiki (Jang et al. 2022).** *Unit:* a language model updated monthly. *Supplied to
  it:* TWIKI-DIFFSETS, the changed text between "consecutive English Wikipedia snapshots".
  *Predicted:* TWIKI-PROBES, Wikidata facts labelled UNCHANGED or CHANGED between the two
  snapshots, "without any human annotation" (Section 1, https://arxiv.org/abs/2204.14211).
  *Number:* perplexity (on proper-noun tokens for the intrinsic evaluation). *Resolves:*
  monthly, with each snapshot. The paper cautions "not all Wikipedia/Wikidata updates equate to
  actual updates of world knowledge" (Section 3). The probes are aligned to the diff text, so the
  model is tested on what it was just given, not on what comes next. `[mine]` `[partial]`
- **StreamingQA (Liška et al. 2022).** *Unit:* a question-answering model with a growing article
  store. *Supplied:* each question has "a question date (when the question could have been
  asked) and a knowledge date (when an article that answers this question was published)"
  (Section 2, https://arxiv.org/abs/2205.11388); questions in a quarter "are to be answered from
  articles published up to and including that quarter". *Number:* answer F1/exact match
  `[partial]`. The answer is already in the store at question time; this measures adaptation and
  forgetting, not prediction of a later item. `[mine]`
- **Prequential (online) coding (Dawid 1984, as used by Blier & Ollivier 2018).** "a model with
  default values is used to encode the first few data; then the model is trained on these few
  encoded data; this partially trained model is used to encode the next data; then the model is
  retrained on all data encoded so far; and so on" (Section 3.4,
  https://arxiv.org/abs/1802.07044). The total code length is the sum of each block's log-loss
  under the model fitted to the earlier blocks (Definition 3). *Unit:* a learner plus a stream.
  *Predicted:* each next block. *Resolves:* when the next block arrives. *Number:* bits.
  Delétang et al. note it "requires training the model online both during encoding and decoding
  (which is very costly for our models)" (Section 3.2).
- A forecasting variant that generates its questions from the same day's news exists (Dai et al.
  2024, "Are LLMs Prescient? A Continuous Evaluation using Daily News as the Oracle",
  https://arxiv.org/abs/2411.08324); downloaded, not read; its related-work passage `[snippet]`
  says perplexity-based temporal metrics "cannot be applied to closed-source models lacking
  accessible logits".

### 5. Two or more language-model agents scored on the same hidden item by an external outcome; and the alternative, a model as judge

**5.1 External outcome.**
- **Schoenegger et al. 2024.** Twelve models each answered the same 31 binary questions "asked in
  real time to a public forecasting tournament that ran from October 2023 to January 2024" with
  925 human forecasters (Section 2, https://arxiv.org/abs/2402.19379). No model sees or judges
  another; each is scored against the resolution, and the models' median is compared with the
  human median. *Number:* Brier; "the LLM crowd's mean Brier score of M=0.20 (SD=0.12) and that
  of the human crowd, M=0.19 (SD=0.19), t(60) = 0.19, p = 0.850" (Section 3). *Failure:* "an
  acquiescence effect, with mean model predictions being significantly above 50%, despite an
  almost even split of positive and negative resolutions" (Abstract); models were queried
  through web interfaces "thus using default parameters (e.g., temperature)" (Section 2.1).
  ForecastBench's comment on this study: "a small number of questions, limiting the study's
  statistical power" (Section 1.1). `[partial]`
- **ForecastBench** (3.3) is the same arrangement at larger scale: many models, one question set,
  each scored against the outcome, on a public leaderboard.
- **Prophet Arena (Yang et al. 2025).** Models forecast live prediction-market events from an
  identical supplied context ("Providing identical contexts isolates differences in models
  reasoning and calibration rather than their retrieval capabilities", Section 2,
  https://arxiv.org/abs/2510.17638) and are scored by Brier score, calibration and simulated
  market return against the market's prices. The two scores can disagree: "There exist a binary
  prediction market with two forecaster A, B such that A has strictly higher market return than B
  but has strictly worse/higher Brier score" (Appendix B.4) `[snippet]`. The models trade against
  the human market's prices, not against each other. `[partial]`

**5.2 A model as judge: documented pathologies.**
- *Position.* "the quality ranking of candidate responses can be easily hacked by simply altering
  their order of appearance in the context"; "Vicuna-13B could beat ChatGPT on 66 over 80 tested
  queries with ChatGPT as an evaluator" (Wang et al., Abstract,
  https://arxiv.org/abs/2305.17926). Their conflict rate (verdict changes when the two answers
  are swapped) was 46.3% for GPT-4 and 82.5% for ChatGPT in one of two settings (Section 2).
  Zheng et al.: "Position bias is when an LLM exhibits a propensity to favor certain positions
  over others" (Section 3.3, https://arxiv.org/abs/2306.05685); a few-shot prompt raised GPT-4's
  consistency "from 65.0% to 77.5%" but "high consistency may not imply high accuracy" and made
  calls "4× more expensive" (Section 3.4).
- *Verbosity.* "an LLM judge favors longer, verbose responses, even if they are not as clear,
  high-quality, or accurate" (Zheng et al., Section 3.3).
- *Self-preference.* "GPT-4 favors itself with a 10% higher win rate; Claude-v1 favors itself
  with a 25% higher win rate. However, they also favor other models and GPT-3.5 does not favor
  itself" (Zheng et al., Section 3.3; they call the data limited). Panickssery et al. define it
  as "an LLM evaluator scores its own outputs higher than others' while human annotators consider
  them of equal quality", report that "LLMs such as GPT-4 and Llama 2 have non-trivial accuracy
  at distinguishing themselves from other LLMs and humans", and "By finetuning LLMs, we discover
  a linear correlation between self-recognition capability and the strength of self-preference
  bias" (Abstract, https://arxiv.org/abs/2404.13076). Their measurements use the evaluator's
  output token probabilities and prompt twice with the options swapped "To account for the LLMs'
  ordering bias" (Section 2).
- *Shared errors.* When the judge solves the problem itself first, "in many cases LLM makes
  exactly the same mistake as the given answers" (Zheng et al., Section 3.4).

Per item (external outcome): **unit supplies** a probability; **hidden** is the outcome;
**number** Brier or return; **cost** one or more calls per agent per question plus the wait;
**failure** shared biases across models (acquiescence, hedging), small question counts.
Per item (model judge): **unit supplies** a text; **hidden** nothing; **number** a preference or
rating; **cost** one or two calls (two if orders are swapped); **failure** position, length,
self-preference, shared mistakes.

### 6. Determinism and repeatability

**Anthropic.**
- "Even with temperature set to 0, the results will not be fully deterministic, and identical
  inputs might produce different outputs across API calls. This applies both to Anthropic's
  first-party inference service and to inference through third-party cloud providers" (glossary,
  "Temperature", https://platform.claude.com/docs/en/about-claude/glossary).
- The sampling parameters are no longer settable on the current API version: "In `2026-10-21`, a
  request that sends `temperature`, `top_p`, or `top_k` returns a 400 error, even at the
  parameter's default value"; "a request samples with their defaults, including a `temperature`
  of 1.0"; and "Models that already accept only the defaults, such as Claude 4.7 and later
  models, sample as before. … a request that lowered `temperature` for more consistent output
  loses that effect. No other setting replaces it"
  (https://platform.claude.com/docs/en/api/migration-2026-10-21, "Sampling parameters are
  removed").
- No `seed` parameter in the Messages reference (searched; see Section 2).
- What is guaranteed is the model, not the output: "When you use a model ID in an API request,
  the underlying model remains constant for the lifetime of that ID"; "Anthropic does not update
  the weights or configuration of an existing model ID" (Model IDs and versioning). Lifetime is
  bounded: "For publicly released models, Anthropic gives at least 60 days' notice before
  retirement" and after retirement "requests to it fail" (Model deprecations).

**OpenAI.**
- "Chat Completions are non-deterministic by default (which means model outputs may differ from
  request to request)" (Advanced usage, "Reproducible outputs").
- `seed`: "our system will make a best effort to sample deterministically, such that repeated
  requests with the same `seed` and parameters should return the same result. Determinism is not
  guaranteed" (openapi.yaml). The specification marks `seed` as `deprecated: true` and "in Beta",
  and marks the `system_fingerprint` response field `deprecated: true`; the Chat Completions
  reference page shows "system_fingerprint : optional string Deprecated."
- `system_fingerprint`: "represents the backend configuration that the model runs with"; and
  "Sometimes, determinism may be impacted due to necessary changes OpenAI makes to model
  configurations on our end" (Advanced usage).
- Version pinning is recommended, not guaranteed to repeat outputs: "Pinning your production
  applications to specific model snapshots (like gpt-5.5-2026-04-23 for example) to ensure
  consistent behavior" (Text generation guide).

**Measured.** Atil et al. ran five models "configured to be deterministic" (temperature 0, top-p
1, fixed seed) ten times on eight tasks: "none of the LLMs consistently delivers repeatable
accuracy across all tasks, much less identical output strings", with "accuracy variations up to
15% across naturally occurring runs" (Abstract, https://arxiv.org/abs/2408.04667) `[partial]`.
Chauvin et al.: "LLM log probabilities (logprobs) are usually non-deterministic" on hosted APIs
(Abstract); the stated cause, requests being "affected by other requests in the batch" and
routed "to different GPUs", is `[snippet]`.

**Local.** llama.cpp: `seed` "Set the random number generator (RNG) seed"; and on prompt
caching, "the logits are **not** guaranteed to be bit-for-bit identical for different batch
sizes (prompt processing vs. token generation) enabling this option can cause nondeterministic
results" (server README). A log-likelihood of supplied text involves no sampling, so the only
variation is numerical. `[mine]` Whether repeated scoring runs on the Metal backend are
bit-identical is `[unconfirmed]`; I did not test it.

Per item: **guaranteed** — a pinned model ID maps to fixed weights for its lifetime (Anthropic);
**not guaranteed** — identical output for identical input (both vendors), any sampling control at
all on current Anthropic models, a seed's effect (OpenAI: best effort, deprecated).

## Part II. Beside his words

Each line is my setting-beside. `[mine]`

1. "I really love the idea being prediction of something else, something that is unbeknownst to
   either expression, and both expressions must predict the thing on their own terms. This makes
   each simulation gradable so to speak"
   - Beside it `[mine]`: the three ways the sources keep a thing unknown to the predictor: it
     has not happened yet (ForecastBench, "no known answer at the time of submission"); it
     happened after the model's training and after the retrieval date (Halawi et al.; Autocast);
     it is a later document from the same stream (Lazaridou et al., "predict future articles").
   - Beside it `[mine]`: the two kinds of number that come out: a Brier score on a stated
     probability (Section 3), and a code length in bits for a target text given a context
     (Section 1). The first needs the unit to state a probability for a posed question. The
     second needs nothing stated by the unit; a scoring model reads the unit's text and the
     target.
   - Beside it `[mine]`: Paleka et al.'s "logical leakage" — that an item is already gradable can
     itself tell the predictor something about the answer.
   - Beside it `[mine]`: with a folder produced by a human and a language-model session, "unknown
     to the expression" has two parts in these sources: not in the text supplied, and not in the
     weights of the model doing the predicting. Anthropic's models page lists "Training data
     cutoff: Jun 2026" for the current models; ForecastBench says such cutoffs "may not be
     accurate".

2. "Well this is where the human operator comes in I believe. That is the arbiter of
   determinism. There ought to be a 'thing' or goal the whole system is directed by, this being
   the form of direction meaning the standard of grading"
   - Beside it `[mine]`: in every scored system above, the item and its resolution rule are fixed
     outside the predictors: tournament question writers and "resolution criteria" (Halawi et
     al., Autocast), "a fixed question template" over an external dataset (ForecastBench), a
     Wikidata snapshot diff (TemporalWiki), the next block of the stream (prequential coding).
   - Beside it `[mine]`: the vendor statements on determinism: "Even with temperature set to 0,
     the results will not be fully deterministic" (Anthropic); "Determinism is not guaranteed"
     (OpenAI). What is fixed by the vendor is the model snapshot behind an ID.

3. "Just presume that there is a source of determinism that sits in a superposition in and
   outside the system. In via the new LLM sessions which introduce new expressions. Out in the
   sense that the system itself evolves naturally. In via a targeted type of product or something
   that the owner of the repo wants the repo to ultimately produce."
   - Beside it `[mine]`: the stream evaluations take their targets from the system's own later
     output (future articles of the same source; the next Wikipedia diff; the next data block),
     and the forecasting benchmarks take theirs from outside events. Both kinds appear in the
     sources; none of the sources I read combines them.

4. "importantly i want this to be treated like a markov process" / "a kernel where the two
   expressions meet and compete"
   - Beside it `[mine]`: a step computed by a hosted model call is, per the vendors, a random
     draw whose distribution depends on the input (and on a pinned model), not a function of the
     input. On the current Anthropic API version the draw is at temperature 1.0 with no setting
     to lower it. A Markov process in the usual sense needs only that the distribution of the
     next state depend on the present state; the vendor statements are compatible with that and
     not with the same input always giving the same output.
   - Beside it `[mine]`: a log-likelihood of fixed text under fixed local weights involves no
     sampling (llama.cpp and transformers scoring paths); llama.cpp still warns logits are "not
     guaranteed to be bit-for-bit identical for different batch sizes".

5. "there is only one type of expression. expressions don't impose their adjudication on other
   expressions."
   - Beside it `[mine]`: in Schoenegger et al., ForecastBench and Prophet Arena no predictor
     rates another; each is scored against the outcome. In the judge literature one model's
     output is rated by a model, with the measured effects in 5.2 (order, length,
     self-preference tied to self-recognition).
   - Beside it `[mine]`: a code-length score is computed by a scoring model that is neither
     unit. Panickssery et al. and Zheng et al. measured self-preference in rating and pairwise
     choice; I found no measurement of whether a model assigns systematically higher likelihood
     to targets when the context was written by the same model family. LLMZip's text8/new-book
     gap shows the scorer's own training history moving the number.

6. "What crosses between two carries no mark of where it came from and the receiver holds it as
   its own" (put to him from Levin; his reply "this is crucial. yes.")
   - Beside it `[mine]`: Cilibrasi & Vitányi's translator result — the compressor picked up who
     rendered the text over who authored it — and Panickssery et al.'s result that models
     identify their own generations with "non-trivial accuracy". Text carries marks of its
     producer that both a compressor and a language model detect without a label.

7. "Deep intuition is that the winner should maybe get a tag, or maybe be able to acquire certain
   constituent parts of the loser, idk. Maybe both/neither. Idk"
   - Beside it `[mine]`: Halawi et al.'s self-supervised step keeps "outputs that give a lower
     Brier score than the crowd's" and fine-tunes on them; their stated side-effect is "this can
     inadvertently cause overconfidence", for which they discard predictions more than 0.15 from
     the crowd. Paleka et al.: selecting whoever tops a board rewards "strategic gambling over
     accurate uncertainty estimation".
   - Beside it `[mine]`: under a code-length score, text copied from the target or from the
     other unit lowers the code length by the idempotency property (C(xx) = C(x)).

8. "the rule is that nothing moves without at least one change in tag configuration"
   - Beside it `[mine]`: prequential coding's unit of time is the arrival of the next block; the
     score for a block is fixed at the moment before the learner is updated on it.

## What the sources would support

`[mine]` throughout. A list, not a choice; each with what it needs and its known failure.

1. **Stated probabilities on externally resolved questions, Brier-scored** (Halawi et al.;
   ForecastBench; Schoenegger et al.). Needs: questions with explicit resolution criteria and a
   resolution source; each unit's session to emit a probability; a wait until resolution, or a
   backtest with dated retrieval. Works with any hosted model (no log-probabilities needed).
   Known failure: leakage through weights, retrieval dates and question selection; hedging and
   acquiescence; weak joint probabilities; winner-selection rewards correlated bets; small
   question counts give no separation (31 questions, p = 0.85).
2. **Templated questions over a time series or dataset** (ForecastBench's dataset questions).
   Needs: a maintained series and a template; horizons. Generates questions without a writer.
   Known failure: the paper reports news retrieval did not help and models trail humans; the
   questions are only as varied as the template.
3. **Code length of a held-out target text given the unit's text, under a fixed scoring model**
   (Delétang et al.'s equivalence; NCD; the PMI form). Needs: a model that returns
   log-probabilities for supplied text — on the vendor pages read, not the Anthropic Messages
   API, and not OpenAI Chat Completions for supplied (as opposed to generated) tokens; local
   open-weight models through transformers or llama.cpp do. Needs the target to fit in the
   context window with the unit's text. No session and no sampling at scoring time. Known
   failure: rewards length handling, shared style, and verbatim overlap; the scorer's training
   data shifts the number; scores are not comparable across tokenisers or implementations; it
   measures predictability of the target's wording, not correctness of a claim.
4. **Next item of the system's own stream as the target** (Lazaridou et al.; TemporalWiki;
   prequential coding). Needs: timestamps and a fixed rule for what counts as the next item;
   scoring before the unit is updated on it. Number: perplexity or bits (with 3), or a posed
   question about the item (with 1). Known failure: absolute perplexity is unreliable across
   periods and document lengths, so the sources report it relative to a control; in TemporalWiki
   the probes are aligned to the text just supplied.
5. **A language model as judge of the two** (Zheng et al.; Wang et al.; Panickssery et al.).
   Needs: nothing hidden. Known failure: verdicts flip with order (conflict rates 46%–82% in one
   setting), favour length, favour the judge's own family, and repeat the contestants' mistakes;
   mitigation by swapping order doubles the calls.
6. **Simulated market return against an external price** (Prophet Arena). Needs: an external
   price series. Known failure: return and Brier can rank two forecasters oppositely.

On repeatability across all six `[mine]`: arrangements 1, 2, 5 and 6 run through sampled hosted
calls, which the vendors state are not deterministic and, for current Anthropic models, not
adjustable; arrangement 3 (and 4 scored by 3) is a deterministic computation up to numerical
differences on a pinned local model.

## Looked for and not found

- An experiment in Delétang et al. that conditions on one document to compress another, or the
  phrase "side information" there: not in Sections 1–5.
- A published measurement of language-model code length of a target document given a context
  document, across document pairs, with a study of length/style/overlap artefacts: one search
  (eight query variants, one paper index) returned only the PMI-faithfulness uses in 1.4 and
  gzip-NCD uses. Not finding it in one index does not show it does not exist.
- NCD with a large language model in place of gzip as the compressor: same search, not found.
- Language-model agents betting against each other in a market made of language models, scored
  by real outcomes: not found; Prophet Arena scores models against a human market.
- "Consultancy"-style evaluations other than the debate papers covered earlier: not searched
  separately (brief said skip debate); nothing else surfaced.
- A vendor sentence stating outright that the Anthropic API does not return log-probabilities:
  not found; the parameter and field are simply absent from the reference.
- An OpenAI vendor list of which current chat models accept `logprobs`: not found in the pages
  fetched.
- Any vendor guarantee of identical output for identical input: not found for either vendor.
- Measured tokens-per-second for log-likelihood scoring on Apple silicon from a vendor page: not
  found; none measured here.

## Not read

- Appendices of Delétang et al. (A, C), Halawi et al. (most), ForecastBench (all), Autocast
  supplementary; proofs and most experiments in Cilibrasi & Vitányi; the bodies of TemporalWiki,
  StreamingQA, Mind the Gap, Panickssery et al., Wang et al., Zheng et al., Atil et al., Chauvin
  et al., Prophet Arena, Paleka et al. beyond the parts listed in the table.
- Dai et al. 2024 (Daily Oracle): downloaded, not read.
- Tam et al. 2022, Manevich et al. 2023, Nandwani et al. 2023 (PMI with language models): only
  search-tool passages seen.
- Xu et al. 2020, "A Theory of Usable Information under Computational Constraints": not read;
  known only through Ethayarajh et al.
- Dawid 1984 (prequential statistics): not read; known through Blier & Ollivier.
- He et al. 2025 on batch-level nondeterminism (cited inside Chauvin et al.): not read.
- OpenAI reasoning guide: fetched; the extracted text held no parameter-support list, so nothing
  is cited from it. OpenAI Responses API `logprobs` include option: seen in the specification,
  not read closely.
- PyTorch MPS and reproducibility notes: could not fetch as text.
- Anthropic pricing page proper, extended-thinking and structured-output pages: not read for
  this note.
- Vendor documentation for Amazon Bedrock, Google Cloud or Azure hosting of the same models: not
  checked; statements above are for the vendors' own APIs.
- No model was run and no number in this note was measured by me.

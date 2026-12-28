# 17-images: notes

Scope: 12,336 image files, 12,055 distinct (11,868 png, 187 jpg/jpeg; no heic, gif, webp, tiff).

## What holds Billy's words

- **Handwriting (1 image):** `7-background/…/WholePicture/Notebook.jpg`, one notebook page with a cone and a circle drawing. Record 00001. It is the only handwriting in scope.
- **Screenshots he took (typed):** Codex phone app drafts in the message box (00002, 00003, 00017), Gemini/agent-app desktop screenshots with a right-aligned user bubble (00006, 00009, 00010, 00011), and curated screen-recording frames with a peach user bubble (00012–00014, 00018–00020).
- **Pasted, not composed:** two user bubbles holding a web clip header and another AI's audit (00007, 00008).
- **Quoted by an AI:** two block quotes credited to his Gemini conversation (00015, 00016).
- **UNSURE:** Codex sidebar thread names (00004, 00005).

Speaker was told by position and colour: the message box, right-aligned bubbles, peach bubbles.

## Counts

20 records: typed 15, pasted 2, quoted-by-ai 2, handwritten 1. Machine entries left out: 0.
Checker: `{'missing': 19, 'vision': 1}`, no `no-such-file`, no `bad-record`. All 19 "missing" are text read by eye from images, which the script cannot open. 8 of them match a text copy word for word (`scripts/17-images_twins.py`).

Dates: 2026-12-18 to 2026-12-20. The notebook has no date.

## Looked at, nothing of Billy's

- The other 577 distinct images outside the recovery zips (587 in all, 10 gave records), all viewed on contact sheets (`scripts/17-images_sheets/`): AI-made figures, plates, app renders, PDF page pictures, data plots.
- The 11 jpg under `6-older/this-mac/developer/notes/cone-model/screenshots-20261108` and the unit-view screenshots: pictures of an AI-built model page.
- 3 `mcp-Claude_Browser-blob-*.jpg`: a data website with a cookie notice.
- `P8365-0.png`, `message-001-1.png`, `P3762-0.png`: same sidebar as 00004. `R13-0/1.png`: Finder windows. `R488-0.png`: an AI question card. `P5732-0.png`: 2x2 pixels.
- `IMG_6434/6435/6441.PNG`, 22 other witness images, 10 atlas evidence images, 4 contact sheets, `video-edges-1/3.jpg`: AI answers only.
- **Not recorded on purpose:** grey text in the message box of `implementation-13.jpg` ("OK LET'S GO THROUGH THE 20 OU…") and `main-5835.jpg` ("OK BUT WHAT ACCEPTS THE OBLIG…"). Grey with no send arrow looks like the app's suggested next message, and neither text is in any transcript. Likely AI-written.

## Not read

11,422 distinct screen-recording images inside the two Codex recovery zip families, by folder: `04-pixel-evidence` (frames, fine, supplemental, crops, witnesses), `05-sprint30-completion/late30`, `07-sprint30c/native-rate*`, `08-sprint30d`, `09-sprint30e`, `10-sprint30f/mosaics`, `11-sprint30g/mosaics`, `12-sprint30h`, `13-sprint30i`, `14-sprint30j` (`native-rate-S*`, `mosaics`, `archive-boundary-pairs`, `rejected-pairs`), `01-previous/fine30`.
These are frames of his phone showing Codex threads, so some do show his messages. A colour scan found the peach bubble colour in at most 570 of them (`scripts/17-images_peach.tsv`; error cards also count). The zips carry their own OCR text and `bubble-candidates.csv`; I did not compare them with the frames.

## Most important for "what is the Obelisk algorithm"

17-images-00001, 17-images-00012, 17-images-00015, 17-images-00016, 17-images-00013

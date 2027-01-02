# Missing material

The public share is the source. Anything not in that payload is listed here instead of being reconstructed and filed as original.

## Not in the share

1. **Sandbox files the assistant linked and could not attach to the share.**
   - `sandbox:/mnt/data/gauge_navier_stokes_sociophysics_session_transcript.md` (turn 5)
   - `sandbox:/mnt/data/session_verbatim_transcript.md` (turn 6)
   - `sandbox:/mnt/data/session_verbatim_transcript.pdf` (turn 7)
   The messages that announced those files are in the transcript. The file bytes are not. The verbatim transcript in this archive is rebuilt from the share, which contains the conversation those files were meant to copy.

2. **Redacted plugin bodies.** Many assistant nodes contain only: `The output of this plugin was redacted.` They cluster on the Deep Research turns (24, 27, 28, 29). The visible prose that followed a redaction, when the share includes it, is kept. The redacted body is not guessed.

3. **The public-data Deep Research report requested in turn 28.** The share records that the investigation started. It does not contain a finished report. `03_RESEARCH_PROGRAM/public_datasets.md` says so. It does not supply a dataset catalogue the chat never wrote.

4. **User-uploaded bytes.** There are none in the payload. The `@PDF` turn asks for a PDF of the transcript. It is not an uploaded document.

5. **Custom instructions.** One hidden user-context node says `Original custom instructions no longer available`. The instructions are not in the share.

6. **Hidden system prompt text.** Most system nodes on this branch have empty text. Whatever instructions ChatGPT used were not exported into those nodes.

7. **Images that were only search thumbnails inside `safe_urls` and were never the displayed asset.** The 30 images resolved inside message components were downloaded. The long `safe_urls` list is inside `original_export/share_6af80b5b.json` and is not a second image gallery.

## Present, and easy to mistake for missing

- Model thoughts and reasoning recaps are in `transcript_complete.md` and `transcript_structured.json`. They are not pasted again into the visible transcript, because they were not the rendered replies.
- Small hidden code nodes (tool-call JSON) are in the complete record and the raw share. Visible code is also copied into `00_PRIMARY_RECORD/code/`.
- Widget markup (`<box>`, `<AsyncImage>`, citation placeholders) is part of the stored assistant text and is left in place.

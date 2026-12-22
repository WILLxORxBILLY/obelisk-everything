# Source verification

What was verified for this archive:

- The public share endpoint returned a JSON document. It was saved unmodified.
- The parent chain from `current_node` visits every node in `mapping` exactly once.
- Each visible user message in the verbatim transcript matches the corresponding share node character for character.
- The 30 images listed in the component results were fetched and hashed. Their bytes are in `00_PRIMARY_RECORD/images_and_diagrams/`. They are illustrations the chat rendered, mostly search images. They are not scientific figures regenerated from data.
- Links in `papers_and_links.md` were extracted from message text. They were not all opened, and a DOI split by a parenthesis in the stored markup may be truncated. The raw message text is the authority if a link looks cut.

What was not verified:

- The assistant’s summaries of papers, preprints, and books. Several use 2025 and 2026 identifiers. Treat every bibliographic claim as “the conversation says,” until the PDF is read.
- Sandbox files. They are absent.
- Redacted plugin bodies. They are absent.
- That `safe_urls` are all real, relevant, or still online. That list is large and includes duplicates and tracking parameters. It lives only in the raw share.

A later reader who checks a paper and finds the transcript’s gloss wrong should add a note in a new file. Do not silently patch the transcript.

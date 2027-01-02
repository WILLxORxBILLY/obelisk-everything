# ISIT 2027 submission checklist

Target: EDAS, ISIT 2027, before 10 January 2027, 23:59 anywhere on Earth.
That date is the date specified for this package. Secondary listings agree
and point to https://2027.ieee-isit.org/submission-guidelines and
https://edas.info/N35752. The Information Theory Society news snippet in
search results states the same deadline. The official guidelines page was
not opened here (`itsoc.org` returned 403). Confirm the date, page limit,
and EDAS track on the official page before upload.

## Files in this folder

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| `parity-wyner-isit.tex` | 27004 | `00db3b3d7a90756a902ca65cbed67fcabca6d91acc9f985c1d86bde8a922219c` |
| `parity-wyner-isit.pdf` | 72407 | `2a0505ad2331796d2055dd359d874768fc07bd9b771dcc1790b314ce9e1541c4` |

Both are byte copies of the finished preprint. Nothing in the TeX was edited.

## Checked

- Document class is `\documentclass[conference]{IEEEtran}`.
- Author line is `Anonymous preprint`.
- The TeX file is pure ASCII: 0 bytes at or above 128.
- The bibliography is inline (`thebibliography`, 12 items). No external `.bib` is required.
- The PDF header is `%PDF-`. A page-object count on the PDF is 5.
- The source compile log, which is not included in this folder, records `Output written on parity-wyner-isit.xdv (5 pages, 50644 bytes)`.
- This folder contains no `.lean`, `.py`, `.log`, or `.out` file.

## Known source-log note

The finished compile log warns that `\IEEEPARstart` is locked out in conference mode (source line 35). Conference mode ignores the drop cap. The PDF was still written at 5 pages. The file was copied as-is.

## Not rechecked on this machine

`pdflatex` is not installed here, so this copy was not recompiled locally. The finished PDF and the source log are the compile evidence.

## Upload

- Upload the PDF for review. Keep the TeX as the source companion.
- Do not attach code, logs, or notebooks.
- Leave the author line anonymous unless the call says otherwise.

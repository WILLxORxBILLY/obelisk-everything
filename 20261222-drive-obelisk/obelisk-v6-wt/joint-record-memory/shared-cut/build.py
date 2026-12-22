"""Rebuild the PDF with Python 3, reportlab, pypdf and tectonic."""
from pathlib import Path
import io
import subprocess

from pypdf import PdfReader, PdfWriter
from reportlab.pdfgen import canvas
from reportlab.lib.colors import HexColor

root = Path(__file__).resolve().parent
work = root / "tmp" / "pdfs"
published = root / "output" / "pdf"
work.mkdir(parents=True, exist_ok=True)
published.mkdir(parents=True, exist_ok=True)
subprocess.run(["tectonic", "-o", str(work), str(root / "shared-cut.tex")], check=True)
reader = PdfReader(work / "shared-cut.pdf")
titles = ["Main theorem", "Marginal constraints", "Converse", "Construction",
          "Realizing the rate", "Explicit improvement", "Occupation bases", "Entropy inequality",
          "Marginal derivatives", "Clifford reversion", "Scalar optimization"]
assert len(reader.pages) == len(titles), "Review pagination before publishing"
out = PdfWriter()
out.add_metadata({"/Title":"A variational formula for joint Majorana memory",
                  "/Subject":"Entropy and Majorana correlations across a shared memory"})
for i, (page, section) in enumerate(zip(reader.pages, titles), 1):
    width, height = map(float, (page.mediabox.width, page.mediabox.height))
    buf = io.BytesIO()
    c = canvas.Canvas(buf, pagesize=(width, height), invariant=True)
    x0 = 65.52
    x1 = width - x0
    c.setLineWidth(.62)
    c.setStrokeColor(HexColor("#AFCCC6"))
    c.line(x0, height-49, x1, height-49)
    c.line(x0, 49, x1, 49)
    c.setFillColor(HexColor("#00695E"))
    c.setFont("Helvetica-Bold", 8.5)
    c.drawString(x0, height-39, "QUANTUM MEMORY    /    JOINT MAJORANA RECORDS")
    c.drawRightString(x1, height-39, section.upper())
    c.setFillColor(HexColor("#456379"))
    c.setFont("Helvetica", 8.5)
    c.drawString(x0, 33, "Research note     /     11 December 2026")
    c.setFont("Helvetica-Bold", 8.5)
    c.drawRightString(x1, 33, "%02d     /     %02d" % (i, len(titles)))
    c.showPage()
    c.save()
    page.merge_page(PdfReader(buf).pages[0])
    out.add_page(page)
    out.add_outline_item(section, i-1)
with (published/"shared-cut.pdf").open("wb") as stream:
    out.write(stream)

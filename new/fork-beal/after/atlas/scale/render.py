"""Render the generated figure in Chromium. Playwright is only needed for PNG."""
import argparse
from pathlib import Path
import xml.etree.ElementTree as ET

from playwright.sync_api import sync_playwright

HERE = Path(__file__).resolve().parent


def main(chromium, write):
    svg = (HERE/"width.svg").read_text()
    ET.fromstring(svg)
    with sync_playwright() as p:
        browser = p.chromium.launch(executable_path=chromium)
        page = browser.new_page(viewport={"width": 1580, "height": 950})
        page.set_content('<!DOCTYPE html><meta charset="utf-8"><body style="margin:0">' + svg)
        page.evaluate("document.fonts.ready")
        details = page.evaluate("""
          () => {
            const text = Array.from(document.querySelectorAll('svg text'));
            const box = node => node.getBoundingClientRect();
            const clip = text.filter(n => box(n).right>1540 || box(n).left<40 ||
                box(n).top<15 || box(n).bottom>942);
            const overlaps = [];
            for (let i=0; i<text.length; ++i) for (let j=0; j<i; ++j) {
              const a = box(text[i]), b = box(text[j]);
              if (a.left < b.right && b.left < a.right && a.top < b.bottom &&
                  b.top < a.bottom) overlaps.push([text[i].textContent, text[j].textContent]);
            }
            return {clip: clip.length, overlaps, text: text.length};
          }
        """)
        print(details)
        if details["clip"] or details["overlaps"]:
            raise RuntimeError("Figure labels require inspection")
        shot = page.screenshot()
        print("Chromium", browser.version)
        browser.close()
    path = HERE/"width.png"
    if write:
        path.write_bytes(shot)
    if path.read_bytes() != shot:
        raise RuntimeError("PNG differs from stored render. Check Chromium version and fonts.")
    print("PASS", path.name, len(shot), "bytes")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--chromium", default="/usr/bin/chromium")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    main(args.chromium, args.write)

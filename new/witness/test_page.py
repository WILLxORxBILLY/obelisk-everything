"""Offline Chromium sweep of both local histories at every stage."""
from pathlib import Path
import shutil
from playwright.sync_api import sync_playwright

page_path = Path(__file__).with_name("index.html").resolve()
dual = dict(zip("abcd", "badc"))
# Independent expectations in full coordinates, using strings for the XOR sets.
profiles = [("a", "b", "ab", "ab", "a", "b", "a", ""),
            ("a", "b", "abc", "ab", "a", "b", "ac", "c")]
labels = "abtpsuvz"
def bit(x, y):
    return str(sum(dual[s] in y for s in x) % 2)

def check(page, stage, outside):
    assert page.locator("#back").is_disabled() == (stage == 0)
    assert page.locator("#external").is_checked() == outside
    assert page.text_content("#counter") == f"Stage {stage+1} / 6"
    length = stage + 3
    match = "Probe d separates the cases" if outside else f"All {length**2} internal readings agree"
    assert page.text_content("#match") == match
    all_rows = []
    for i, full in enumerate(profiles):
        row_profiles = full[:length]
        column_profiles = row_profiles + (("d",) if outside else ())
        grid = page.locator(f"#grid{i}")
        assert grid.locator("tbody th").all_text_contents() == list(labels[:length])
        assert grid.locator("thead th").all_text_contents() == list("×" + labels[:length] + "d"*outside)
        values = [bit(x, y) for x in row_profiles for y in column_profiles]
        assert grid.locator("td").all_text_contents() == values
        all_rows.append(grid.locator("td:not(.extra)").all_text_contents())
        trace = ["a", "b", "+".join(full[6])][:1 + (stage >= 3) + (stage >= 4)]
        assert page.text_content(f"#track{i}") == " → ".join(trace)
        result = ("start = a" if stage == 0 else
                  f"{labels[length-1]} = {'+'.join(row_profiles[-1]) or '0'}")
        assert page.text_content(f"#result{i}") == result
    assert all_rows[0] == all_rows[1]
    assert page.evaluate("""document.documentElement.scrollWidth <= innerWidth &&
       [...document.querySelectorAll('td,th,button,table,.track,.case')].every(
         cell => cell.scrollWidth <= cell.clientWidth + 1)""")
    if stage == 5:
        assert ("0 in Case I and 1 in Case II" if outside else "all zeros") in page.inner_text("#verdict")

with sync_playwright() as pw:
    browser = pw.chromium.launch(executable_path=shutil.which("chromium"), args=["--no-sandbox"])
    for width in (360, 1120):
        page = browser.new_page(offline=True, viewport={"width":width,"height":1000})
        errors = []
        page.on("pageerror", lambda error: errors.append(str(error)))
        page.set_content(page_path.read_text(encoding="utf-8"))
        for stage in range(6):
            if stage:
                page.click("#next")
            check(page, stage, False)
            page.locator("#external").press("Space")
            check(page, stage, True)
            if stage < 5:
                page.uncheck("#external")
        for stage in reversed(range(5)):
            page.click("#back")
            check(page, stage, True)
        for stage in range(1,6):
            page.locator("#next").press("Enter")
            check(page, stage, True)
        page.click("#next")
        check(page, 0, False)
        assert not errors, errors
        print(width, "PASS. Six stages, both histories, all internal readings, optional outside probe, reverse steps, keyboard, restart and layout.")
        page.close()
    browser.close()

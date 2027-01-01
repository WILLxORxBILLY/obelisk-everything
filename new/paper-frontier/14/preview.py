"""Render the exact live controls as a portable print panel."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=shutil.which("chromium"),args=["--no-sandbox","--enable-unsafe-swiftshader"])
    f=b.new_page(viewport={"width":1380,"height":1030},device_scale_factor=1.5)
    f.set_content(Path('Atlas.html').read_text())
    f.wait_for_selector('body[data-ready]')
    f.select_option('#mode',index=3)
    f.wait_for_timeout(600)
    f.locator('main').screenshot(path='Assembly.png')
    f.locator('section').nth(1).screenshot(path='Bank.png')
    b.close()

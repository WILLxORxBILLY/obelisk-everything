"""Verify the full executable inventory and carrier theorem after the cold replay."""
import sys,subprocess as sp
from pathlib import Path
for rel in ['inventory.py','railproof/replay.py']:
    sp.run([sys.executable,'-B',rel],cwd=Path(__file__).resolve().parent,check=True)

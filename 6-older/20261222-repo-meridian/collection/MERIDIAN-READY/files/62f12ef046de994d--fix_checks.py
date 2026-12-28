from pathlib import Path
p=Path('/project/extended_checks.py')
s=p.read_text().replace('literal = json.dumps(text,ensure_ascii=False)', "literal = json.dumps(text,ensure_ascii=False).replace(chr(127), r'\u007f')")
p.write_text(s)

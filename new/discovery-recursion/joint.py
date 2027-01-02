from guard import check
import sys
from pathlib import Path
if __name__=='__main__':
    ordinal,*panel=map(int,Path(sys.argv[1]).read_text().split())
    assert len(panel)==8
    check(panel)

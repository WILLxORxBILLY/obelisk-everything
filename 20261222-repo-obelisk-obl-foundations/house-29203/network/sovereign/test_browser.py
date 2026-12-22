"""Exercise the actual UI with disposable private heads."""
import tempfile,threading,subprocess
from pathlib import Path
import server
from . import web,runtime
with tempfile.TemporaryDirectory()as tmp,server.ThreadingHTTPServer((server.HOST,0),server.API)as srv:
 server.PORT=srv.server_port
 web.call=lambda a:runtime.call(a,Path(tmp))
 threading.Thread(target=srv.serve_forever,daemon=True).start()
 try:subprocess.run(['node',str(runtime.D/'expression.cjs'),f'http://{server.HOST}:{server.PORT}'],check=True,timeout=80)
 finally:srv.shutdown()

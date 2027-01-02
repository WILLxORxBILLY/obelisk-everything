"""Receive only. Attach ground and UART TX to adapter RX. Never attach adapter TX or power."""
import os,sys,time,termios,select,tty
from pathlib import Path
from record import inspect

def acquire(path,dest,timeout=360,hook=None):
    fd=os.open(path,os.O_RDONLY|os.O_NOCTTY|os.O_NONBLOCK)
    original=termios.tcgetattr(fd)
    end=time.monotonic()+timeout
    try:
        tty.setraw(fd)
        attr=termios.tcgetattr(fd)
        attr[4]=attr[5]=termios.B2400
        termios.tcsetattr(fd,termios.TCSANOW,attr)
        with open(dest,'xb') as f:
            if hook:hook()
            data=bytearray()
            while time.monotonic()<end:
                if not select.select([fd],[],[],.25)[0]:continue
                b=os.read(fd,1)
                if not b:raise EOFError('UART disconnected')
                f.write(b);data+=b
                if b==b'\n':
                    f.flush()
                    lines=data.decode('ascii').splitlines()
                    last=lines[-1]
                    if last.startswith(('F','X','S')):
                        return inspect(lines)
            raise TimeoutError('no terminal status, raw bytes preserved')
    finally:
        termios.tcsetattr(fd,termios.TCSANOW,original)
        os.close(fd)
def test():
    import tempfile,pty
    master,slave=pty.openpty()
    try:
        with tempfile.TemporaryDirectory() as d:
            raw=Path('simulated.uart').read_bytes()
            file=Path(d,'test.log')
            result=acquire(os.ttyname(slave),file,3,lambda:os.write(master,raw))
            assert result['commissioned'] and result['last']=='S4E'
            assert file.read_bytes()==raw[:raw.index(b'S4E\n')+4]
            print('Pseudo-terminal test only. First S4E captured.')
    finally:os.close(master);os.close(slave)
if __name__=='__main__':
    if sys.argv[1:]==['test']:test()
    elif len(sys.argv)==3:print(acquire(*sys.argv[1:]))
    else:raise SystemExit('listen.py /dev/ttyUSB0 new-file.uart | test')

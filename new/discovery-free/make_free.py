from freedom import *
Y=struct.unpack('<8192Q',Path(sys.argv[2]).read_bytes())
analyze(readnet(sys.argv[1]),Y,'small')

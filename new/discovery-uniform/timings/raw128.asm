    d180:	lea    eax,[rsi+rdi*8]
    d183:	lea    rdx,[rip+0x10f76]        # 1e100 <z.1>
    d18a:	shl    rax,0x4
    d18e:	add    rdx,rax
    d191:	mov    rax,QWORD PTR [rdx]
    d194:	mov    rdx,QWORD PTR [rdx+0x8]
    d198:	ret

Disassembly of section .fini:

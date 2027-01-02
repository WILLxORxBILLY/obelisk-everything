    d240:	mov    edi,edi
    d242:	lea    rax,[rip+0x33d77]        # 40fc0 <id.5>
    d249:	mov    ecx,esi
    d24b:	lea    rsi,[rip+0x3120e]        # 3e460 <tags.4>
    d252:	movzx  eax,BYTE PTR [rax+rdi*1]
    d256:	shl    rdi,0x30
    d25a:	lea    edx,[rcx+rax*8]
    d25d:	movzx  esi,BYTE PTR [rsi+rdx*1]
    d261:	lea    rdx,[rip+0x30e98]        # 3e100 <movement.3>
    d268:	mov    edx,DWORD PTR [rdx+rsi*4]
    d26b:	lea    rsi,[rip+0x3192e]        # 3eba0 <base.2>
    d272:	xor    rdi,QWORD PTR [rsi+rax*8]
    d276:	mov    rax,rdx
    d279:	shl    rax,0x2f
    d27d:	xor    rdi,rax
    d280:	shr    rdx,0x11
    d284:	mov    rax,rdi
    d287:	shr    rax,0x2d
    d28b:	xor    rdx,rcx
    d28e:	and    eax,0x1ff8
    d293:	or     rax,rdx
    d296:	mov    rdx,rax
    d299:	mov    rax,rdi
    d29c:	ret

Disassembly of section .fini:

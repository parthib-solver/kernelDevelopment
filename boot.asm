ORG 0x7c00
BITS 16

start:
    call print_char
    jmp halt

print_char:
    mov ah, 0x0e
    mov al, 'A'
    int 0x10
    ret

halt:
    jmp $

times 510-($-$$) db 0
dw 0xaa55

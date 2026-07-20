ORG 0x7c00
BITS 16

start:
    xor ax, ax
    mov ds, ax
    mov es, ax
    smsw ax
    call print_hex
    jmp halt

print_hex:                                ;print charecter
    mov cx, 4
    .loop:
      rol ax, 4
      mov bx, ax
      and bx, 0x000F
      mov si, hex_table
      add si, bx
      mov al, [si]
      mov ah, 0x0e
      int 0x10
      loop .loop
      ret


halt:
    jmp $

hex_table:
	db "0123456789ABCDEF"

times 510-($-$$) db 0
dw 0xaa55

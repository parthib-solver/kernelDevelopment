ORG 0x7c00
BITS 16

start:
    call print_sentece
    jmp halt

print_char:                                ;print charecter
    mov ah, 0x0e
    mov al, 'A'
    int 0x10
    ret

print_sentece:
    mov si, sentence
	mov ah, 0x0e
	mov al, [si]
	.loop:
		cmp [si], 0
        je .done
        int 0x10
        inc si
        mov al, [si]
		jmp .loop
    .done:
        ret


halt:
    jmp $

sentence:
	db "hello world", 0

times 510-($-$$) db 0
dw 0xaa55

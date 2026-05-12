.model small
.data
    msg1 db 'Insert 7 integers: $'
    a db ?
    b db ?
    c db ?
    d db ?
    e db ?
    f db ?
    g db ?
.code
main proc
    mov ax, @data
    mov ds, ax

    mov dx, offset msg1
    mov ah, 09h
    int 21h

    mov ah, 01h
    int 21h
    sub al, 48
    mov a, al

    mov ah, 01h
    int 21h
    sub al, 48
    mov b, al

    mov ah, 01h
    int 21h
    sub al, 48
    mov c, al

    mov ah, 01h
    int 21h
    sub al, 48
    mov d, al

    mov ah, 01h
    int 21h
    sub al, 48
    mov e, al

    mov ah, 01h
    int 21h
    sub al, 48
    mov f, al

    mov ah, 01h
    int 21h
    sub al, 48
    mov g, al

; Check condition
    mov al, g
    cmp al, f
    je check_second_condition
    
    mov al, e
    cmp al, d
    jne end_program
    jmp perform_action

check_second_condition:
    mov al, g
    cmp al, d
    je perform_action
    
    mov al, f
    cmp al, e
    jle end_program

perform_action:
    mov al, a
    cmp al, g
    jle end_program
    
    mov al, b
    cmp al, e
    jg end_program
    
    mov al, c
    cmp al, a
    jle end_program
    
    mov al, e
    cmp al, c
    jge print_result

end_program:
    mov ah, 4ch
    int 21h

print_result:
    mov dl, a
    add dl, 30h
    mov ah, 02h
    int 21h

    mov ah, 4ch
    int 21h
main ENDP
end main

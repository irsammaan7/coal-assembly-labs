.model small
.stack 100h

.data
    number dw ?
    factor db ?
    msg_input db 'Enter a number between 1 to 100: $'
    msg_invalid db 'Invalid input! Please enter a number between 1 to 100: $'
    msg_factors db 'Factors of the given number are: $'
    msg_space db ' $'

.code
main proc
    mov ax, @data
    mov ds, ax

    mov dx, offset msg_input
    mov ah, 09h
    int 21h

input_loop:
    mov ah, 01h
    int 21h
    sub al, 48
    cmp al, 1
    jl input_loop
    cmp al, 100
    jg input_loop
    mov number, ax

    push ax
    call Factors
    pop ax

    call OutputFactors

    mov ah, 4ch
    int 21h
main endp

Factors proc
    mov bx, 1
    mov cx, number
    mov si, 0

factor_loop:
    mov ax, number
    xor dx, dx
    div bx
    cmp dx, 0
    jne skip_factor
    push bx
    inc si
    mov factor, bl
    call OutputFactors
skip_factor:
    inc bx
    loop factor_loop
    ret
Factors endp

OutputFactors proc
    mov dl, factor
    add dl, 30h
    mov ah, 02h
    int 21h
    mov dx, offset msg_space
    mov ah, 09h
    int 21h
    ret
OutputFactors endp

end main
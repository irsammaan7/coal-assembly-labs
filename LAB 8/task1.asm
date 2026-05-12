dosseg
.model small
.stack 100h
.data
    s dw ?
.code

fibonacci_proc proc
    mov ax, @data
    mov ds, ax

    mov ax, 1
    mov bx, 1
    mov cx, 2

fibonacciloop:
    add ax, bx
    mov dx, ax
    mov ax, bx
    mov bx, dx
    loop fibonacciloop

    sub bx, 1
    mov [s], bx

    add dx, 48
    mov ah, 02h
    int 21h

    mov ah, 4ch
    int 21h

    ret
fibonacci_proc endp

main proc
    call fibonacci_proc
    ret
main ENDP
end main

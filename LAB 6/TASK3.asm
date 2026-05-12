.model small
.stack 100h

.data
    array db 1,3,5,9,2,6,8,2,0,7
    msg1 db "enter number: $"
    msg2 db 10,13, "FOUND $"
    msg3 db 10,13,"NOT FOUND $"
    value db ?
.code
main:
    mov ax, @data
    mov ds, ax
    lea dx,msg1
    mov ah,09h
    int 21h

    mov ah 01h
    int 21h
    sub al, '0'
    mov value,al
    lea si,array
    mov cx,10
    mov al,value

    search:
    mov bl[si]
    cmp al,bl
    jz NumFound
    inc si
    loop search
    mov dx,offset msg3
    mov ah,09h
    int 21h

    .exit
    NumFound:
    mov dx,offset msg2
    int 21h
ret
end main


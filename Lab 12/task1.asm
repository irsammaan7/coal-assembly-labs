.model small
.stack 100h
.data
.code
main proc

mov ah, 0h 
mov al, 010h
int 10h

mov ah, 0ch
mov al, 0eh
mov bx, 0 
mov cx, 150
mov dx, 300

int 10h
mov ah, 4ch
int 21h

main endp

end main
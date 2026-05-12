.model small
.stack 100h
.data

var1 dw 4
var2 db 4
q db ?
r db ?

.code

main proc
mov ax,@data
mov ds,ax
mov ax,var1
mov bl,var2
div bl
add al,48
add ah,48
mov q,al
mov r,ah
mov dl,q
mov ah,02h
int 21h
mov dl,r
mov ah,02h
int 21h
mov ah,4ch
int 21h
main endp

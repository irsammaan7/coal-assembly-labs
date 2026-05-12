.model small
.stack 100h
.data
x dw 150
y dw 250
siz1 dw 50
.code
main proc
mov ax,@data
mov ds,ax



mov ah,0h
mov al,0dh
int 10h  
;;24by79
; mov ah, 6
; mov al, 5
; mov bh, 043h ;color
; mov ch,10
; mov cl,5
; mov dh, 20 ;rows
; mov dl, 8 ;columns

; int 10h
mov cx, 40
mov dx, 50
 mov si,siz1
 .while si>0
mov ah, 0ch
mov al, 0eh
mov bx, 0 
inc cx
dec si
int 10h
.endw
mov ah, 4ch
int 21h

main endp
end main
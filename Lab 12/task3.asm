.model small
.stack 100h
.data
x dw 50 
y dw 150 
siz1 dw 50
.code
main proc
mov ax,@data
mov ds,ax
; mov ah, 6
; mov al, 10
; mov bh, 00100000b ;color
; mov ch,0
; mov cl,0
; mov dh, 10 ;rows
; mov dl, 20 ;columns

; int 10h
mov ah,0h
mov al,010h
int 10h
mov di,siz1
mov dx,y
;.while di>0
mov cx,x
mov si,siz1
 .while si>0
mov ah, 0ch
mov al, 0eh
mov bx, 0 
inc cx
dec si
int 10h
.endw
mov cx,x
mov si,siz1
 .while si>0
mov ah, 0ch
mov al, 0eh
mov bx, 0 
inc dx
dec si
int 10h
.endw
mov dx,y
mov cx,x
add cx,50
mov si,siz1
 .while si>0
mov ah, 0ch
mov al, 0eh
mov bx, 0 
inc dx
dec si
int 10h
.endw
mov dx,y
add dx,50
mov cx,x
mov si,siz1
 .while si>0
mov ah, 0ch
mov al, 0eh
mov bx, 0 
inc cx
dec si
int 10h
.endw
;inc dx
;dec di
;.endw
mov ah, 4ch
int 21h

main endp
end main
.model small
.stack 100h
.data
x dw 50
y dw 150
siz1 dw 50
.code
main proc
;start:
mov AH,0h
mov AL,0Dh
int 10h
mov cx,x
add cx,25
mov dx,y
mov si,0
.while si>=0
mov ah,0ch
mov al,0eh
mov bh,0h
int 10h
; mov AH, 0Ch
; mov AL, 04h
; mov CX,0
; mov DX,100

; .REPEAT
;     int 10H
;     inc CX
;     dec DX
; .UNTIL(CX==70)

; .REPEAT
;     int 10H
;     inc CX
;     inc DX
; .UNTIL(CX==140)

; .REPEAT
;     int 10H
;     dec CX
; .UNTIL(CX==0)


mov ah,4ch
int 21h

main endp
end main

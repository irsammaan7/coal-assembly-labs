.model small
.data
msg1 db 10,13, "Enter First Number: $"
msg2 db 10,13, "Enter Second Number: $" 
msg3 db 10,13, "Largest Number: $"

num1 db ?
num2 db ?

.code
main proc

mov ax, @data
mov ds,ax

lea dx,msg1
mov ah,9
int 21h

mov ah, 1
int 21h

mov num1,al

lea dx,msg2
mov ah,9
int 21h

mov ah, 1
int 21h

mov num2,al

lea dx,msg3
mov ah,9
int 21h

mov bl,num1
cmp bl,num2
jmp number 2

mov dl, num1
jmp display

number 2:
mov dl,num2
jmp display

display:
mov ah,2
int 21h

main endp
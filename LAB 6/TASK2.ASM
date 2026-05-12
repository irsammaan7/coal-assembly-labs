.model small
.stack 100h

.data
    numbers db '0123456789', 0
   
.code
main:
    mov ax, @data
    mov ds, ax
   
    mov cx, 10
    mov si, offset numbers
   
print_odd_numbers:
    mov dl, [si]
    sub dl, '0'          ; Convert ASCII character to digit value
    test dl, 1           ; Test if the number is odd
    jnz print_odd        ; Jump if odd
     
    inc si
    loop print_odd_numbers
    jmp end_program

print_odd:
    ; Print the odd number
    add dl, '0'          ; Convert digit value back to ASCII character
    mov ah, 02h
    int 21h

    inc si
    loop print_odd_numbers

end_program:
    mov ax, 4C00h
    int 21h

end main

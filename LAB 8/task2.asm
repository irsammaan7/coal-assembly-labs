dosseg
.model small
.stack 100h
.data
    array db 3, 5, 8, 1, 4, 7
    element_to_find db 8
    result dw ?
    message_found db "Element found$"
    message_not_found db "Element not found$"
    message_count db "Count of element in array: $"
    message_max db "Maximum number in array: $"
    message_min db "Minimum number in array: $"
    new_line db 0Dh, 0Ah, "$"
.code

getNumber proc
    mov bx, 0
    xor ax, ax
search_loop:
    cmp al, [si]
    je found
    inc si
    inc bx
    loop search_loop
    jmp not_found

found:
    mov ax, 1
    ret

not_found:
    mov ax, 0
    ret
getNumber endp

getCount proc
    xor ax, ax
    mov bx, 0
count_loop:
    cmp al, [si]
    je increment_count
    inc si
    loop count_loop
    ret

increment_count:
    inc ax
    inc si
    loop count_loop
    ret
getCount endp

getMax proc
    mov ax, [si]
    mov bx, cx
    dec bx
    add si, 1
max_loop:
    cmp ax, [si]
    jge not_greater
    mov ax, [si]
not_greater:
    add si, 1
    loop max_loop
    ret
getMax endp

getMin proc
    mov ax, [si]
    mov bx, cx
    dec bx
    add si, 1
min_loop:
    cmp ax, [si]
    jle not_less
    mov ax, [si]
not_less:
    add si, 1
    loop min_loop
    ret
getMin endp

print_message proc
    mov ah, 09h
    int 21h
    ret
print_message endp

print_number proc
    mov bx, 10
    xor cx, cx
num_loop:
    xor dx, dx
    div bx
    push dx
    inc cx
    test ax, ax
    jnz num_loop
print_loop:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop print_loop
    ret
print_number endp

print_new_line proc
    mov ah, 09h
    lea dx, new_line
    int 21h
    ret
print_new_line endp

main proc
    mov ax, @data
    mov ds, ax

    mov si, offset array
    mov cx, 6

    mov al, 8
    call getNumber
    cmp ax, 1
    je element_found
    mov dx, offset message_not_found
    call print_message
    call print_new_line
    jmp print_counts

element_found:
    mov dx, offset message_found
    call print_message

print_counts:
    mov al, 8
    call getCount
    mov result, ax
    mov dx, offset message_count
    call print_message
    mov ax, result
    call print_number
    call print_new_line

    call getMax
    mov result, ax
    mov dx, offset message_max
    call print_message
    mov ax, result
    call print_number
    call print_new_line

    call getMin
    mov result, ax
    mov dx, offset message_min
    call print_message
    mov ax, result
    call print_number
    call print_new_line

    mov ah, 4ch
    int 21h
main ENDP
end main

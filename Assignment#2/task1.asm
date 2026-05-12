.model small
.data
    array db 8 dup(?)         
    msg1 db 'Insert 8 integers (consecutive): $'
    sum db ?                  
    multiply db ?             
    subtraction db ?          
    msg_sum db 'Sum of the first two elements: $'
    msg_mul db 'Multiplication of the next two elements: $'
    msg_sub db 'Subtraction of the following two elements: $'
.code
print_new_line proc
    mov ah, 09h
    lea dx, print_new_line
    int 21h
    ret
print_new_line endp

main proc
    mov ax, @data
    mov ds, ax

    mov dx, offset msg1
    mov ah, 09h
    int 21h

    mov si, offset array      
    mov cx, 8                

input_loop:
    mov ah, 1                
    int 21h
    sub al, 48               
    mov [si], al             
    inc si                   
    loop input_loop          

    call print_new_line

    mov si, offset array     
    mov al, [si]             
    inc si                   
    add al, [si]             
    mov sum, al              

    mov dx, offset msg_sum   
    mov ah, 09h              
    int 21h

    mov dl, sum              
    add dl, '0'              
    mov ah, 02h              
    int 21h

    call print_new_line

    mov al, [si]             
    inc si                   
    mul byte ptr [si]        
    mov multiply, al         

    mov dx, offset msg_mul   
    mov ah, 09h              
    int 21h

    mov dl, multiply         
    add dl, '0'              
    mov ah, 02h              
    int 21h

    call print_new_line

    mov al, [si]             
    inc si                   
    sub al, [si]             
    mov subtraction, al      

    mov dx, offset msg_sub   
    mov ah, 09h              
    int 21h

    mov dl, subtraction      
    add dl, '0'              
    mov ah, 02h              
    int 21h

    call print_new_line

    mov ah, 4ch              
    int 21h
main ENDP
end main
.model small
.stack 100h
.data
    message1   db 10,13,"Enter number in 3 digits lesser than 256 $"
    message2  db 10,13,"Sum 1: $"
    message3  db " natural numbers is: $"
    input db 0
.code
main proc
                mov  ax, @data
                mov  ds, ax
                mov  dx, offset message1
                mov  ah, 9
                int  21h

                mov  ah, 1
                int  21h
                sub  al, 30h
                mov  dl,100
                mul  dl
                add  input, al
                mov  ah, 1
                int  21h
                sub  al, 30h
                mov  dl,10
                mul  dl
                add  input, al
                mov  ah, 1
                int  21h
                sub  al, 30h
                mov  ah, 0
                add  input, al
                mov  dx, offset message2
                mov  ah, 9
                int  21h
                mov  al,input
                mov  ah,0
                call show

                mov  dl,input
                mov  dh,0
                add  dx,1
                mov  ax,dx
                mov  cl,input
                mov  ch,0
                mul  cx
                mov  cl,2
                mov  ch,0
                div  cx
                mov  bx,ax
                mov  dx, offset message3
                mov  ah, 9
                int  21h
                mov  ax,bx
                call show
                jmp  end_prog

show proc
                mov  cx,0
    Small_num:  
                mov  bx,10
                mov  dx,0
                div  bx
                add  dx,30h
                push dx
                inc  cx
                cmp  ax,0
                jnz  small_num

    display_num:
                pop  dx
                mov  ah,2
                int  21h
                loop display_num
                ret
 show endp
                 
                  
    end_prog:   
                mov  ah, 4Ch          
                int  21h               
main endp
end main



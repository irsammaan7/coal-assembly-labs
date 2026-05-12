.model small
.stack 100h
.data
    msg   db 0ah,0dh,"Enter number of rows in double digits: $"
    msg2  db " $"
    msg3  db "* $"
    input db ?
.code
main proc
                     mov  ax, @data
                     mov  ds, ax
                     mov  dx, offset msg
                     mov  ah, 9
                     int  21h

                     mov  ah, 1
                     int  21h
                     sub  al, 30h
                     mov  dl,10
                     mul  dl
                     add  input, al

                     mov  ah, 1
                     int  21h
                     sub  al, 30h
                     add  input, al

                     mov  dl, 0ah
                     mov  ah, 2
                     int  21h
                     mov  dl, 0dh
                     int  21h

                     mov  cl,input
                     mov  ch,0
                     mov  di,0
    display_outer:   
                     mov  bx,cx
                     inc  di
    display_spaces:  
                     mov  dx,offset msg2
                     mov  ah,9
                     int  21h
                     dec  bx
                     jnz  display_spaces
                     mov  si,0
    display_stars:   
                     mov  dx,offset msg3
                     mov  ah,9
                     int  21h
                     inc  si
                     cmp  si,di
                     jnz  display_stars
                     mov  dl, 0ah
                     mov  ah, 2
                     int  21h
                     mov  dl, 0dh
                     int  21h
                     loop display_outer


                     dec  input
                     mov  dx,0
                     mov  cl,input
                     mov  ch,0
                     mov  di,1
                    
    display_outer_2: 
                     inc  di
                     mov  bx,cx
                     mov  si,0
    display_spaces_2:
                     mov  dx,offset msg2
                     mov  ah,9
                     int  21h
                     inc  si
                     cmp  si,di
                     jnz  display_spaces_2
    display_stars_2: 
                     mov  dx,offset msg3
                     mov  ah,9
                     int  21h
                     dec  bx
                     jnz  display_stars_2
                     mov  dh,0
                     mov  dl,0ah
                     mov  ah,2
                     int  21h
                     mov  dh,0
                     mov  dl,0dh
                     int  21h
                    
                     loop display_outer_2
                   


    end_prog:        
                     mov  ax, 4C00h           ; Exit DOS function
                     int  21h                 ; Call DOS interrupt

main endp
end main
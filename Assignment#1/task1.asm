.model small
.stack 100h
.data
    msg  db 0ah,0dh,"Enter 5 prices $"
    msg2 db 0ah,0dh,"Total price of 5 items: $"
    var  dw 0
.code
main proc
                     mov  ax, @data
                     mov  ds, ax
                     mov  cx, 5
                     mov  dx, offset msg
                     mov  ah, 9
                     int  21h
    performing_total:
                     mov  dx,32
                     mov  ah, 2
                     int  21h
                     mov  bx, 0
                     mov  ah, 1
                     int  21h
                     sub  al, 30h
                     mov  dl,10
                     mul  dl
                     add  var, ax
                     mov  ah, 1
                     int  21h
                     sub  al, 30h
                     mov  ah, 0
                     add  var, ax
                     loop performing_total
                     mov  bx,0
                     mov  ax, var
                     mov  dx, 0
                     mov  dl,10
                     div  dl
                     mov  bl,ah
                     add  bl,30h
                     mov  ah,0
                     div  dl
                     add  al,30h
                     add  ah,30h
                     mov cx,0
                     mov cl,al
                     mov ch,ah
                     mov  dx, offset msg2
                     mov  ah, 9
                     int  21h
                     mov  dl,cl
                     mov  ah,2
                     int  21h
                     mov  dl,ch
                     int  21h
                     mov  dl,bl
                     int  21h
    end_prog:        
                     mov  ax, 4C00h           ; Exit DOS function
                     int  21h                 ; Call DOS interrupt
main endp
end main



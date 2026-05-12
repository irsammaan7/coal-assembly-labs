.model small
.stack 100h
.data
    message1   db 10,13,"Enter marks in 5 subjects$"
    message2  db 10,13,"Marks are $"
    message3  db 10,13,"Percentage: $"
    var   dw 0
    T dw 100
.code
main proc

;each subject's marks are from 20

                     mov  ax, @data
                     mov  ds, ax
                     mov  cx, 5
                     mov  dx, offset message1
                     mov  ah, 9
                     int  21h
    Percentage:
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
                     loop Percentage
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
                     mov  cx,0
                     mov  cl,al
                     mov  ch,ah
                     mov  dx, offset message2
                     mov  ah, 9
                     int  21h
                     mov  dl,cl
                     mov  ah,2
                     int  21h
                     mov  dl,ch
                     int  21h
                     mov  dl,bl
                     int  21h
                     mov  cx,T
                     mov  ax,var
                     mov  bx,100
                     mul  bx
                     div  cx
                     mov  cx,10
                     div  cl
                     add  al,30h
                     add  ah,30h
                     mov  cl,al
                     mov  ch,ah
                     mov  dx,offset message3
                     mov  ah,9
                     int  21h
                     mov  dl,cl
                     mov  ah,2
                     int  21h
                     mov  dl,ch
                     mov  ah,2
                     int  21h
    end_prog:        
                     mov  ah, 4Ch           
                     int  21h                 
main endp
end main



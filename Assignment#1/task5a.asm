.model small
.stack 100h
.data
    msg   db 0ah,0dh,"Enter number of rows in double digits: $"
    msg2  db "* $"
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
                  mov  cl,input
                  mov  ch,0
                  mov  dl, 0ah
                  mov  ah, 2
                  int  21h
                  mov  dl, 0dh
                  mov  ah, 2
                  int  21h
                  dec cx
    display_outer:      
                  mov  bx,cx
    display_inner:
                  mov  dx,offset msg2
                  mov  ah,9
                  int  21h
                  dec  bx
                  cmp  bx,0
                  jnz  display_inner
                  mov  dh,0
                  mov  dl, 0ah
                  mov  ah, 2
                  int  21h
                  mov  dh,0
                  mov  dl, 0dh
                  mov  ah, 2
                  int  21h
                  loop display_outer


    end_prog:     
                  mov  ax, 4C00h         ; Exit DOS function
                  int  21h               ; Call DOS interrupt

main endp
end main
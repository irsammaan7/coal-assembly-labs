.model small
.stack 100h
;DATA SEGMENT FOR STORING DATA....
.data
    ; STRUCTURE OF BLOCK WHICH IS TO BE DISPLAYED ON SCREEN....
	i db ?
	j db ?
	val db ?
	color db ?
    ; making Array of blocks for storing data in a file...
	arrayy dw 100 dup(?)
	arrayy2 dw 100 dup(?)
	seed db 9
	x db 0
	y db 0
	; temp for storing the temp data in it when performing swapping...
	temp db ?
	Player_Name db 50 dup("$")
	score dw 0
	;//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	; MESSAGE TO DISPLAY ON SCREEN ...
	msg1 db "You have to make the combinations of 3 or more numbers to score and to complete levels  $"
	msg2 db "You can swap two adjacent numbers using your mouse's left button $"
	msg3 db "To swap a number hold the mouse click on that number and move to the one you wanna swap it with and then release the click $"
	msg4 db "On the combination of 3, those 3 numbers will crush and 3 more numbers will take their place on the board $"
	msg5 db "On combination of more than 3 e.g 4 , that number will be crushed from wherever it is present on board  $"
	msg6 db "Your score will increase by 1 on every single crushed Number $"
	msg7 db "Score as much as you can and Enjoy the game $"
	msg8 db "BEST OF LUCK :)  $"
	
	Welcomemsg db "* WELCOME TO NUMBER CRUSH $ " 
	mainmenumsg db "Press any key to go back to Main Menu $" 
	Exitmsg db "PRESS ANY KEY TO EXIT $"
	Entermsg db "* PRESS 0 KEY TO START THE GAME $ "
	Instructionmsg db "* PRESS 1 TO SEE INSTRUCTIONS $ "
	usermsg db "Enter the name of the user : $ "
	userdis db "NAME: $"
	scoredis db "SCORE: $"
	scoremsg db "Your final Score is: $"
	levelmsg db "level_no: $"
	loadingmsg db "GAME IS LOADING...$"
	moves db 20
	movesmsg db "Moves Remaining: $"
	LEVEL2MSG DB "WELCOME TO level_no 2 $"
	LEVEL3MSG DB "WELCOME TO level_no 3 $"
	lastusermsg db "* Player_Name : $"
	congratsmsg db "CONGRAJULATIONS!$"
	gameovermsg db "* GAME OVER !! $"
	scoreend db "* SCORE : $"
	;//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	level_no db 1
	address dw ?
	counter db ?
	mclickx db ?
	mclicky db ?
	mdragx db ?
	mdragy db ?
	tempw dw ?
	swapind dw ?
	swap db ?
	once db ?
	swapcol db ?
	okay db ?
	i db ?
	j db ?
	iclick db ?
	jclick db ?
	temp2 dw ?
	first db ?
	second db ?
	third db ?
	forth db ?
	fifth db ?
	incre db ?
	diag db 0
	temp3 db ?
	tempd db ? 
	tempf db ?
	dropd db ? 
	recheck db 0
	boldx db 0
	boldy db 0
.code
start:
main proc

	mov ax,@data
	mov ds,ax
    ; CALLING THE MAIN SCREEN WHICH IS USER INTERFECE WHEN GAME STARTS
	call mainpage
	; AFTER CALLING IT WE CALL INTIALIZE TO INTIALIZE VARIABLES ..
	call initialise
	; THEN WE CALL DISPLAY FUNCTION WHICH STARTS THE GAME...
	call display
	mov once,0
game:
	; when level_no ONE START FILL PROCEDURE IS CALLED TO FILL THE BOXES WITH NUMBERS
	call FILL 
	cmp moves,0
	je lastpage
	; SCORE IS EQUAL TO 200 THEN WE SWITCH TO level_no 2
	cmp score,200
	jae level2
	; CALLING MOUSE CLICK PROCEDURE TO PERFORM TASK WHILE USING MOUSE
	call mouseclik
	mov ah,01
	int 16h
	jnz lastpage
	jmp game
;///////////////////////////////////////////////////////////////////////////////////////////////
level2:
    ; WHEN WE ENTER INTO level_no TO ADD 15 TO MOVES FOR THIS level_no
	add moves,15
	; WHEN WE ENTER INTO ANOTHER level_no WE INCREMENT THE VALUE OF level_no
	inc level_no
	; AGAIN INTIALIZE THE VALUES
	call initialise
	; THEN CALLING DISPLAY FUNCTION FOR THE GAME
	call DISPLAY
	
	
gamel2: 
	call FILL      ; CALLING FILL FUNCTION TO FILL THE EMPTY BOXES FOR level_no TWO
	cmp moves,0    ; AGAIN INTIALIZING MOVES WITH 0  
	je lastpage
	cmp score,500  ; COMPARING SCORES TO SWITCH THE level_no...
	jae level3
	call mouseclik  ; CALLING MOUSE CLICK FUNCTION TO PERFORM OPERATIONS
	mov ah,01
	int 16h         ;analyze the scan-code of the key pressed, and then perform suitable interpreting......
	jnz lastpage
	jmp gamel2
;///////////////////////////////////////////////////////////////////////////////////////////////////
level3:
	add moves,10 ; intialiazing last level_no with 10 moves
	inc level_no    ; incrementing the level_no
	call initialise
	call DISPLAY
	
gamel3:
	call FILL
	cmp moves,0
	je lastpage ; WHEN MOVES ARE ZERO THEN WE CALL LAST PAGE TO DISPLAY ON SCREEN....
	call mouseclik
	mov ah,01
	int 16h
	jnz lastpage
	jmp gamel3
;//////////////////////////////////////////////////////////////////////////////////////////
lastpage:
	mov ah,0
	mov al,12h
	int 10h
	
	mov ah,02
	mov dl,25
	mov dh,09
	mov bh,0
	int 10h

	mov ah,09
	mov al,'*'
	mov bh,0
	mov bl,07
	mov cx,35
	int 10h
	
	mov ah,02 
	mov dh,10
	mov dl,25
	int 10h
	mov dx, offset lastusermsg
	mov ah,09
	int 21h
	
	mov dx, offset Player_Name
	mov ah,09
	int 21h
	mov ah,02
	mov dl,59
	mov dh,10
	mov bh,0
	int 10h

	mov ah,09
	mov al,'*'
	mov bh,0
	mov bl,07
	mov cx,1
	int 10h
	
	mov ah,02 
	mov dh,11
	mov dl,25
	int 10h
	mov dx,offset scoreend
	mov ah,09
	int 21h
	mov ax,0
	mov ax,score
	call displayDD
	
	mov ah,02
	mov dl,59
	mov dh,11
	mov bh,0
	int 10h

	mov ah,09
	mov al,'*'
	mov bh,0
	mov bl,07
	mov cx,1
	int 10h
	
	mov ah,02
	mov dl,25
	mov dh,12
	int 10h 
	
	mov dx, offset gameovermsg 
	mov ah,09 
	int 21h
	mov ah,02
	mov dl,59
	mov dh,12
	mov bh,0
	int 10h

	mov ah,09
	mov al,'*'
	mov bh,0
	mov bl,07
	mov cx,1
	int 10h	
	
	mov ah,02
	mov dl,25
	mov dh,13
	mov bh,0
	int 10h

	mov ah,09
	mov al,'*'
	mov bh,0
	mov bl,07
	mov cx,35
	int 10h
	
	int 33h
	mov ah,0
	int 16h	
last:
	mov ah,4ch
	int 21h
	main endp
	
MAINPAGE PROC

Messages:
	
	mov ah,0
	mov al,12h
	int 10h
	mov ah,02
	mov dl,25
	mov dh,08
	mov bh,0
	int 10h

	mov dx,offset Welcomemsg
	mov ah,09 
	int 21h

	
	mov ah,02 
	mov dh,10 
	mov dl,25
	int 10h
	
	mov dx, offset Entermsg 
	mov ah,09
	int 21h
	
	mov ah,02
	mov dl,59
	mov dh,10
	mov bh,0
	int 10h
	
	mov ah,02
	mov dh,11
	mov dl,25
	int 10h
	
	mov dx, offset Instructionmsg
	mov ah,09
	int 21h
	

Enter1:
	mov ah,01 
	int 21h 
	
	
Compare:
	cmp al,48 
	je start1
	cmp al, 49 
	je Instructions
	jmp Messages
	

start1:	
		mov ah,0
	mov al,12h
	int 10h
	mov ah,02
	mov dl,25
	mov dh,08
	mov bh,0
	int 10h
	
	mov dx,offset usermsg
	mov ah,09h
	int 21h

	mov dx,offset Player_Name
	mov ah,3fh
	int 21h
	jmp last 
	jmp last 
Instructions:
	mov ah,0
	mov al,12h
	int 10h
	mov dx,offset msg1
	mov ah,09 
	int 21h
	mov dl,10
	mov ah,02
	int 21h
	mov dx,offset msg2
	mov ah,09 
	int 21h
	mov dl,10
	mov ah,02
	int 21h
	mov dx,offset msg3
	mov ah,09 
	int 21h
	mov dl,10
	mov ah,02
	int 21h
	mov dx,offset msg4
	mov ah,09 
	int 21h
	mov dl,10
	mov ah,02
	int 21h
	mov dx,offset msg5
	mov ah,09 
	int 21h
	mov dl,10
	mov ah,02
	int 21h
	mov dx,offset msg6
	mov ah,09 
	int 21h
	mov dl,10
	mov ah,02
	int 21h
	mov dx,offset msg7
	mov ah,09 
	int 21h
	mov dl,10
	mov ah,02
	int 21h
	mov dx,offset msg8
	mov ah,09 
	int 21h
	mov dl,10
	mov ah,02
	int 21h
	mov dx,offset mainmenumsg
	mov ah,09 
	int 21h
	mov dl,10
	mov ah,02
	int 21h
	mov ah,01
	int 21h
	jmp Messages
last :	
ret 
MAINPAGE endp




INITIALISE PROC


	mov dx,offset loadingmsg
	mov ah,09h
	int 21h
	   

	cmp level_no,2
	je level2
	cmp level_no,3
	je level3
	;----------------ARRAY INITIALISE-------

	mov si,0
	mov temp,0
initialis:
	mov ax,0
	mov al,temp
	mov dl,10
	div dl
	mov arrayy[si].i,al
	mov arrayy[si].j,ah
	
	;--------------RAND--------

	;call rand
	
	mov ah,00h
	 INT 1AH      ; CX:DX now hold number of clock ticks since midnight      

   mov  ax, dx
   xor  dx, dx
   mov  cx, 5    
   div  cx       ; here dx contains the remainder of the division - from 0 to 4
	inc dx
	mov dh,0
	mov arrayy[si].val,dl 
	add ax,255
	mov  cx, 6    
   div  cx       ; here dx contains the remainder of the division - from 0 to 4
	inc dx
	mov dh,0
	mov arrayy2[si].val,dl 


   ;add  dl, '0'  ; to ascii from '0' to '9'
   mov ah, 2h   ; call interrupt to display a value in DL
   int 21h   
	mov ax,0
	mov bx,0
   mov cx,000h 
   mov dx,0ffffh
   mov ah,86h
   int 15h
	mov ah,arrayy[si].val
	
	;--------------RAND END-----------
	
	;mov arrayy[si].val,ah
	cmp ah,1
	je col1
	cmp ah,2
	je col2
	cmp ah,3
	je col3
	cmp ah,4
	je col4
	cmp ah,5
	je col5
loopback:
	inc temp
	add si,4
	cmp si,400
	jb initialis
	jmp last
col1:
	mov arrayy[si].color,5
	jmp loopback
col2:
	mov arrayy[si].color,9
	jmp loopback
col3:
	mov arrayy[si].color,2
	jmp loopback
col4:
	mov arrayy[si].color,3
	jmp loopback
col5:
	mov arrayy[si].color,4
	jmp loopback

	;-----------------INITIALISE END---------
	;-----------------INITIALISE level_no 2---------

level2:
	;----------------ARRAY initialis2E-------

	;----------------LAST COLOUMN----------
	mov si,36
lastcol:
	mov arrayy[si].val,6
	mov arrayy[si].color,0
	add si,40
	cmp si,360
	jb lastcol
	
	;-------------LAST ROW-------------
	mov si,360
lastrow:
	mov arrayy[si].val,6
	mov arrayy[si].color,0
	add si,4
	cmp si,400
	jb lastrow 

	
	;--------REST------
	mov si,0
	call fill6
	mov si,40
	call fill6
	mov si,80
	call fill6
	mov si,240
	call fill6
	mov si,280
	call fill6
	mov si,320
	call fill6
	
	 
	;-----------MID-------
	mov si,172
	mov arrayy[si].val,6
	mov arrayy[si].color,0
	add si,4
	mov arrayy[si].val,6
	mov arrayy[si].color,0
	add si,4
	mov arrayy[si].val,6
	mov arrayy[si].color,0
	;--------------------
	
	mov si,0
Rimsha:
	cmp arrayy[si].val,1
	je no
	cmp arrayy[si].val,6
	je no
	cmp arrayy[si].val,2
	je num2
	cmp arrayy[si].val,3
	je num3
	cmp arrayy[si].val,4
	je num4
	cmp arrayy[si].val,5
	je num5
back:
	dec arrayy[si].val
no:
	add si,4
	cmp si,400
	jb Rimsha
	jmp last
num2:
	mov arrayy[si].color,5
	jmp back
num3:
	mov arrayy[si].color,9
	jmp back
num4:
	mov arrayy[si].color,2
	jmp back
num5:
	mov arrayy[si].color,3
	jmp back

	;-----------------INITIALISE level_no 3---------
	
level3:


	mov si,0

	initialis3:
	mov ah,arrayy2[si].val
	mov arrayy[si].val,ah
	cmp ah,1
	je col1l3
	cmp ah,2
	je col2l3
	cmp ah,3
	je col3l3
	cmp ah,4
	je col4l3
	cmp ah,5
	je col5l3
	cmp ah,6
	je col6
loopback3:

	add si,4
	cmp si,400
	jb initialis3
	jmp last
col1l3:
	mov arrayy[si].color,5
	jmp loopback3
col2l3:
	mov arrayy[si].color,9
	jmp loopback3
col3l3:
	mov arrayy[si].color,2
	jmp loopback3
col4l3:
	mov arrayy[si].color,3
	jmp loopback3
col5l3:
	mov arrayy[si].color,4
	jmp loopback3
col6:
	mov arrayy[si].val,211
	mov arrayy[si].color,7
	jmp loopback3


last:
	mov dx,'a'
	mov ah,02
	int 21h
ret
INITIALISE ENDP

DISPLAY PROC

	
	;--------------------DISPLAY------------

	call fill
	mov recheck,0
	call rowcheck
	call colcheck
	call CHECKZERO
	cmp recheck,0
	je Rimsha
	call display
	;ret
	;call fill

Rimsha:
	mov ah,0
	mov al,12h
	int 10h

	mov dx,offset userdis
	mov ah,09h
	int 21h
	mov dx,offset Player_Name
	mov ah,09h
	int 21h

	mov dx,offset levelmsg
	mov ah,09h
	int 21h
	mov ax,0
	mov al,level_no
	call displaydd
	mov dx,10
	mov ah,02
	int 21h
	mov dx,offset scoredis
	mov ah,09h
	int 21h
	mov ax,0
	mov ax,score
	call displayDD
	mov dx,10
	mov ah,02
	int 21h
	mov dx,offset movesmsg
	mov ah,09
	int 21h
	mov ax,0
	mov al,moves
	call displayDD

	cmp level_no,2
	je level2dis

	mov ah,06
	mov ch,5
	mov cl,13
	mov dl,65
	mov dh,25
	mov bh,8
	mov al,0
	int 10h
	mov ax,0
	mov bx,0
	mov cx,90
	mov dx,80
	Horizontal:
		mov ah,0ch
		mov al,00
		int 10h
		inc cx
		cmp cx,550
		jb Horizontal
		mov cx,90
		add dx,32
		cmp dx,450
		jb Horizontal
	mov cx,100
	mov dx,10
	Vertical: 
		mov ah,0ch
		mov al,00
		int 10h 
		inc dx
		cmp dx,400
		jb Vertical
		mov dx,100
		add cx,40
		cmp cx,550
		jb Vertical 
	
 	mov ax,0
	mov cx,0
	mov bx,0
	mov dx,0
	jmp arrayprint


level2dis:
	
	mov ah,06
	mov ch,5
	mov cl,13
	mov dl,59
	mov dh,23
	mov bh,8
	mov al,0
	int 10h
	mov ax,0
	mov bx,0
	mov cx,90
	mov dx,80
	Horizontal2:
		mov ah,0ch
		mov al,00
		int 10h
		inc cx
		cmp cx,550
		jb Horizontal2
		mov cx,90
		add dx,32
		cmp dx,450
		jb Horizontal2
	mov cx,100
	mov dx,10
	Vertical2: 
		mov ah,0ch
		mov al,00
		int 10h 
		inc dx
		cmp dx,400
		jb Vertical2
		mov dx,100
		add cx,40
		cmp cx,550
		jb Vertical2
	
 	mov ax,0
	mov cx,0
	mov bx,0
	mov dx,0

arrayprint:
	mov x,6
	mov y,16
	mov si,0
	mov temp,0
outer:
	mov ah,02
	mov dl,y
	mov dh,x
	int 10h
	mov ah,09
	mov al,arrayy[si].val
	add al,48
	mov bl,arrayy[si].color
	add si,4

	mov cx,1
	int 10h
	add y,5
	cmp y,65
	jb outer
	add x,2
	mov y,16
	cmp x,26
	jb outer

	
	mov ax,1
	int 33h
	mov ah,0
	;int 16h
	ret

DISPLAY ENDP	


	
DISPLAYDD PROC
    pop address

    cmp ax,0
    je lol
    mov dx,0
    mov counter,0
again:
    cmp ax,0
    je endthis
    mov bx,10
    inc counter
    div bx
    push dx
    mov dx,0
    jmp again
endthis:
    pop dx
    add dx,48
    mov ah,02
    int 21h
    dec counter
    cmp counter,0
    ja endthis
    jmp lolol
lol:
    mov dl,48
    mov ah,02
    int 21h
lolol:
    push address
    ret
    DISPLAYDD ENDP

MOUSECLIK PROC
	
mouseinput:
	
	mov ax,03
	int 33h
	
	cmp once,1
	je notonce

	
	cmp bx,1
	je leftclick
	jmp  last
	
leftclick:
	
	mov ax,dx
	mov dl,8
	div dl
	sub al,11
	mov ah,0
	mov dl,4
	div dl
	mov mclickx,al
	
	mov ax,cx
	mov dl,8
	div dl
	sub al,14
	mov ah,0
	mov dl,5
	div dl
	mov mclicky,al

	mov ax,0
	mov al,mclickx
	mov bx,40
	mul bx
	mov tempw,ax
	mov dx,0
	mov ax,0
	mov al,mclicky
	mov bx,4
	mul bx
	add ax,tempw
	mov si,ax
	mov ax,0
	mov al,arrayy[si].val
	mov swap,al
	mov al,arrayy[si].color
	mov swapcol,al
	mov swapind,si

	
	mov once,1
notonce:

	mov ax,03
	int 33h
	cmp bx,0
	je release
backk:
	mov ax,0
	mov bx,0
	mov cx,0
	mov dx,0
	jmp last
	

release:
	
	
	mov ax,dx
	mov dl,8
	div dl
	sub al,11
	mov ah,0
	mov dl,4
	div dl
	mov mdragx,al
	
	mov ax,cx
	mov dl,8
	div dl
	sub al,14
	mov ah,0
	mov dl,5
	div dl
	mov mdragy,al

	mov okay,0
	
	mov ax,0
	mov al,mdragx
	mov bx,40
	mul bx
	mov tempw,ax
	mov dx,0
	mov ax,0
	mov al,mdragy
	mov bx,4
	mul bx
	add ax,tempw

	mov si,ax
	mov diag,0
	call SWAPCH
	cmp okay,1
	je swapp
	cmp okay,0
	je last1
	jmp last	

	;-------------SWAPPING-----------

swapp:	
	dec moves
	mov ax,0
	mov al,arrayy[si].val
	mov ah,swap
	mov arrayy[si].val,ah
	mov bl,arrayy[si].color
	mov bh,swapcol
	mov arrayy[si].color,bh
	mov si,swapind
	mov arrayy[si].val,al
	
	mov arrayy[si].color,bl

last2:	
	call display
	
	;----------SWAPPING END------------

last1:
	mov once,0

last:

	ret
MOUSECLIK endp


SWAPCH PROC
	mov al,arrayy[si].val
	cmp al,6
	je last
	cmp al,211
	je last
	mov al,arrayy[si].i
	mov i,  al
	mov al,arrayy[si].j
	mov j,  al
	mov tempw,si
	mov si,swapind
	mov al,arrayy[si].val
	cmp al,6
	je last
	cmp al,211
	je last
	mov al,arrayy[si].i
	mov iclick, al
	mov al,arrayy[si].j
	mov jclick, al
	mov si,tempw

	;--------SAME--------

	mov al,i
	sub al,iclick
	cmp al,0
	jne notsame
	mov al,j
	sub al,jclick
	cmp al,0
	je last

	;----------SAME END-------

	;----------ROW---------

notsame:
	mov al,i
	cmp al,iclick
	jb Hammad
	sub al,iclick
	cmp al,1
	je cont1
	cmp al,0
	je cont
	jmp last

	;---------COL----------
cont1:
	inc diag

cont:
	mov al,j
	cmp al,jclick
	jb DJ
	sub al,jclick
	cmp al,1
	je same1
	cmp al,0
	je same
	jmp last

	;------------ROW--------
Hammad:
	mov bl,iclick
	sub bl,al
	cmp bl,1
	je cont1
	cmp bl,0
	je cont
	jmp last

	;-------------COL---------

DJ:
	mov bl,jclick
	sub bl,al
	cmp bl,1
	je same1
	cmp bl,0
	je cont
	jmp last
same1:
	inc diag
same:
	cmp diag,2
	je last
	mov okay,1



last:
ret
SWAPCH endp


ROWCHECK PROC

	mov incre,0
	mov cx,0
check:
	mov si,cx
	mov al,arrayy[si].val
	
	mov first,al
	add si,4
	mov al,arrayy[si].val

	mov second,al
	add si,4
	mov al,arrayy[si].val

	mov third,al

	mov al,incre
	mov dl,10
	div dl
	cmp ah,6
	je compare
	add si,4
	mov al,arrayy[si].val

	mov forth,al
	jmp compare

last2:
	add cx,4
	inc incre
	jmp check

compare:
	mov al,first
	cmp al,second
	je cont1
	jmp last
cont1:
	cmp al,third
	je cont2
	jmp last
cont2:
	cmp al,forth
	je found4
	jmp found

six1:
	mov arrayy[si].val,6
	jmp backf1
	
six2:
	mov arrayy[si].val,6
	jmp backf2
	
six3:
	mov arrayy[si].val,6
	jmp backf3
found4:
	cmp arrayy[si].val,6
	je last
	mov di,0
back2:
	cmp al,arrayy[di].val
	je bomb
	add di,4
	cmp di,396
	jb back2 
	jmp last
bomb:
	mov arrayy[di].val,0
	add di,4
	jmp back2
	
found:
	
	mov si,cx
	cmp arrayy[si].val,6
	je six1
	mov arrayy[si].val,0
	backf1:
	add si,4
	
	cmp arrayy[si].val,6
	je six2
	mov arrayy[si].val,0
	backf2:
	add si,4
	
	cmp arrayy[si].val,6
	je six3
	mov arrayy[si].val,0
	backf3:
	;add score,3
last:
	add cx,4
	mov ax,0
	mov al,incre
	mov dl,10
	div dl
	cmp ah,7
	je break

	inc incre
back:
	cmp incre,100
	jbe check
	jmp last1
break:
	add cx,8
	add incre,3
	jmp back
last1:
	ret
ROWCHECK endp


COLCHECK PROC

	mov tempw,0
	mov incre,0
	mov cx,0
check:
	mov si,cx
	mov al,arrayy[si].val

	mov first,al
	add si,40
	mov al,arrayy[si].val

	mov second,al
	add si,40
	mov al,arrayy[si].val

	mov third,al

	mov al,incre
	mov dl,10
	div dl
	cmp ah,6
	je compare
	add si,40
	mov al,arrayy[si].val

	mov forth,al


compare:
	mov al,first
	cmp al,second
	je cont1
	jmp last
cont1:
	cmp al,third
	je cont2
	jmp last
cont2:
	cmp al,forth
	je found4
	jmp found

six1:
	mov arrayy[si].val,6
	jmp backf1
	
six2:
	mov arrayy[si].val,6
	jmp backf2
	
six3:
	mov arrayy[si].val,6
	jmp backf3


found4:
	cmp arrayy[si].val,6
	je last
	mov di,0
back2:
	cmp al,arrayy[di].val
	je bomb
	add di,4
	cmp di,396
	jb back2 
	jmp last
bomb:
	mov arrayy[di].val,0
	add di,4
	jmp back2
	
found:
	
	mov si,cx
	cmp arrayy[si].val,6
	je six1
	mov arrayy[si].val,0
backf1:
	add si,40
	cmp arrayy[si].val,6
	je six2
	mov arrayy[si].val,0
backf2:
	add si,40
	cmp arrayy[si].val,6
	je six3
	mov arrayy[si].val,0
backf3:
	;add score,3
last:
	add cx,40
	mov ax,0
	mov al,incre
	mov dl,10
	div dl
	cmp ah,7
	je break

	inc incre
back:
	cmp incre,100
	jbe check
	jmp last1
break:
	add tempw,4
	mov cx,tempw
	add incre,3
	jmp back
last1:
	ret

COLCHECK endp

FILL PROC

	mov tempf,1
	mov si,0
	again:
	cmp si,396
	ja last
	mov al,arrayy[si].val
	cmp al,0
	je rand
	
	add si,4
	jmp again
	rand:

	inc score
	mov ah,0
	mov al,tempf
	mov dl,4
	div dl
	mov dl,ah
	inc dl
	mov arrayy[si].val,dl
	cmp dl,1
	je col1
	cmp dl,2
	je col2
	cmp dl,3
	je col3
	cmp dl,4
	je col4
	cmp dl,5
	je col5
	
loopback:	
	add si,4
	inc tempf
	jmp again
col1:
	mov arrayy[si].color,5
	jmp loopback
col2:
	mov arrayy[si].color,9
	jmp loopback
col3:
	mov arrayy[si].color,2
	jmp loopback
col4:
	mov arrayy[si].color,3
	jmp loopback
col5:
	mov arrayy[si].color,4
	jmp loopback
	
	last:
		mov ax,0
		mov bx,0
		mov cx,0
		mov dx,0
		mov tempf,0
		;call display

ret 
FILL ENDP

CHECKZERO PROC
	
	mov si,0
repeat1:
	cmp si,396
	ja last
	mov al,arrayy[si].val
	cmp al,0
	je barhao
	add si,4 
	jmp repeat1
barhao:
	inc recheck
	add si,4
	jmp repeat1
	
last:

	ret 
	Checkzero ENDP


	;--------------FILL6------------------ 
	FILL6 proc
		mov temp,0
topleft:
	mov arrayy[si].val,6
	mov arrayy[si].color,0
	add si,4
	mov arrayy[si].val,6
	mov arrayy[si].color,0
	add si,4
	mov arrayy[si].val,6
	mov arrayy[si].color,0
	add si,16
	inc temp
	cmp temp,2
	jb topleft
	ret 
	FILL6 endp

	;--------------FILL6------------------


end start
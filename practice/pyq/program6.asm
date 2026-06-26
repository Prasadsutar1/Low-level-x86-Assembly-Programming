section .data
	x dq 2.0
	y dq 4.0
	two dq 2.0
	msg db "%f is the number",10,0
section .bss
	sum resq 1
	multi resq 1
section .text
	global main
	extern printf
main:
	fld qword[x]
	fstp qword[sum]

	mov ecx,3 ;;;  if n is 4 then ecx is n - 1 
powergenerator:
	fld qword[x]  ; st0 = x
	fld st0 ;; st0 x st 1 = x
lp:
	fmul st1

	fld qword[sum] ;; now st1 has xsq and st0 has x
	fadd st1   ;; x + xsq
sumgenerator:
	fstp qword[sum]
	loop lp
	fstp st0
	fstp st0
	fld qword[y]
	fld qword[two]
	fmul st1
	fld qword[sum]
	fdiv st1
	
	fstp qword[sum]
	push dword[sum+4]
	push dword[sum]
	push msg
	call printf
	add esp,12
	ret
		
	

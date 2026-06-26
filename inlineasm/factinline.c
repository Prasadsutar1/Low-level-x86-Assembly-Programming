#include<stdio.h>

int n = 5;
int result;

int main(){
	asm (
		"pusha\n"
		"movl n, %eax\n"
		"movl %eax,%ebx\n"	
		"lp : \n"
		"dec %ebx\n"
		"cmp $0,%ebx\n\t"
		"jz brek\n\t"
		"imull %ebx,%eax\n\t"
		"jmp lp\n\t"
		
		"brek: movl %eax, result\n\t"
		"popa"
	);

	printf("result is %d", result);
	return 0;
}

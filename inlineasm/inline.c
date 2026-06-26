#include<stdio.h>

int main(){

	asm(	
		"mov $1, %eax \n\t"
		"mov $0, %ebx \n\t"
		"int $0x80"
	);
	return 0;
}

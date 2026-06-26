int main(){
	//calling the exit system call
	asm(
		"movl $1, %eax \n\t"
		"mov $2, %ebx \n\t"
		"int $0x80"
	);
	return 0;
}

exe: main max min sum
	gcc -m32 main.o mysum.o mymin.o mymax.o

main:
	nasm -felf32 main.asm -g -Fdwarf

min:
	nasm -felf32 mymin.asm -g -Fdwarf

max:
	nasm -felf32 mymax.asm -g -Fdwarf

sum:
	nasm -felf32 mysum.asm -g -Fdwarf


clean:
	rm *.o

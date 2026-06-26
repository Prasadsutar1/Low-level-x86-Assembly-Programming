exe: main   mysum   mymax   mymin  
	gcc -m32 main.o mysum.o mymax.o mymin.o	  

main:
	nasm -felf32 main.asm -g -Fdwarf
mymax:	
	nasm -felf32 mymin.asm -g -Fdwarf
mymin:
	nasm -felf32 mymax.asm -g -Fdwarf
mysum:	
	nasm -felf32 mysum.asm -g -Fdwarf

clean:
	rm *.

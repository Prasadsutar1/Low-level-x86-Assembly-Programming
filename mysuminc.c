#include<stdio.h>
extern int mysum(int *array, int size);
#define SIZE 5
int main(){
	int array[5] = {13,54,32,12,76};
	int c = mysum(array,5);//SIZE);
	printf("Addition is %d",c);
	return 0;
}

#include<stdio.h>

int compute(){
	int num,rev=0,count = 0;
	int i = 0;
	printf("enter the number");
	scanf("%d",&num);
	while(num != 0){
		if(num%10 == 0)
			count++;
		
		if (count != 0 && num%10 != 0){
			rev = rev * 10 + num%10;
			while(count != 0){
				rev = rev * 10;
				count--;
			}
			count = 0;
		}
		else
			rev = rev * 10 + (num%10);
		num = num / 10;
		
	}
	
	return rev;
}



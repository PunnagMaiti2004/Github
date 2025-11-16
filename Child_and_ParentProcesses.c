#include<stdio.h>
#include<unistd.h>
#include<sys/types.h>
#include<stdlib.h>

int main(){
	pid_t pid;
	pid = fork();
	if(pid<0){
		//Child process is not created
		perror("Child process is not created");
		exit(1);
	}
	  
	else if(pid==0){
		// Child process is created
		printf("Child process is created\n");
		//  Printing the message indicating it's  Child process 
		printf("------Child process------ \n");
		//print pid(process id) of Child process 
		printf("PID of Child process: %d\n",getpid());
		//print ppid(parent process id) of Child process 
		printf("PPID of Child process: %d\n",getppid());
		//pause the child process to observe it using ps(process status)
		sleep(10);
	}
	else{
		 //  Printing the message indicating it's  Parent process
                printf("------Parent process------ \n");
                //print pid(process id) of Child process 
                printf("PID of Parent process: %d\n",getpid());
                //print ppid(parent process id) of Child process 
                printf("PPID of Parent process: %d\n",getppid());
                //pause the parent process to observe it using ps(process status)
                sleep(10);
        }

return 0;
// Return 0 indicate process ended successfully
}

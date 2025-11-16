#include <stdio.h>      // For input and output functions
#include <stdlib.h>     // For exit()
#include <unistd.h>     // For fork(), sleep(), pause()
#include <signal.h>     // For signal handling
#include <sys/wait.h>   // For wait()

int year;         // Variable to store the year input by the user
int count = 0;    // Counter to track how many times signal was received

// Function to handle the signal in the child process
void handle_signal(int sig) {
    count++;  // Increase count every time signal is received

    // Check if the year is a leap year
    if ((year % 4 == 0 && year % 100 != 0) || (year % 400 == 0)) {
        printf("Child: %d is a Leap Year (Check %d)\n", year, count);
    } else {
        printf("Child: %d is NOT a Leap Year (Check %d)\n", year, count);
    }

    // After 5 checks, exit the child process
    if (count >= 5) {
        printf("Child: Done checking 5 times. Exiting now.\n");
        exit(0);
    }
}

int main() {
    pid_t pid;  // To store process ID

    // Ask user to enter a year
    printf("Enter a year: ");
    scanf("%d", &year);

    pid = fork();  // Create a child process

    if (pid < 0) {
        // If fork fails
        perror("fork failed");
        exit(1);
    } else if (pid == 0) {
        // This is the child process
        signal(SIGUSR1, handle_signal);  // Set signal handler for SIGUSR1

        while (1) {
            pause();  // Wait for signal from parent
        }
    } else {
        // This is the parent process
        for (int i = 0; i < 5; i++) {
            sleep(5);             // Wait for 5 seconds
            kill(pid, SIGUSR1);   // Send signal to child process
        }

        // Wait for the child process to finish
        wait(NULL);
        printf("Parent: Sent 5 signals. Exiting now.\n");
    }

    return 0;
}

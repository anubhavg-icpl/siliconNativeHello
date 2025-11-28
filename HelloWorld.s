// HelloWorld.s
//
// Description: Assembler program to print "Hello World!" to stdout
//              for Apple Silicon (ARM64/AArch64)
//
// Note:        X0-X2 - Parameters to UNIX system calls
//              X16   - Mach system call function number
//

// Provide program starting address to linker
.global _main
.align 2

// Setup the parameters to print hello world and execute it
_main:  mov X0,  #1          // Use 1 for StdOut
        adr X1,  msg         // Print Hello World string
        mov X2,  msg_len     // Length of Hello World string
        mov X16, #4          // MacOS write system call
        svc #0               // Call MacOS to output the string

// Setup the parameters to exit the program and execute it
        mov X0,  #0          // Use 0 for return code
        mov X16, #1          // MacOS terminate program
        svc #0               // Call MacOS to terminate the program

// Define the Hello World string and calculate length
msg:    .ascii  "Hello, ARM64!\n"
        msg_len = . - msg

# c-practicing

These are my small C practice programs. Each folder has one little program I wrote while learning C: adding two numbers, the area of a circle, changing fahrenheit to celsius, a hello world, a poem, the marathon distance in kilometers, and the sine of a number.

The marathon folder has two versions of the same idea, because I practiced it twice. I kept both.

To build them all, I run make in this folder, then run a program like ./build/add and type what it asks for. On Windows I can also compile one file by hand with gcc, for example gcc add/add.c -o add.exe, then run add.exe. The sine program also needs -lm at the end on Linux.

To check everything still works, I run make test. It builds all the programs and checks their answers, like 3 + 4 = 7 and 212 fahrenheit = 100 celsius.

Compiled files like .exe are not saved in this repo anymore, because I can always build them again from the .c files.

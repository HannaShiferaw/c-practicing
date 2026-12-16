CC = gcc
CFLAGS = -Wall -Wextra -std=c11

PROGRAMS = build/add build/circle build/fahrenheit build/fixTheCode build/poem build/marathon build/marathonInYards build/sine

all: $(PROGRAMS)

build:
	mkdir -p build

build/add: add/add.c | build
	$(CC) $(CFLAGS) -o $@ $<

build/circle: circle/circle.c | build
	$(CC) $(CFLAGS) -o $@ $<

build/fahrenheit: fahrenheit/fahrenheit.c | build
	$(CC) $(CFLAGS) -o $@ $<

build/fixTheCode: fixTheCode/fixTheCode.c | build
	$(CC) $(CFLAGS) -o $@ $<

build/poem: fixTheCode/poem.c | build
	$(CC) $(CFLAGS) -o $@ $<

build/marathon: marathon/marathon.c | build
	$(CC) $(CFLAGS) -o $@ $<

build/marathonInYards: marathon/marathonInYards.c | build
	$(CC) $(CFLAGS) -o $@ $<

build/sine: sine/sine.c | build
	$(CC) $(CFLAGS) -o $@ $< -lm

test: all
	@echo "3 4" | ./build/add | grep -q "the sum of 3 and 4 is 7"
	@echo "2" | ./build/circle | grep -q "12.566360"
	@echo "212" | ./build/fahrenheit | grep -q "100.00"
	@echo "100" | ./build/fahrenheit | grep -q "37.78"
	@./build/fixTheCode | grep -q "hello world"
	@./build/poem | grep -q "memory away"
	@./build/marathon | grep -q "42.185"
	@./build/marathonInYards | grep -q "42.185"
	@echo "0.5" | ./build/sine | grep -q "0.479426"
	@echo "all tests passed"

clean:
	rm -rf build

.PHONY: all test clean

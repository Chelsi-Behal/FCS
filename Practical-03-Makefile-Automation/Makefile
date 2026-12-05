CC      = gcc
CFLAGS  = -Wall -Wextra
OBJS    = main.o add.o sub.o mul.o

calc: $(OBJS)
	$(CC) $(CFLAGS) -o $@ $(OBJS)

%.o: %.c calc.h
	$(CC) $(CFLAGS) -c $<

run: calc
	./calc

clean:
	rm -f *.o calc

.PHONY: run clean

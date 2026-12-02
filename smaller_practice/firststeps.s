.text 
addi t0, zero, 7 # a = 7 
addi t1, zero, 5 # b = 5
addi t2, zero, 3 # c = 3

add t3, t0, t1 # a + b
sub t3, t3, t2 # new value for t3, a + b (from above) - 3 (t2)

# Arguments for printf 
addi a0, zero, 1
addi a1, t3, 0 # a1 = t3 + 0, since I need a constant for addi 

ecall # printf 

# we load our new line character AFTER printing our 9
li a0, 11 
li a1, '\n' 

ecall 

addi a0, zero, 10 # to exit the printf, go to a0 and exit it with 10

# -> to remember: a0 is my argument for my syscalls. that means that my could write something like this, 
# in comparision to li a1, '\n' : 

# addi a0, zero, 11 -> print_char
# addi a1, zero, 10 -> here 10 doesnt mean that im exiting. It means, that I'm giving the ASCII character 10 to my print_char 

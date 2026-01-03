addi  x31,x0,5 # x31 = 5
add  x7,x31,x0 # x7 = 5
addi x5,x0,4   # x5 = 4
sub  x6,x31,x5 # x6 = 1
and  x8,x5,x6 # x8 = 0  
or  x9,x8,x5 # x9 = 4
xor  x10,x6,x0 # x10 = 1
sll x11,x5,x10 # x11 = 8
srl x11,x11,x10 # x11 = 4
slt x12,x11,x7 # x12 = 1
#sltu t3,t4,x0
sra x12,x12,x6 # 12 = 00000000
#addi  x31,x6,0
andi  x13,x11,4 # x13 = 4
ori x14,x13,1 # x14 = 5
xori  x15,x13,-1 # x15 = -5
slli x16,x10,2 #x16 = 4
add x16,x15,x16 #x16 = -1
srli x17,x14,1 #x17= 2
slti x18,x16,-2 #18 = 0
#sltiu t3,t4,-256
srai x19,x18,16 #x19 = 0
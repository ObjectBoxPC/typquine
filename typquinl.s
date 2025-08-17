# 16-bit mode
.code16

# Duplicate the following: First instance is used as code and second instance is used as data
.rept 2

# Set AH to 0x40, then save value on stack (lower byte AL is somewhat arbitrary)
pop %ax
xor $0x404B, %ax
push %ax

# Set DX to 0x0135 (start address of data)
xor $0x417E, %ax
push %ax
pop %dx

# Set CX to 0x0035 (data length)
and $0x4035, %ax
push %ax
pop %cx

# Set BX to 0x0001 (file handle; 1 = standard output)
and $0x4141, %ax
push %ax
pop %bx

# Set SI to 0x247F (value to subtract; somewhat arbitrary)
xor $0x247E, %ax
push %ax
pop %si

# Set DI to 0x012B (address of code to modify)
xor $0x2554, %ax
push %ax
pop %di

# Modify code
sub %si, (%di)
inc %di
inc %di
inc %di
sub %si, (%di)
inc %di
inc %di
sub %si, (%di)

# Set AH to 0x40 from stack, push again for later use
pop %ax
push %ax

# Code to modify (0x4C 0x46 will become 0xCD 0x21, or int $0x21)
dec %sp
inc %si

# Set AH again because the previous call sets AX to the number of bytes written
pop %ax

# More code to modify (0x4C 0x46 0x4C 0x45 will become 0xCD 0x21 0xCD 0x20, or int $0x21 followed by int $0x20)
dec %sp
inc %si
dec %sp
inc %bp

# Dummy byte to make length odd so BX can be set using AND with length
push %cx

.ascii "\r\n"

.endr

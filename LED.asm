# Assembly written for CPE 4280 at Cal Poly, Fall 2026

.text
li s0, 0x11000020 # Set LED address
li s1, 256 # Set final counter value
li s3, 100000 # Set large loop final counter value
j RESET

RESET: li t1, 1 # Set increment value
li t0, 1 # Set counter variable
j LED

LED: li t2, 0 # Set loop counter variable
lw t3, 0(t0)# Put counter in LED address
sw t3, 0(s0)
add t0, t0, t1 # Increment counter
add t1, t1, t1 # Increment increment var

__BIGLOOP: addi t2, t2, 1 # Loop for waiting time
blt t2, s3, __BIGLOOP

# Is counter larger than final?
ble t0, s1 LED # If not, return to above
j RESET # If yes, reset and restart
# Assembly written for CPE 4280 at Cal Poly, Fall 2026

.text
	li s0, 0x11000020 # Set LED address
	li s2, 256 # Set final counter value
	j RESET

RESET:	li t0, 0 # Set counter variable
	li t1, 1 # Set increment value
	j LED

LED:	sw t0, 0(s0)# Put counter in LED address
	add t0, t0, t1 # Increment counter
	add t1, t1, t1 # Increment increment var
	# Is counter larger than final?
	ble t0, s2 LED # If not, return to above
	j RESET # If yes, reset and restart
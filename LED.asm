# Assembly written for CPE 4280 at Cal Poly, Fall 2026

.text
	li s0, 0x11000020 # Set LED address
	li s1, 0x11000080 # Set UP button address
	li s2, 256 # Set final counter value
	li s3, 1 # Set button compare value
	li s4, 10000 # Final count for the debouncer
	j RESET

RESET:	li t0, 0 # Set counter variable
	li t1, 1 # Set increment value
	j LED

LED:	sw t0, 0(s0)# Put counter in LED address
	add t0, t0, t1 # Increment counter
	add t1, t1, t1 # Increment increment var
	jal BUTTON # Wait for a button press
	# Is counter larger than final?
	ble t0, s2 LED # If not, return to above
	j RESET # If yes, reset and restart

BUTTON: # This was copied and modified from my software final. It is my code.
		li t2, 0 # Debouncer counter
	CONF:	lw t3, 0(s1) # Debouncing section. It is not foolproof as the program sometimes will skip when pressing the button, but it works much better with this than without this.
		bne t3, s3, CONF # Branch back if the button is not pressed
	LETGO:	lw t3, 0(s1) # Load button
		beqz t3, NO_RES # If there is not a 0 registered, restart the counter and check again
		addi t2, zero, 0 # Restart the debouncer counter. Should only come here if we need to restart the counter (a zero was not registered)
		j LETGO # Go back to check if the button was let go
	NO_RES:	addi t2, t2, 1 # Increment debouncer counter
		bne t2, s4, LETGO # If we did not register 0 500 times, restart
	ret

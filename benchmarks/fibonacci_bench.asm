# --- Initialization ---
addi $s0, $zero, 0       # F(0) = 0
addi $s1, $zero, 1       # F(1) = 1
addi $s2, $zero, 10      # N = 10 (target count)
addi $s3, $zero, 0       # Loop counter i = 0
addi $s4, $zero, 0       # Base memory pointer (byte address 0)
addi $s5, $zero, 1       # Constant 1 (used in Halt branch check)

# --- Store Base Cases in Data Memory ---
sw   $s0, 0($s4)         # mem[0] = 0
sw   $s1, 4($s4)         # mem[1] = 1
addi $s4, $s4, 8         # Advance memory pointer to mem[2] (addr 8)
addi $s3, $s3, 2         # i = 2

# --- Main Fibonacci Loop (8 Iterations: i = 2 to 9) ---
 LOOP: beq  $s3, $s2, DONE      # Exit loop when i == 10 (Branch Stall on i=2, Flush on i=10)
add  $t0, $s0, $s1       # $t0 = F(i-2) + F(i-1)
sw   $t0, 0($s4)         # mem[i] = $t0  --> Tests EX-to-EX Forwarding to Store Data
lw   $t1, 0($s4)         # $t1 = mem[i]  --> Load from memory
add  $s1, $t1, $zero     # $s1 = $t1     --> Tests Load-Use Stall (1 cycle) + MEM-to-EX Forward
sub  $s0, $s1, $s0       # $s0 = old $s1 --> Tests EX-to-EX Forwarding ($s1)
addi $s4, $s4, 4         # pointer += 4
addi $s3, $s3, 1         # i++
  j    LOOP                # Jump back to LOOP --> Tests Jump Flush (IF.Flush)

# --- Jump Trap Instruction (Must be Flushed every iteration) ---
       addi $t2, $zero, 99      # TRAP: If Jump Flush fails, $t2 becomes 99

# --- Completion & Halt Loop ---
 DONE: addi $t2, $zero, 1       # Set completion flag $t2 = 1
 HALT: beq  $t2, $s5, HALT      # Infinite self-loop --> Tests Branch Stall + ForwardAD + Branch Flush

# --- Branch Trap Instruction (Must be Flushed continuously) ---
       addi $t3, $zero, 88      # TRAP: If Branch Flush fails, $t3 becomes 88
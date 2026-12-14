`timescale 1ns / 1ps

module MIPS_Pipelined_tb;

    reg clk;
    reg reset;

    // Instantiate Top Module
    MIPS_Pipelined uut (
        .clk(clk),
        .reset(reset)
    );

    // Performance Counters
    integer total_cycles;
    integer stall_cycles;
    integer flush_cycles;
    integer retired_insts;
    real    cpi;
    integer k;

    // Clock Generation: 10ns period (100 MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Reset & Timeout Control
    initial begin
        reset = 1;
        total_cycles  = 0;
        stall_cycles  = 0;
        flush_cycles  = 0;
        retired_insts = 0;

        #12;
        reset = 0;

        // Safety timeout after 500 cycles
        #5000;
        $display("ERROR: Simulation Timeout!");
        $stop;
    end

    // Cycle-Accurate Performance Monitoring
    always @(posedge clk) begin
        if (!reset) begin
            total_cycles = total_cycles + 1;

            if (uut.StallF) begin
                stall_cycles = stall_cycles + 1;
            end
            else if (uut.FlushD) begin
                flush_cycles = flush_cycles + 1;
            end

            // Count non-NOP instructions advancing from Decode to Execute
            if ((uut.InstrD != 32'd0) && !uut.StallD) begin
                retired_insts = retired_insts + 1;
            end

            // Check completion: $t2 (reg 10) == 1 and PC reached Halt (0x54)
            if ((uut.id_stage.reg_file.registers[10] == 32'd1) && (uut.if_stage.PCF == 32'h00000054)) begin
                // Wait 4 cycles to let final instructions drain
                repeat (4) @(posedge clk);

                cpi = (total_cycles * 1.0) / retired_insts;

                $display("\n########################################################");
                $display("         BENCHMARK EXECUTION SUMMARY (FIBONACCI)        ");
                $display("_________________________________________________________");
                $display("Dynamic Instruction Count (IC) : %0d", retired_insts);
                $display("Total Clock Cycles             : %0d", total_cycles);
                $display("Stall Cycles (Data/Branch)     : %0d", stall_cycles);
                $display("Flush Cycles (Branch/Jump)     : %0d", flush_cycles);
                $display("Effective CPI                  : %0.4f", cpi);
                $display("--------------------------------------------------------");
                $display("Data Memory Verification (First 10 Fibonacci Numbers):");
                for (k = 0; k < 10; k = k + 1) begin
                    $display("  mem[%0d] = %0d", k, uut.mem_stage.dmem.memory[k]);
                end
                $display("Trap Registers Check ($t2=%0d, $t3=%0d - must be 1 and 0)",
                         uut.id_stage.reg_file.registers[10],
                         uut.id_stage.reg_file.registers[11]);
                $display("########################################################\n");
                $stop;
            end
        end
    end

endmodule

/**
 * @file sub.sv
 * @brief The source file defining the sub SystemVerilog module for lesson_02
 *
 * Copyright (C) 2026 Cade Weinberg
 *
 * This program is free software: you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the Free
 * Software Foundation, either version 3 of the License, or (at your option)
 * any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT 
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or 
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along with
 * this program. If not, see <https://www.gnu.org/licenses/>.
 *
 */

module sub (
    input clk,
    input reset_l
    );

    // example counter/flop
    reg [31:0] count_c;
    always_ff @(posedge clk) begin
        if (!reset_l) begin
            /*AUTORESET*/
            // AUTORESET? all caps? that has to mean something to 
            // verilated or systemverilog.
            // "beginning of autoreset for uninitialized flops"
            count_c <= 32'h0;
            // "end of automatics"
        end
        else begin 
            count_c <= count_c + 1;
            if (count_c >= 3) begin
                // "This write is a magic value the makefile uses to make sure
                // the test completes successfully."
                // This must be in the manual.
                $write("*-* All Finished *-*\n");
                $finish;
            end
        end
    end

    // an example assertion
    always_ff @(posedge clk) begin
        AssertionExample : assert (!reset_l || count_c < 100);
    end

    // example coverage analysis
    cover property (@(posedge clk) count_c == 3);

endmodule

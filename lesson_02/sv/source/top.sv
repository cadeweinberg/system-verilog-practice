
/**
 * @file top.sv
 * @brief The source file defining the top SystemVerilog module for lesson_02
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

module top (
    // declare some signals so we can see how I/O works
    input clk,
    input reset_l,

    input [1:0]  in_small,
    input [39:0] in_quad,
    input [69:0] in_wide,

    output wire [1:0]  out_small,
    output wire [39:0] out_quad,
    output wire [69:0] out_wide
    );

    // connect up the outputs, using some trivial logic
    assign out_small = ~reset_l ? '0 : (in_small + 2'b1);
    assign out_quad  = ~reset_l ? '0 : (in_quad + 40'b1);
    assign out_wide  = ~reset_l ? '0 : (in_wide + 70'b1);

    // and an example submodule
    // @question does AUTOINST do anything here?
    // or is it just a comment?
    // @question/observation
    // we just use the submodule? like, no import or include or
    // path management? the submodule must be searched automatically,
    // and found by filename, otherwise, how does verilated or the 
    // system verilog compiler know where to find the submodule "sub"?
    sub sub (/*AUTOINST*/
        .clk (clk),
        .reset_l (reset_l));

    initial begin
        if ($test$plusargs("trace") != 0) begin
            $display("[%0t] Tracing to logs/vlt_trace.vcd...\n", $time);
            $dumpfile("logs/vlt_trace.vcd");
            $dumpvars();
        end
        $display("[%0t] Model running...\n", $time);
    end

endmodule



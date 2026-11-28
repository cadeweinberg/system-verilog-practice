/**
 * @file add_tb.sv
 * @brief The source file defining the testbench for the add module for 
 * lesson_04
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

module add_dut(add_if.DUT aif);
    add dut (
        .a   (aif.a),
        .b   (aif.b),
        .cin (aif.cin),
        .c   (aif.c),
        .cout(aif.cout)
    );
endmodule



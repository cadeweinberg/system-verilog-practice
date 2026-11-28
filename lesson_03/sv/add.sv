
/**
 * @file add.sv
 * @brief The source file defining the add module for lesson_03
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

// alright, so what are we going to do? 
// do we need to clock the fmadd?
// do we need a reset signal?
// is this combinatorial or sequential logic?
//
// well, what I know is that we want to take two 32 bit integers, and output
// one 32 bit integer. (maybe we can parametrize the module to take a
// configurable width integer, though that is beyond my skill level)
//
// let's see what happens, when we just take in some inputs, and output some 
// outputs.
//
// so the full adder needs to signal carry and sum, such that it may be
// combined to form larger adders. we could write one 8 bit adder logic,
// then when instanciating them we could combine N of them to create
// 8, 16, 32, 64, etc. bit adders.
//
// I have a question, is the adder combinatorial or sequential or is that 
// a choice? could it be either and still work?
//
module add (
        input logic cin,
        input logic a,
        input logic b,
        output logic c,
        output logic cout
        );

    always_comb begin
        c = a ^ b ^ cin;
        cout = (a & b) | (b & cin) | (a & cin);
    end

endmodule


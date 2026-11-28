
/**
 * @file add_if.sv
 * @brief The source file defining the interface to the add module for
 *      lesson_04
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

interface add_if ();
    logic cin;
    logic a;
    logic b;
    logic c;
    logic cout;

// the device under test (DUT) sees cin, a, b as inputs and cout, c as
// outputs. i.e. it reads from cin, a, b and writes to cout, c.
    modport DUT (
        input cin, a, b,
        output cout, c
    );

// the testbench (TB) sees cout, c as inputs and cin, a, b, as outputs 
// i.e. it reads from cout, c, and writes to cin, a, b,
    modport TB (
        input cout, c,
        output cin, a, b
    );
endinterface


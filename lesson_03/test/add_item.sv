
/**
 * @file add_item.sv
 * @brief The source file defining the transation for a single test of the add
 * module for lesson_03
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

class add_item;
    bit cin;
    bit a;
    bit b;
    bit c;
    bit cout;

    function new(bit cin = 0, bit a = 0, bit b = 0);
        this.cin  = cin;
        this.a    = a;
        this.b    = b;
        this.c    = 0;
        this.cout = 0;
    endfunction

    function void display();
        $display ("cin = %b, a = %b, b = %b, c = %b, cout = %b",
                cin, a, b, c, cout); 
    endfunction
endclass;


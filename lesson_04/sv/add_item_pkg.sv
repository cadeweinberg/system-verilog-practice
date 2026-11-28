
/**
 * @file add_item.sv
 * @brief The source file defining an uvm item for the add module for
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

`include "uvm_macros.svh"

package add_item_pkg;
    import uvm_pkg::*;

    class add_item extends uvm_sequence_item;
        `uvm_object_utils(add_item)

        bit a;
        bit b;
        bit cin;

        function new(string name = "add_item");
            super.new(name);
        endfunction
    endclass
endpackage

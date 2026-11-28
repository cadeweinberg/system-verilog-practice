/**
 * @file add_pkg.sv
 * @brief The source file defining the test package for the add module for 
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

`include "uvm_macros.svh"

package add_pkg;
    import uvm_pkg::*;
    import add_item_pkg::add_item;

    class add_test extends uvm_test;
        `uvm_component_utils(add_test)

        virtual add_if vaif;

        function new(string name, uvm_component parent);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            if (!uvm_config_db#(virtual add_if)::get(this, "", "vaif", vaif))
                `uvm_fatal("No viaf", "add_if was not configured")
        endfunction

        task run_phase(uvm_phase phase);
            add_item_pkg::add_item item;
            logic [1:0] expected;

            phase.raise_objection(this);

            for (int i = 0; i < 8; i++) begin
                item = add_item_pkg::add_item::type_id::create("item");
                {item.a, item.b, item.cin} = i[2:0];

                {vaif.a, vaif.b, vaif.cin} = {item.a, item.b, item.cin};
                #1ns;

                expected = {1'b0, item.a} + {1'b0, item.b} + {1'b0, item.cin};

                if ({vaif.cout, vaif.c} !== expected)
                    `uvm_fatal("ADD_MISMATCH",
                        $sformatf("a=%b b=%b cin=%b cout=%b c=%b expected=%b", 
                        item.a, item.b, item.cin, vaif.cout, vaif.c, expected))
            end

            `uvm_info("ADD_PASS", "Checked all 8 input combinations", UVM_LOW)
            phase.drop_objection(this);
        endtask
    endclass
endpackage;



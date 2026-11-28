/**
 * @file main.cpp
 * @brief The source file defining the main subroutine for lesson_03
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

#include <bitset>
#include <print>
#include <memory>


#include <verilated.h>

#include "Vadd.h"

int main(int argc, char **argv) {
    const auto ctxp = std::make_unique<VerilatedContext>();

    // we are debugging a single module that is just going to perform 
    // a fused multiply add operation. I think we are safe to make it 
    // single threaded.
    // additionally, any argument that can be set by the user, we can just 
    // leave as default. Especially since we have no reason to set them to any 
    // particular value.
    //
    // well, we might need to add 
    // `ctxp->randReset(2);`
    // to provide the randomized input signals on reset
    // and, we might need to add 
    // `ctxp->traceEverOn(true);`
    // to have verilated actually trace our code.
    // though, 
    //
    // The generated main from verilated includes 'debug' 'traceEverOn'
    // etc. there must be a good reason for calling it in the main driver.
    //
    ctxp->debug(0);
    ctxp->randReset(2);
    ctxp->traceEverOn(true);
    ctxp->threads(1);
    ctxp->commandArgs(argc, argv);

    const auto add = std::make_unique<Vadd>(ctxp.get(), "add");

    // The truth table for a full adder is as follows
    // A   B   CIN  |  COUT  C |     in     | out
    // -------------|----------|------------|-----
    // 0   0   0    |   0    0 |  0 + 0 + 0 |  0
    // 0   0   1    |   0    1 |  0 + 0 + 1 |  1
    // 0   1   0    |   0    1 |  0 + 1 + 0 |  1
    // 0   1   1    |   1    0 |  0 + 1 + 1 |  2
    // 1   0   0    |   0    1 |  1 + 0 + 0 |  1
    // 1   0   1    |   1    0 |  1 + 0 + 1 |  2
    // 1   1   0    |   1    0 |  1 + 1 + 0 |  2
    // 1   1   1    |   1    1 |  1 + 1 + 1 |  3
    //
    // in order to verify that the full adder is meeting the specification we 
    // need to run through the full range of inputs and compare them against 
    // the full range of outputs. ensuring that each input meets each output
    // correctly.
    // 
    // Thus, the goal for this fil becomes a full verification of the
    // functionality of the full adder we just created.
    //
    // we need an efficient way of specifying all permutations of the three 
    // input variables to the full adder. we could walk from 0 to 7 in binary,
    // and treat the individual bits as the state of each input.

    std::println("[ {} ]   a   b   cin   |  cout   c   |   value", 
                 ctxp->time());
    std::println("[ {} ]-----------------|-------------|--------",
                 ctxp->time());

    for (uint32_t index = 0; index < 8; ++index) {
        const std::bitset<32> input = index;
        add->cin = input[0];
        add->a   = input[1];
        add->b   = input[2];

        add->eval();

        std::bitset<32> output;
        output.set(0, add->c);
        output.set(1, add->cout);

        uint32_t cin  = input[0];
        uint32_t a    = input[1];
        uint32_t b    = input[2];
        uint32_t c    = output[0];
        uint32_t cout = output[1];
        uint32_t value = output.to_ulong();

        std::println("[ {} ]   {:b}   {:b}   {:b}     |   {:b}     {:b}   | \
   {:d}",
                   ctxp->time(), add->a, add->b, add->cin, add->cout, add->c,
                    value);

        ctxp->time(ctxp->time() + 1);
    }

    add->final();

    Verilated::mkdir("logs");
    ctxp->coveragep()->write("logs/coverage.dat");

    ctxp->statsPrintSummary();
    return 0;
}



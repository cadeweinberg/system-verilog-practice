
/*
 * @file main.cpp
 *
 * @brief the main cpp file for lesson_01
 *
 * SPDX-License-Identifier: GPL-3.0-or-later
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

#include <memory>

#include <verilated.h>

#include "Vtop.h"

int main(int argc, char **argv) {
    const std::unique_ptr<VerilatedContext> vctx =
        std::make_unique<VerilatedContext>();

    vctx->commandArgs(argc, argv);

    const std::unique_ptr<Vtop> top =
        std::make_unique<Vtop>(vctx.get(), "TOP");

    while (!vctx->gotFinish()) {
        top->eval();
    }

    top->final();

    return 0;
}



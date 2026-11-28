# @file CMakeLists.txt
# @brief The top level cmake file for lesson_04
# 
# Copyright (C) 2026 Cade Weinberg
#
# This program is free software: you can redistribute it and/or modify it under
# the terms of the GNU General Public License as published by the Free Software
# Foundation, either version 3 of the License, or (at your option) any later
# version.
#
# This program is distributed in the hope that it will be useful, but WITHOUT 
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
# FOR A PARTICULAR PURPOSE. See the GNU General Public License for more 
# details.
#
# You should have received a copy of the GNU General Public License along with
# this program. If not, see <https://www.gnu.org/licenses/>.
#

cmake_minimum_required(VERSION 3.22)
cmake_policy(SET CMP0144 NEW)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARN_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

project(lesson_04)

set(SV_SOURCE_DIR ${PROJECT_SOURCE_DIR}/sv)
set(UVM_SOURCE_DIR ${PROJECT_SOURCE_DIR}/../uvm/src)

find_package(verilator REQUIRED HINTS $ENV{VERILATOR_ROOT} ${VERILATOR_ROOT})

add_executable(lesson_04)

verilate(lesson_04
    COVERAGE
    TRACE_VCD
    INCLUDE_DIRS
        ${SV_SOURCE_DIR}
        ${UVM_SOURCE_DIR}
    VERILATOR_ARGS
        -Wall
        -Wno-fatal
        --x-assign unique
        --x-initial unique
        --main
        --timing
        --timescale 1ns/1ps
        --vpi
    SOURCES
        ${UVM_SOURCE_DIR}/uvm.sv
        ${UVM_SOURCE_DIR}/uvm_pkg.sv
        ${SV_SOURCE_DIR}/add_if.sv
        ${SV_SOURCE_DIR}/add_item_pkg.sv
        ${SV_SOURCE_DIR}/add_pkg.sv
        ${SV_SOURCE_DIR}/add.sv
        ${SV_SOURCE_DIR}/add_dut.sv
        ${SV_SOURCE_DIR}/add_tb.sv
    TOP_MODULE
        add_tb
    PREFIX
        Vadd_tb
)

target_compile_definitions(lesson_04 PRIVATE
    VL_TIME_CONTEXT
    VERILATOR
)

target_sources(lesson_04 PRIVATE
    ${UVM_SOURCE_DIR}/dpi/uvm_dpi.cc
)




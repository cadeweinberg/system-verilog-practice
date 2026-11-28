# @file CMakeLists.txt
# @brief The top level cmake file for lesson_02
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
cmake_policy(SET CMP0074 NEW)
cmake_policy(SET CMP0144 NEW)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

project(lesson_02)

find_package(verilator REQUIRED HINTS $ENV{VERILATOR_ROOT} ${VERILATOR_ROOT})

add_executable(lesson_02)

target_sources(lesson_02 PRIVATE
    ${PROJECT_SOURCE_DIR}/cxx/source/main.cpp
)

target_compile_options(lesson_02 PRIVATE
    -Wall
    -Wextra
    -Wconversion
)

verilate(lesson_02 
    COVERAGE     # adds code coverage to the verilated files,
                 # @note: see also verilog/systemverilog code coverage
                 # (ref: --coverage-line --coverage-toggle --coverage-expr
                 # --coverage-fsm --coverage-user)
    TRACE_VCD    # enables VCD tracing (ref --trace-vcd)
    INCLUDE_DIRS # adds directories to verilators search paths.
                 # @note: this sounds a lot like -I with c/c++
        ${PROJECT_SOURCE_DIR}/sv/source/
        ${PROJECT_SOURCE_DIR}/sv/include/
    VERILATOR_ARGS 
        -Wall              # enable extra lint warnings
        --x-assign unique  # assign "X's" to whatever is best for performance
                           # see also --x-assign unique +verilator+rand+reset+2
                           # +verilator+seed+<value>
                           # for initial value randomization with specifyable
                           # seeds, for finding reset bugs in the code. This 
                           # requires printing the rng seed for reproducability
                           # such that the bug may be fixed.
        --x-initial unique # initializes variables using a rng. same as 
                           # -x-assign, just for variables, not "X's". 
                           # @note "Controls the two-state value that is 
                           # substituted when an explicit X value is 
                           # encountered in the source." I'm thinking this 
                           # means we can "assign" a variable in a given 
                           # SystemVerilog file/module with a value "X"
                           # and this means, "indeterminate on reset"
                           # thus, the state of the value is not known when 
                           # hardware is reset, so the logic must be resilient
                           # to that sort of flux when reset occurs. This 
                           # also probably extends to bootup proceedures.
                           # given that an initial-boot looks a lot like a 
                           # reset from an electrical perspective.
    SOURCES
        ${PROJECT_SOURCE_DIR}/sv/source/top.sv
)

target_compile_definitions(lesson_02 PRIVATE
    VL_TIME_CONTEXT
)



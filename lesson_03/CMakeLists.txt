# @file CMakeLists.txt
# @brief The top level cmake file for lesson_03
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
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

project(lesson_03)

find_package(verilator REQUIRED HINTS $ENV{VERILATOR_ROOT} ${VERILATOR_ROOT})

add_executable(lesson_03)

target_sources(lesson_03 PRIVATE
    #${PROJECT_SOURCE_DIR}/cxx/main.cpp
)

# @note: we see a lot of signed/unsigned comparisons in the 
# verilated source. It would be nice to filter that output.
target_compile_options(lesson_03 PRIVATE
    -Wall
    -Wextra
    -Wconversion
)

# in order to write tests, we want to write a testing environment. There 
# already is a production quality testing environment; uvm. we can use this
# environment to develop tests for our modules in a setting that allows for
# growth. This does mean we need to do some legwork to get started with our
# first, somewhat trivial testing environment. (a full adder unit). however the
# techniques learned will help build the core of what we will be doing as we 
# move forward towards the goal. a risc-v soc. a project that large is going to
# require a test suite that is just as large. so it's good to get comfortable 
# with testing and formal verification early.
#
# My current thoughts. verilator can provide a main file when given the 'main'
# argument, it does not drive any inputs. do we need inputs driven if the 
# test benches are doing that for us? hmmm.
# 

verilate(lesson_03
    COVERAGE
    TRACE_VCD
    INCLUDE_DIRS
        ${PROJECT_SOURCE_DIR}/sv/
        #${PROJECT_SOURCE_DIR}/../uvm/src
    VERILATOR_ARGS
        -Wall
        --x-assign unique
        --x-initial unique
        --main
        --timing
    SOURCES
        ${PROJECT_SOURCE_DIR}/sv/add.sv
        #${PROJECT_SOURCE_DIR}/../uvm/src/uvm_pkg.sv
)

target_compile_definitions(lesson_03 PRIVATE
    VL_TIME_CONTEXT # disable legacy vl_time_stamp
)



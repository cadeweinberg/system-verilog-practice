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

find_package(verilator REQUIRED HINTS $ENV{VERILATOR_ROOT} ${VERILATOR_ROOT})

add_executable(lesson_04)

verilate(lesson_04
    COVERAGE
    TRACE_VCD
    INCLUDE_DIRS
        ${PROJECT_SOURCE_DIR}/sv/
    VERILATOR_ARGS
        -Wall
        --x-assign unique
        --x-initial unique
        --main
        # TODO: investigate --timing parameter
    SOURCES
        ${PROJECT_SOURCE_DIR}/sv/add_tb.sv
)

target_compile_definitions(lesson_04 PRIVATE
    VL_TIME_CONTEXT
)





/**
 * @file main.cpp
 * @brief The source file defining the main subroutine for lesson_02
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

#include <verilated.h> // for verilated "common" subroutines

#include "Vtop.h" // for the verilated user code, 
// @note that the "V" prefix can be specified
// also @note that top comes from the fact that the source file
// is named "top.sv" 

int main(int argc, char **argv) {
    
    // Create a logs directory. for the traces of the programs execution.
    // This is useful to place here, instead of making a global "logs" 
    // directory. As the logs can be somewhat unique to a build of the 
    // verilated code. due to the fact that mkdir will run in the cwd
    // of the exe, which means that the logs directory will be placed into
    // the build folder. (which is also already ignored by the gitignore)
    Verilated::mkdir("logs");

    // "Construct a VerilatedContext to hold simulation time, etc.
    // Multiple modules (made later below with Vtop) may share the same
    // context to share time, or modules may have different contexts if
    // they should be independent from each other."
    //
    // When this says "share time" does it mean multiple clock sources being
    // used in a single project? 
    // oh, and also when we have multiple "top" modules which exist
    // in the same "verilated" call/module/project each module
    // will have it's own context, or they can all share a context?
    // @question what are the implications of this?

    const auto ctxp = std::make_unique<VerilatedContext>();

    // "set debug level, 0 is off, 9 is highest presently used
    // may be overridden by commandArgs argument parsing"
    // question: This means that the call to "commandArgs"
    // at the later point will cause the context's state to 
    // change. I'm wondering about "threads", 
    // "peak number of threads the model will use (e.g. match the --threads
    // setting of the Verilation)" 
    // 
    // is threads something that will also be overriden by commandArgs?
    //
    //
    ctxp->debug(0);

    // Peak number of threads the model will use
    // (e.g. match the --threads setting of the Verilation)
    ctxp->threads(1);

    // RandomizationResetPolicy
    // see "verilated.h"
    // "0=all 0s, 1=all 1s, 2=random"
    // random number can be set with "+verilated+rand+<value>
    ctxp->randReset(2);

    // verilator must compute traced signals
    // @note: this must mean that setting "TRACE_VCD"
    // is not enough to cause the verilated code to actually 
    // initiate the trace. That makes sense, TRACE_VCD can cause 
    // the emission of trace statements in the generated code, which
    // can be guared by a conditional, only when the guard is passed 
    // does the trace actually get emitted/called/written.
    ctxp->traceEverOn(true);

    // is the rng in cmakefiles? for the +verilator+seed+<value> generation
    // since it's an argument, we need to generate the seed outside of the 
    // program call.
    // Pass arguments to the verilated context. This allows the user
    // to change the state of the code being run. This needs to be called 
    // before you create any model.
    ctxp->commandArgs(argc, argv);

    const auto top = std::make_unique<Vtop>(ctxp.get(), "top");

    top->reset_l = !0;
    top->clk = 0;
    top->in_small = 1;
    top->in_quad = 0x1234;
    top->in_wide[0] = 0x11111111;
    top->in_wide[1] = 0x22222222;
    top->in_wide[2] = 0x3;

    while (!ctxp->gotFinish()) {
        ctxp->timeInc(1);

        // TOggle a fast (time/2 period) clock
        top->clk = !top->clk;

        // "toggle control signal on an edge that doesn't correspond
        // to where the controls are sampled; in this example we do
        // this only on a negedge of clk, because we know reset is 
        // not sampled there."
        if (!top->clk) {
            if (ctxp->time() > 1 && ctxp->time() < 10) {
                top->reset_l = !1; // assert reset
            } else {
                top->reset_l = !0; // deassert reset
            }

            top->in_quad += 0x12;
        }

        // evaluate the model
        // (if you have multiple models being simulated in the same 
        // timestep then instead of eval, call eval_step on each, 
        // then eval_end_step on each see the manual.
        top->eval();

        VL_PRINTF("[%" PRId64 "] clk=%x rstl=%x iquad=%" PRIx64 
                  " -> oquad=%" PRIx64 " owide=%x_%08x_%08x\n",
                  ctxp->time(), top->clk, top->reset_l,
                  top->in_quad, top->out_quad, top->out_wide[2],
                  top->out_wide[1], top->out_wide[0]);
    }

    top->final();

    // Coverage analysis (calling write only after the test is known to pass)
#if VM_COVERAGE
    Verilated::mkdir("logs");
    ctxp->coveragep()->write("logs/coverage.dat");
#endif

    ctxp->statsPrintSummary();

    return 0;
}



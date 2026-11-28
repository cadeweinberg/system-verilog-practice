# Testing with UVM and Verilator

## Testing Pattern

The general pattern for testing a system verilog module is built around 5 
components;
- DUT: (D)evice (U)nder (T)est. This is the Verilog/SystemVerilog component
    that is currently being tested. When it is spun in real silicon it is often
    referred to as the DUV, (D)evice (U)nder (V)erification.
- Generator: This component creates randomized inputs, tailored to cause the 
    DUT to exercise all of it's pathways of operation. The inputs generated are 
    passed to the Driver component.
- Driver: This component Drives the DUT by modifying it's inputs and providing
    a clock and reset as necessary. The Driver also passes those same inputs to
    the Scoreboard
- Interface: This component abstracts away the details of the DUTs signals such
    that the Driver can connect to the DUT without having to worry about 
    individual signals.
- Monitor: The Monitor observes the outputs coming from the DUT and passes them
    along to the Scoreboard.
- Scoreboard: The Scoreboard observes the inputs coming from the Driver, and 
    the Monitor, and compares them, if the Actual Values (signals coming from 
    the DUT) match the Expected Values (signals coming from the Driver) match,
    then the test passes. 

Data Flows as:

>             Scoreboard <----------- Monitor
>                ^                     ^
>                |                     |
> Generator -> Driver -> Interface -> DUT

This entire setup is held within an Enviornment component. A Testbench for any
given component can then be written by first starting with the standard 
Environment and specializing it to the DUT. The enables these standard 
components to be reused for each testbench in the project. 


### The Nitty Gritty

#### The DUT

The DUT is the module we want to verify the correct operation of. By way of 
example we are going to see how to put together a correct test environment for
a full adder. 

```systemverilog
module add (
        input logic cin,
        input logic a,
        input logic b,
        output logic c,
        output logic cout
        );

    always_comb begin
        c = a ^ b ^ cin;
        cout = (a & b) | (b & cin) | (a & cin);
    end

endmodule
```

#### The Interface

So, I don't know where to begin, I am choosing somewhat arbitrarily the 
Interface. My reasoning is that this seems like the unit with the least amount 
of surface area within the environment. however, saying that out loud I realize
that because this is such a small DUT, all the components will have a small 
surface area.

okay, the interface unit is defined by a special block in system verilog. 
unsuprisingly `interface`. It is meant to hold all of the logic inputs and 
outputs for a DUT such that the testbench and DUT may interact without knowing
anything about eachother. The first part is easy, much like I already know in 
C, the inputs and outputs to the DUT may be captured by the interface by way of 
storing them in the interface. The second part took me a minute, the Interface 
abstracts the particular device from the testbench by way of the `modport`. The
modport is a declaration of the direction of the signals. Why is the necessary?
Well, because the testbench is going to see the inputs to the DUT as outputs.
or, said another way, the testbench is going to write to the port that the DUT
reads from. And the testbench is going to see the outputs from the DUT as 
inputs. said the other way, the testbench is going to read from the port that 
the DUT writes to.

    TB -> output -> DUT
    TB <- input  <- DUT

    DUT <- input  <- TB
    DUT -> output -> TB

or

    TB -> writes -> DUT
    TB <- reads  <- DUT

    DUT <- reads  <- TB
    DUT -> writes -> TB

so, if we consider a single port, `a`, the TB sees it as an output, a place to 
write. And the DUT sees `a` as an input, a place to read. 

this is written down in systemverilog as:
```systemverilog
interface add_if ();
    logic cin;
    logic a;
    logic b;
    logic c;
    logic cout;

    modport DUT (
        input cin, a, b,
        output cout, c
    );

    modport TB (
        input cout, c,
        output cin, a, b
    );
endinterface
```

## UVM

The UVM is a 

















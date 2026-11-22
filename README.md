# Mastering reactive slaves in UVM

A hands-on lab based on Litterick & Montesano, *Mastering Reactive Slaves in UVM* (SNUG 2016):

https://cdn.prod.website-files.com/63f4bb21bd5303fe472ad00e/649575fcbf99287ba25f20e8_litterick_uvm_slaves2_paper.pdf

## Running the simulation

Requires Vivado's `xvlog`, `xelab` and `xsim` on your `PATH`. Run these from the repo root:

```
mkdir sim
cd sim
xvlog -sv -L uvm -i ../tb/uvm ../rtl/master_DUT.sv ../tb/bus_if.sv ../tb/tb_top.sv
xelab tb_top -L uvm -s top_sim -timescale 1ns/1ps
xsim top_sim -R -testplusarg '"UVM_TESTNAME=slave_base_test"'
```

- Classes in `tb/uvm/` are pulled in with `` `include `` from `tb_top.sv`, so they're not listed on the `xvlog` line. `-i ../tb/uvm` tells `xvlog` where to find them.
- Keep the quotes around the plusarg exactly as written (single quotes outside, double inside). `xsim` is a `.bat` wrapper on Windows, and batch files split arguments at `=`.
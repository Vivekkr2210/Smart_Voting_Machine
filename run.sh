#!/bin/bash

# This script is used to run the application
verilator --binary -j 0 -Wall mux4_1.v decoder2_4.v vote_register.v vote_counter.v smart_voting_top.v smart_voting_top_tb.v \
--top smart_voting_top_tb --timing --CFLAGS "-std=c++20" --trace

cd obj_dir || { echo "obj_dir not found"; exit 1; }


make -f Vsmart_voting_top_tb.mk Vsmart_voting_top_tb || { echo "Compilation Failed" ; exit 1; }


./Vsmart_voting_top_tb || { echo "Simulation Failed"; exit 1; }


gtkwave smart_voting_top.vcd || { echo "No waveform file found"; exit 1; }
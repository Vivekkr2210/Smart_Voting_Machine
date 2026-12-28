# Smart Voting Machine (Verilog RTL)

A modular, synthesizable Verilog RTL design for a 4-candidate **Smart Voting Machine** with synchronous rising-edge button detection, one-hot vote decoding, registered single-cycle vote pulses, and parameterized vote counters. Verified using **Verilator** / **Icarus Verilog** and **GTKWave**.

---

## Features

- **4-Candidate Selection**: Selects between candidates A (`2'b00`), B (`2'b01`), C (`2'b10`), and D (`2'b11`) via a 4:1 multiplexer.
- **Rising-Edge Vote Detection**: Ensures a single held button press (`vote_btn`) registers exactly one vote (`accept_vote = vote_btn & ~vote_btn_prev`).
- **One-Hot Vote Decoding**: Converts the 2-bit selected candidate ID into a 4-bit one-hot vote vector when enabled.
- **Registered Single-Cycle Pulse**: Latches the last cast vote in `registered_vote` and generates a clean 1-cycle `vote_pulse` to trigger the corresponding counter.
- **Parameterized Counters**: Independent `WIDTH`-bit (default `8`) counters for each candidate (`count_A` through `count_D`) with asynchronous active-low reset (`rst_n`).

---

## Architecture

```mermaid
flowchart LR
    SEL["sel[1:0]"] --> MUX["mux4_1\n(candidate_selector)"]
    IDS["Candidate IDs\nA=00, B=01, C=10, D=11"] --> MUX
    BTN["vote_btn"] --> ED["Rising-Edge\nDetector"]
    CLK["clk / rst_n"] --> ED
    MUX -- "selected_candidate[1:0]" --> DEC["decoder2_4\n(vote_decoder)"]
    ED -- "accept_vote" --> DEC
    DEC -- "decoded_vote[3:0]" --> REG["vote_register\n(vote_reg)"]
    ED -- "accept_vote (en)" --> REG
    REG -- "vote_pulse[3:0]" --> CNT["vote_counter\n(vote_counter_inst)"]
    REG --> RV["registered_vote[3:0]"]
    CNT --> OUT["count_A .. count_D\n[WIDTH-1:0]"]
```

### Signal Flow (per vote)

1. `rst_n` goes high to release reset (all internal registers and counters start at `0`).
2. `sel[1:0]` selects one of the four candidates (`A=00`, `B=01`, `C=10`, `D=11`).
3. On the rising edge of `vote_btn`, `accept_vote` asserts high for one clock cycle.
4. `decoder2_4` asserts the corresponding one-hot bit in `decoded_vote[3:0]`.
5. On the next `posedge clk`, `vote_register` captures `decoded_vote` into `registered_vote` and pulses `vote_pulse` high for one cycle.
6. On the following `posedge clk`, `vote_counter` increments the corresponding candidate's count.

---

## Repository Structure

```text
smart_voting_machine/
├── smart_voting_top.v      # Top-level module integrating all blocks + edge detector
├── mux4_1.v                # 4:1 multiplexer for candidate ID selection
├── decoder2_4.v            # 2:4 one-hot decoder with enable
├── vote_register.v         # Registered vote latch & 1-cycle vote pulse generator
├── vote_counter.v          # Parameterized counters for candidates A–D
├── smart_voting_top_tb.v   # Top-level testbench (votes once for each candidate)
├── mux4_1_tb.v             # Unit testbench for mux4_1
├── decoder2_4_tb.v         # Unit testbench for decoder2_4
├── vote_register_tb.v      # Unit testbench for vote_register
├── run.sh                  # Build, simulate (Verilator), and open waveform (GTKWave)
├── waveform.png            # Captured GTKWave simulation waveform
├── .gitignore              # Ignores build artifacts, binaries, and VCD dumps
└── README.md
```

---

## Top-Level Port Reference (`smart_voting_top`)

| Port | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `clk` | Input | 1 | System clock (testbench uses 100 MHz / 10 ns period) |
| `rst_n` | Input | 1 | Asynchronous active-low reset |
| `sel` | Input | 2 | Candidate select (`00`: A, `01`: B, `10`: C, `11`: D) |
| `vote_btn` | Input | 1 | Vote submit button (rising-edge triggered) |
| `count_A` | Output | `WIDTH` | Vote count for Candidate A (default `8` bits) |
| `count_B` | Output | `WIDTH` | Vote count for Candidate B (default `8` bits) |
| `count_C` | Output | `WIDTH` | Vote count for Candidate C (default `8` bits) |
| `count_D` | Output | `WIDTH` | Vote count for Candidate D (default `8` bits) |

**Parameter:** `WIDTH` (default `8`) — bit width of each candidate counter.

---

## Prerequisites

- [Verilator](https://verilator.org/) (tested with Verilator 5.038) with `--timing` and C++20 support
- [Icarus Verilog](https://steveicarus.github.io/iverilog/) (`iverilog` / `vvp`) — optional, for running unit testbenches
- [GTKWave](https://gtkwave.sourceforge.net/) — for viewing `.vcd` waveforms

---

## Getting Started

### 1. Run Top-Level Simulation (Verilator + GTKWave)

Make sure `run.sh` is executable and run it from the repository root:

```bash
chmod +x run.sh
./run.sh
```

`run.sh` performs the following steps:
1. Lints (`-Wall`) and builds the simulation binary with Verilator into `obj_dir/`.
2. Runs `./Vsmart_voting_top_tb`, generating `obj_dir/smart_voting_top.vcd`.
3. Opens the waveform in GTKWave.

> **Note:** To run headless without launching GTKWave, execute the compiled binary directly after building:
> ```bash
> (cd obj_dir && ./Vsmart_voting_top_tb)
> ```

### 2. Run Individual Module Testbenches (Icarus Verilog)

```bash
# 4:1 Multiplexer
iverilog -o mux_sim mux4_1.v mux4_1_tb.v && vvp mux_sim

# 2:4 Decoder
iverilog -o decod_sim decoder2_4.v decoder2_4_tb.v && vvp decod_sim

# Vote Register
iverilog -o vote_sim vote_register.v vote_register_tb.v && vvp vote_sim
```

To inspect the `vote_register` waveform:

```bash
gtkwave vote_register_tb.vcd
```

---

## Simulation Results

### Top-Level Console Output (`smart_voting_top_tb`)

```text
Time: 0 | Count A: 0 | Count B: 0 | Count C: 0 | Count D: 0
Time: 35000 | Count A: 1 | Count B: 0 | Count C: 0 | Count D: 0
Time: 55000 | Count A: 1 | Count B: 1 | Count C: 0 | Count D: 0
Time: 75000 | Count A: 1 | Count B: 1 | Count C: 1 | Count D: 0
Time: 95000 | Count A: 1 | Count B: 1 | Count C: 1 | Count D: 1
- smart_voting_top_tb.v:81: Verilog $finish
```

### Waveform (`waveform.png`)

Each `vote_btn` pulse increments the corresponding candidate counter (`count_A` at 35 ns, `count_B` at 55 ns, `count_C` at 75 ns, and `count_D` at 95 ns) after the one-hot `registered_vote` latches (`1` -> `2` -> `4` -> `8`):

![Smart Voting Machine Simulation Waveform](waveform.png)

---

## Author

**Vivek Kumar**

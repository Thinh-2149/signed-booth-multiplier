# Signed Booth Multiplier

Four radix-2 Booth rounds inspect Q0 and the previous bit. A five-bit accumulator holds the signed intermediate value, including the negation of −8. The final product is available on the fourth round.

[Open the interactive demo](https://thinh-2149.github.io/signed-booth-multiplier/) · [GitHub Actions](https://github.com/Thinh-2149/signed-booth-multiplier/actions/workflows/verify.yml)

## Circuit

```mermaid
flowchart LR
    A["Signed operands"] --> B["Pair decoder"] --> C["Add / subtract"] --> D["Arithmetic shift"] --> E["Signed product"]
```

## Signal interface

| Signal | Direction | Width (bits) | Meaning |
| --- | --- | --- | --- |
| `clk` | in | 1 | Rising-edge clock. |
| `reset` | in | 1 | Active-high synchronous reset. |
| `start` | in | 1 | Load operands when idle. |
| `a`, `b` | in | 4 | Signed two’s-complement operands. |
| `busy`, `done` | out | 1 | Busy covers the four rounds. Done pulses at completion. |
| `product` | out | 8 | Registered signed product. |

Clock and reset are synchronous to the rising edge. Apply reset for at least one rising edge before driving a transaction.

## Experiments and checks

- **-8 × -8.** Inspect four arithmetic shifts. Signed product = 64.
- **-8 × 7.** Inspect four arithmetic shifts. Signed product = -56.
- **0 × -5.** Inspect four arithmetic shifts. Signed product = 0.

The interactive controls run a JavaScript model. Open **Recorded RTL samples** to inspect captured simulator output for the deployed commit. Booth rounds for −8 × 7. All 256 signed operand pairs were also checked.

## Reproduce

Install Icarus Verilog, Yosys, Node.js and Bash. From the repository root run

```sh
bash verify.sh
python3 -m http.server 8000 --directory dist
```

Open `http://localhost:8000/` to explore the locally built page. The self-checking SystemVerilog testbench stops on an incorrect result. Yosys synthesizes the top module and runs `check -assert` on its netlist. The `rtl-verification` artifact includes the VCD waveform, CSV and JSON samples, simulation and synthesis logs, and the synthesized JSON netlist. The final Actions job opens the deployed revision at 390 px, runs all three browser scenarios and validates the source link and recorded samples.

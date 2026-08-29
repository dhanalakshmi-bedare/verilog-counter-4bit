# Verilog 4-bit Up/Down Counter

`en` enables counting. `up=1` counts up, `up=0` counts down. Wraps between 0 and 15.

## Simulate (Icarus Verilog)

```powershell
iverilog -o sim counter4.v tb_counter4.v
vvp sim
```

Expect `ALL TESTS PASSED`.

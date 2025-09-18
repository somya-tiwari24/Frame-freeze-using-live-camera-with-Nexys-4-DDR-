// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Wed Apr 30 16:47:55 2025
// Host        : DESKTOP-UAIE4FH running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub {d:/dsd
//               project/cameraInterfacing/cameraInterfacing.gen/sources_1/bd/frameFreeze/ip/frameFreeze_debounce_0_0/frameFreeze_debounce_0_0_stub.v}
// Design      : frameFreeze_debounce_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "debounce,Vivado 2023.1" *)
module frameFreeze_debounce_0_0(clk, i, o)
/* synthesis syn_black_box black_box_pad_pin="i,o" */
/* synthesis syn_force_seq_prim="clk" */;
  input clk /* synthesis syn_isclock = 1 */;
  input i;
  output o;
endmodule

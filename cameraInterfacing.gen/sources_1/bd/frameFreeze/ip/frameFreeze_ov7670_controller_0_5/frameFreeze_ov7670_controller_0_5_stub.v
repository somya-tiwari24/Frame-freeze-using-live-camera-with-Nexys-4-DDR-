// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Thu May  1 23:07:32 2025
// Host        : DESKTOP-UAIE4FH running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub {d:/dsd
//               project/cameraInterfacing/cameraInterfacing.gen/sources_1/bd/frameFreeze/ip/frameFreeze_ov7670_controller_0_5/frameFreeze_ov7670_controller_0_5_stub.v}
// Design      : frameFreeze_ov7670_controller_0_5
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "ov7670_controller,Vivado 2023.1" *)
module frameFreeze_ov7670_controller_0_5(clk, resend, config_finished, sioc, siod, xclk)
/* synthesis syn_black_box black_box_pad_pin="resend,config_finished,sioc,siod,xclk" */
/* synthesis syn_force_seq_prim="clk" */;
  input clk /* synthesis syn_isclock = 1 */;
  input resend;
  output config_finished;
  output sioc;
  inout siod;
  output xclk;
endmodule

-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Thu May  1 10:45:27 2025
-- Host        : DESKTOP-UAIE4FH running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub {d:/dsd
--               project/cameraInterfacing/cameraInterfacing.gen/sources_1/bd/frameFreeze/ip/frameFreeze_clk_wiz_0_0/frameFreeze_clk_wiz_0_0_stub.vhdl}
-- Design      : frameFreeze_clk_wiz_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7a100tcsg324-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity frameFreeze_clk_wiz_0_0 is
  Port ( 
    clk_out1 : out STD_LOGIC;
    clk_out2 : out STD_LOGIC;
    clk_in1 : in STD_LOGIC
  );

end frameFreeze_clk_wiz_0_0;

architecture stub of frameFreeze_clk_wiz_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk_out1,clk_out2,clk_in1";
begin
end;

--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
--Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
--Date        : Thu May  1 23:05:27 2025
--Host        : DESKTOP-UAIE4FH running 64-bit major release  (build 9200)
--Command     : generate_target frameFreeze_wrapper.bd
--Design      : frameFreeze_wrapper
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity frameFreeze_wrapper is
  port (
    btn_in_0 : in STD_LOGIC;
    clk_in1_0 : in STD_LOGIC;
    config_finished_0 : out STD_LOGIC;
    d_0 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    freeze_0 : in STD_LOGIC;
    href_0 : in STD_LOGIC;
    pclk_0 : in STD_LOGIC;
    sioc_0 : out STD_LOGIC;
    siod_0 : inout STD_LOGIC;
    vga_blue_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    vga_green_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    vga_hsync_0 : out STD_LOGIC;
    vga_red_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    vga_vsync_0 : out STD_LOGIC;
    vsync_0 : in STD_LOGIC;
    xclk_0 : out STD_LOGIC
  );
end frameFreeze_wrapper;

architecture STRUCTURE of frameFreeze_wrapper is
  component frameFreeze is
  port (
    d_0 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    href_0 : in STD_LOGIC;
    vsync_0 : in STD_LOGIC;
    pclk_0 : in STD_LOGIC;
    vga_hsync_0 : out STD_LOGIC;
    vga_vsync_0 : out STD_LOGIC;
    clk_in1_0 : in STD_LOGIC;
    btn_in_0 : in STD_LOGIC;
    config_finished_0 : out STD_LOGIC;
    sioc_0 : out STD_LOGIC;
    siod_0 : inout STD_LOGIC;
    xclk_0 : out STD_LOGIC;
    vga_red_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    vga_green_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    vga_blue_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    freeze_0 : in STD_LOGIC
  );
  end component frameFreeze;
begin
frameFreeze_i: component frameFreeze
     port map (
      btn_in_0 => btn_in_0,
      clk_in1_0 => clk_in1_0,
      config_finished_0 => config_finished_0,
      d_0(7 downto 0) => d_0(7 downto 0),
      freeze_0 => freeze_0,
      href_0 => href_0,
      pclk_0 => pclk_0,
      sioc_0 => sioc_0,
      siod_0 => siod_0,
      vga_blue_0(3 downto 0) => vga_blue_0(3 downto 0),
      vga_green_0(3 downto 0) => vga_green_0(3 downto 0),
      vga_hsync_0 => vga_hsync_0,
      vga_red_0(3 downto 0) => vga_red_0(3 downto 0),
      vga_vsync_0 => vga_vsync_0,
      vsync_0 => vsync_0,
      xclk_0 => xclk_0
    );
end STRUCTURE;

--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
--Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
--Date        : Thu May  1 23:05:27 2025
--Host        : DESKTOP-UAIE4FH running 64-bit major release  (build 9200)
--Command     : generate_target frameFreeze.bd
--Design      : frameFreeze
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity frameFreeze is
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
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of frameFreeze : entity is "frameFreeze,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=frameFreeze,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=6,numReposBlks=6,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=4,numPkgbdBlks=0,bdsource=USER,da_clkrst_cnt=1,synth_mode=OOC_per_IP}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of frameFreeze : entity is "frameFreeze.hwdef";
end frameFreeze;

architecture STRUCTURE of frameFreeze is
  component frameFreeze_blk_mem_gen_0_0 is
  port (
    clka : in STD_LOGIC;
    wea : in STD_LOGIC_VECTOR ( 0 to 0 );
    addra : in STD_LOGIC_VECTOR ( 17 downto 0 );
    dina : in STD_LOGIC_VECTOR ( 11 downto 0 );
    clkb : in STD_LOGIC;
    addrb : in STD_LOGIC_VECTOR ( 17 downto 0 );
    doutb : out STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  end component frameFreeze_blk_mem_gen_0_0;
  component frameFreeze_clk_wiz_0_0 is
  port (
    clk_in1 : in STD_LOGIC;
    clk_out1 : out STD_LOGIC;
    clk_out2 : out STD_LOGIC
  );
  end component frameFreeze_clk_wiz_0_0;
  component frameFreeze_debounce_0_0 is
  port (
    clk : in STD_LOGIC;
    i : in STD_LOGIC;
    o : out STD_LOGIC
  );
  end component frameFreeze_debounce_0_0;
  component frameFreeze_ov7670_vga_0_0 is
  port (
    clk25 : in STD_LOGIC;
    vga_red : out STD_LOGIC_VECTOR ( 3 downto 0 );
    vga_green : out STD_LOGIC_VECTOR ( 3 downto 0 );
    vga_blue : out STD_LOGIC_VECTOR ( 3 downto 0 );
    vga_hsync : out STD_LOGIC;
    vga_vsync : out STD_LOGIC;
    frame_addr : out STD_LOGIC_VECTOR ( 17 downto 0 );
    frame_pixel : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  end component frameFreeze_ov7670_vga_0_0;
  component frameFreeze_ov7670_capture_0_0 is
  port (
    pclk : in STD_LOGIC;
    vsync : in STD_LOGIC;
    href : in STD_LOGIC;
    d : in STD_LOGIC_VECTOR ( 7 downto 0 );
    addr : out STD_LOGIC_VECTOR ( 17 downto 0 );
    dout : out STD_LOGIC_VECTOR ( 11 downto 0 );
    we : out STD_LOGIC;
    freeze : in STD_LOGIC
  );
  end component frameFreeze_ov7670_capture_0_0;
  component frameFreeze_ov7670_controller_0_5 is
  port (
    clk : in STD_LOGIC;
    resend : in STD_LOGIC;
    config_finished : out STD_LOGIC;
    sioc : out STD_LOGIC;
    siod : inout STD_LOGIC;
    xclk : out STD_LOGIC
  );
  end component frameFreeze_ov7670_controller_0_5;
  signal Net : STD_LOGIC;
  signal blk_mem_gen_0_doutb : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal btn_in_0_1 : STD_LOGIC;
  signal clk_in1_0_1 : STD_LOGIC;
  signal clk_wiz_0_clk_out1 : STD_LOGIC;
  signal clk_wiz_0_clk_out2 : STD_LOGIC;
  signal d_0_1 : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal debounce_0_o : STD_LOGIC;
  signal freeze_0_1 : STD_LOGIC;
  signal href_0_1 : STD_LOGIC;
  signal ov7670_capture_0_addr : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal ov7670_capture_0_dout : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal ov7670_capture_0_we : STD_LOGIC;
  signal ov7670_controller_0_config_finished : STD_LOGIC;
  signal ov7670_controller_0_sioc : STD_LOGIC;
  signal ov7670_controller_0_xclk : STD_LOGIC;
  signal ov7670_vga_0_frame_addr : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal ov7670_vga_0_vga_blue : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ov7670_vga_0_vga_green : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ov7670_vga_0_vga_hsync : STD_LOGIC;
  signal ov7670_vga_0_vga_red : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ov7670_vga_0_vga_vsync : STD_LOGIC;
  signal pclk_0_1 : STD_LOGIC;
  signal vsync_0_1 : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk_in1_0 : signal is "xilinx.com:signal:clock:1.0 CLK.CLK_IN1_0 CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk_in1_0 : signal is "XIL_INTERFACENAME CLK.CLK_IN1_0, CLK_DOMAIN frameFreeze_clk_in1_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
begin
  btn_in_0_1 <= btn_in_0;
  clk_in1_0_1 <= clk_in1_0;
  config_finished_0 <= ov7670_controller_0_config_finished;
  d_0_1(7 downto 0) <= d_0(7 downto 0);
  freeze_0_1 <= freeze_0;
  href_0_1 <= href_0;
  pclk_0_1 <= pclk_0;
  sioc_0 <= ov7670_controller_0_sioc;
  vga_blue_0(3 downto 0) <= ov7670_vga_0_vga_blue(3 downto 0);
  vga_green_0(3 downto 0) <= ov7670_vga_0_vga_green(3 downto 0);
  vga_hsync_0 <= ov7670_vga_0_vga_hsync;
  vga_red_0(3 downto 0) <= ov7670_vga_0_vga_red(3 downto 0);
  vga_vsync_0 <= ov7670_vga_0_vga_vsync;
  vsync_0_1 <= vsync_0;
  xclk_0 <= ov7670_controller_0_xclk;
blk_mem_gen_0: component frameFreeze_blk_mem_gen_0_0
     port map (
      addra(17 downto 0) => ov7670_capture_0_addr(17 downto 0),
      addrb(17 downto 0) => ov7670_vga_0_frame_addr(17 downto 0),
      clka => pclk_0_1,
      clkb => clk_wiz_0_clk_out1,
      dina(11 downto 0) => ov7670_capture_0_dout(11 downto 0),
      doutb(11 downto 0) => blk_mem_gen_0_doutb(11 downto 0),
      wea(0) => ov7670_capture_0_we
    );
clk_wiz_0: component frameFreeze_clk_wiz_0_0
     port map (
      clk_in1 => clk_in1_0_1,
      clk_out1 => clk_wiz_0_clk_out1,
      clk_out2 => clk_wiz_0_clk_out2
    );
debounce_0: component frameFreeze_debounce_0_0
     port map (
      clk => clk_wiz_0_clk_out1,
      i => btn_in_0_1,
      o => debounce_0_o
    );
ov7670_capture_0: component frameFreeze_ov7670_capture_0_0
     port map (
      addr(17 downto 0) => ov7670_capture_0_addr(17 downto 0),
      d(7 downto 0) => d_0_1(7 downto 0),
      dout(11 downto 0) => ov7670_capture_0_dout(11 downto 0),
      freeze => freeze_0_1,
      href => href_0_1,
      pclk => pclk_0_1,
      vsync => vsync_0_1,
      we => ov7670_capture_0_we
    );
ov7670_controller_0: component frameFreeze_ov7670_controller_0_5
     port map (
      clk => clk_wiz_0_clk_out1,
      config_finished => ov7670_controller_0_config_finished,
      resend => debounce_0_o,
      sioc => ov7670_controller_0_sioc,
      siod => siod_0,
      xclk => ov7670_controller_0_xclk
    );
ov7670_vga_0: component frameFreeze_ov7670_vga_0_0
     port map (
      clk25 => clk_wiz_0_clk_out2,
      frame_addr(17 downto 0) => ov7670_vga_0_frame_addr(17 downto 0),
      frame_pixel(11 downto 0) => blk_mem_gen_0_doutb(11 downto 0),
      vga_blue(3 downto 0) => ov7670_vga_0_vga_blue(3 downto 0),
      vga_green(3 downto 0) => ov7670_vga_0_vga_green(3 downto 0),
      vga_hsync => ov7670_vga_0_vga_hsync,
      vga_red(3 downto 0) => ov7670_vga_0_vga_red(3 downto 0),
      vga_vsync => ov7670_vga_0_vga_vsync
    );
end STRUCTURE;

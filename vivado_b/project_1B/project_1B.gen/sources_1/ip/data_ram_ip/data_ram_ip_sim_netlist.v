// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue Oct 27 10:02:13 2026
// Host        : LucasXPS running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/lukeb/RISCV-Build/vivado_b/part_b.gen/sources_1/ip/data_ram_ip/data_ram_ip_sim_netlist.v
// Design      : data_ram_ip
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "data_ram_ip,blk_mem_gen_v8_4_12,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_12,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module data_ram_ip
   (clka,
    ena,
    wea,
    addra,
    dina,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [7:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;

  wire [7:0]addra;
  wire clka;
  wire [31:0]dina;
  wire [31:0]douta;
  wire ena;
  wire [0:0]wea;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [31:0]NLW_U0_doutb_UNCONNECTED;
  wire [7:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [7:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "8" *) 
  (* C_ADDRB_WIDTH = "8" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     3.53845 mW" *) 
  (* C_FAMILY = "artix7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "0" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "data_ram_ip.mem" *) 
  (* C_INIT_FILE_NAME = "data_ram_ip.mif" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "1" *) 
  (* C_MEM_TYPE = "0" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "256" *) 
  (* C_READ_DEPTH_B = "256" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "32" *) 
  (* C_READ_WIDTH_B = "32" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "256" *) 
  (* C_WRITE_DEPTH_B = "256" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "32" *) 
  (* C_WRITE_WIDTH_B = "32" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  data_ram_ip_blk_mem_gen_v8_4_12 U0
       (.addra(addra),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[31:0]),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[7:0]),
        .regcea(1'b1),
        .regceb(1'b1),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[7:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[31:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2025.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
YqH9kwIC39+qbZg4PSfFsXuB9k9wnuxNryS/CfnEri6Ci9fSC6fsrQ/T/hnt3u/yolbJ8DJa1Qu6
Qnm24A9jLbA+fu3Nsmm6/rM6a4vU6OfVl/gTFd/CiWDutv6Dhn6Lim4uUNPahoOR/A2Yc4Zo2tdI
kMLO9gn9WlH2l3O2oXs=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
XJYO2VHd/cnMxQd3i7/2qRhl57dl+doEKuhAunQyv3vpGRG/jlNxj8PqrgLoF0HMdqE3qJUVE/oq
kBSapqjVjLDMOrNGQ+Tc6VGsKMZH8FE/TXHQJ/IM5Iuiu2eozEwwVUomF+7cfqn+9OsVsqCONQ1M
g0oRlangiqasJDhhMfnlGGqwAwmgWRGQA6dmhTuua1s8zdvIv540zY6p5au8cAKVhqyyKK7wbxEE
SGuFqX+NYoyRV+rfWCcWM+hJEmnWS8LNAKkd13YE2+17sPYzUdZ23DmTxXK6KlAxKFW27CBySUfg
qdNXp2DSs2KAQYih27pBNMuHfGbM/ATFPWFvxg==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
lYoEi/e8HsDTz6N11EDe/B/iitERmeYndlCklmCluwgb0N4W80JUGVlkd7NlRZHRNhxaNBJPkcjC
n61nO0tb17NwsMwjbY5TF8JWRYTNw1JXCFacvQYrdKv4/7QNQEtwVGiCLxFhOA8aHlWMZIrc2fri
VRMVWaEBcPwCGorlVIM=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
QEw9fEsWFbdX0OQLvYs/gl+zyEOW3ak9TdQVaq+0AXXOT3LIqF7wDxJ6ZBnlf9mNbdsUVH5tAz1o
H8u7ihJl1L3THEvugW+TS8hkvVbEA9rKO2vV15KAj4Lla7UdFT/xDfe79RFarlLI7yGrubjgdoRi
QWy//UKsffG7IWNwmoSuppWiWB4ZHJtkunNyIkm70JPGyZF62VxJg1MTT+5LUbZG5vZjjuHZud9w
xJaKv1tFP/x8RVqLU5gPOqGqTW7/nKO2S+450Vo4D9vAmBVVcXpaL1EbSmCvQ+qJmcQKtf9qYFRV
Zko08hbpHjPxstqvTDro01jRzB8592m4xU2TWA==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
TC7q853CWBPPJgbRfgDV1lmjUwSAtliljShAyNFg8sfRfwDzchthzoSPH1UCHV++E2JXacEKq1lB
UWsNP92U4Xh0/Gu+6esOI0pJb8I+TRTxyBN1I4cRQEfQHcwfhbSdeH3yX9OV3opLEqYmT37hWU+J
zCawYnxVESI0FtRzEXve9gdEWlrKKckrT/hp4mvxxOjvOkOSQBvy0elgUOqh6mEOZl+JnUbsR+Wm
CoZLE1eefMZy3FnVmyDNPv3JPXi88aLXMyimal0MYFkTiS4XJiGT3eAIMIbksehXY+eYi/KFpZWQ
GHpX+lG3UmiWWLwyPakFwKEHbrBc70AlJ2eV9g==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2025.1-2029.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
j9nmCKgjPWNChPbpSW6EWLrMA6oCG2JGPoum8px09v0PEAh0DRXZi0J8HPzXUsZgOEMcKpA7X54u
YFcDDCLAQ+urha/eSPbQYHQh4yGCursxAQ1C6LEyNQ2wJ0eLlO2bJeAl/gof06zqsYVM2lLJVNv5
wao1k2bmgPdfpfY3c9vPD0fSMuZPS41EoRS0cQhO5GTZnKdjxm6tEUL3GnTjB8ynSCIbCJUsMtAX
4FRHNa52gudx5B5fagR+lXgFhE7e++rWTJELr7SYB+r5Es8qZLTpCH8TrQxEkV0rY/+e4sAjNE2D
gHw8GD7VcUtc15B8y1BbVmh29qc8Nd3V2i/miA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
UkCD6I/Vye4qNoNoa3hIexBXG3xyKUJPAHAjIo7UcNVCDXpMQiYEtPDqExZMfiPlJn2nswCYIfIJ
FYWqMCloKSQyyI/7yZ2EtbyWEklb/P5IyZyvGi6hhFUo/JFTb12b4bK0gZPr+bCDdlVQKTx5GVHz
wptdUJO2omSj8axVMPbLRRtVzlJIZ29dTJ2ATXVXAcBxPnFfHRAMnYYKLeeLExX61vQvpqrkLQHm
XG7hpVzJi56gYKAzxa2BLq072OCVpVS70bfWlhlSTVcSlCrUf+EcarEk4FD8+Ih2NCvrqremG6yn
TtcBn8Xr8M/6zhOYvLi6AD6eArDMKA8n+Ccv8A==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
A5y5QVZU8yjPexRVPioSiAGohCHD5DX5FVobuMyhcgQRExLUhPvnnS8HOtxTj/2IapEcz68gFMGG
Hpi+m725u85/om/Vze9pGIW9Mn328Kz2FIg3W5EvGstfGwY+48LiAGAmTR269JS4lJGVYWYOz7Xk
S8cEsFd2m7j8iyKtARJzD90+UdXq/cIIh725jC9i8nbgxB364zddvm1Z/DF3JRw1qFp6GGcuRai1
KNcJ1j8c9wtIgktpsteU3e5+bxHEw8NT3gWXUFYjm00NDq97Jals8Jjktmum2nQxoF7ivPacfEey
gnSF6jRMkTsZObzc30hAhs0CEtc33hZLhPLHSn8pQ0WyvKJLHdd5s2yckgTZtqxC1Sbwe7WEgNXe
ZMX3pIkz+aoXsAL7GBLyVBMVQcyMoF0w8QGAaTe8sqatABwPqXidYRqNROTf62IYcMpV89XYgaTv
EwIn/oni9KOFd2BFVxRZbFGGC4IjvigsTBUijI+Dk6kVnDh240clGcc4

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Omtp+lCaqUx7Z4qdFj2zrN8LpCkit2eX4hlMtig+ielGm/x4FSZkpjoFmiqdKFPi2eg0pg09MSai
XyGH68UzAR7Xrj8f1jlIoUmMKp4GcxfdqfTeuu7kWGOJEP6cvgTjSJFj2gawDv7f4yZcltnK2x0L
e4GW/rBTmGvZtKWb2ahjINLxPuh3dDaSaWdb+zVgbtyrI5FrjxBkq+aOxSjyNsqnCx1L0uWbxnkl
88NbXN3dTaECXHNm/fsleayM5hKis7kTv9BFajJMGy+BhQlmIYpE+F5zchnTTFUFJZCz1sX9Fc8e
HcY7irB8mR3ajdzjUZLBQEMktp096Nheq3U75A==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
hpeBLwN9x2ZFDwroYLlUe5GjjDepHik2l0c2s3/6S7JPCRkzQSyt2V1Ad/JewAs/QNp5SXSbYYB4
rQl0My1LDMF3xw43r0g2IbcyHVpPhGp0W5msuQdF67afnsRv90iJYWLMI3QkYGCTWAzl4HrLxFSg
3z8XZRK670IcxznOrlvgHmIKsvubZrBkuc1EynrVb9Nw16QnIx2rc4WgcEXeFf+4i1RoYLDd3gXK
NFCNMdtaRYUThunFP6Z4ViZ5UnDmKq+IMhd31jTaqIlWOBDxPI1+v5RJYxIyTbn4rxlKR2fNbl5/
z4OUjBTd+1GH3I2OXlqmAOvIhpe2Z2HH7nZu/A==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Mt2RhTSUwEIEWeNARbyL+EdfS1UF6nPaL/fKl/7oO2gina93egwCWDLl1fbBtkfaPco0cu4MJ9K3
OraAsyHRlY+MNShmJ1LzAIA1LjZx4y55lu9dlQqSUXR7AW7wVbkg1864mK+hM/1XygU0jvebKNW9
B7xSER+asLO6pxi0mt7uC2PHxLPAYEszFhmnap82TtbDGdQ2qtyekY+ngs+N2fAdsblxVwJruiMl
e6XJ127M8N1mYwhWU2HtRpBOSnnKoHgD9fG51XK/rhk8DxT66QnX9uLPB+H25eDupBJGi1Y5o6x8
hOwZiSUVlBLh7brfzevh7+eRn+7es6wBas0+3w==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 19760)
`pragma protect data_block
xl0cigZ6R11QEdVgjfrXdPfbXf/DtZwBNTpzMToipSHHq4l6Ib6maCKjG33Uw2HMjYIv/jD1eize
JsU4YH8KAVV/2sGhavOeLTZ689cRKW3TFhPDZBDaO9Kxu7eBOJgsNJWqlnr3yfcCVFUPMEBgD9Zw
a6q0N9eN0s1VmcAg4jq90fSzMKGZtuqB60ptfy6UrWPDOBGC34r2LFtrYHEai2F3Bom92DCD0cx1
QJXFTHxUspxE4ajkEXfn8pFDMho1dQ0H9YO9Z31xO0pxbIa1lT/QsN1AeIm8ozN8MNiqhMTEaIQv
M4u1Es3+goMvqU+Btiy2B0nh0EZjgPqY10298/KUktigWVBnmTZ95V+/K7Yqabqy/+pgB4X22O6Q
VJUsLH/XZnQBGfA1hab36qqUDEbSsbzP6c1munsq+9eczbEmJyNPQwFSvEmManRnAUmjPP50IJpG
IP2aO5ES3L7sFcaV7B8hJumd+3D2aK5O8lhBMFzkleeGzjiLg54iDpnvPWOP1vOCXorf0WOuZG+p
TdTZj847UUeqHJy0APWAUssV2NfhQftgo48jjaUVx9UrtCPJMy7R4zal+47V/VQ51lB1No33rSUY
1sqg93Mktj2cCErAKV1387K2lYW3XhK6KO+N4y7aeX4ZSJEjB0TXx/0L1j+ChHV3FeuK3+ToblG2
D+5pYdF6YLWakYUSl3FEFUOQ/K3EEJDD2LU1RztnZxlz6NSV1czXRTjnOcmHcfszhxkj8+IQy0bK
esWihiwxTdWqqDIqj8Jn6B7aU5h3NFB8Tft5h7YUfXZI0v148Li5Qt98d4H/D3q2rMrkymht4i7F
UK0D8tGVKmXGuzBe6F4buZs86YKdZrIzMZ5Jbg8+zo9Fmg7wz3GeTU7SGT+GWE5E9kIq6mjkYDnw
Fy4Eztsl9NylotV4siZGlnFlPLOzRzx5kL5zNNztqgZaQ582jzp0GHF3b8C87U09+QhjDsTtIQzT
hUtI1wwc/9EXVUZUxseVJBPcs2Oi9ExygjHjuB1az1aS2sQVeVY59c8uT2OMef31M60gjrS9tur7
xJ0u1TrdkQsZ7LJdi92luI8/iKyuUkpR+wAlF3jXQl9SfutYessxRfE2yXc1llvzSITznz/Pau8P
aGdSUGHrKxybJQE7D8K07nBd3MF3Y4UMEJ+E2r0Z5PwOJQgfmRWzMfeju99I16+sLDNeupDsx+S5
4HNMIBOBMdeif2W1xT8j1BOLrhDLJAXa4y7svka5Vhus9v3ZnUkEDrvoLCBcfdZQuZ2iIRxXdjD3
3FiDBu0CahSEUOMcAzAnWT4bAPmPFjGO8S5W5Agj6T4b8nbD40bQi4/vXpterab1zAfbaJsFsKS0
pOvoyFn5O+3H160NcKSm0UKS8m//mTbHd8X/xwa+VvcEvEVOiyaG3gLCzNTrmTikXtayJ1Mm1jmW
wuC1Avyoh+6qWhg6phirhXi/YQCyxP2zbdrbK7tYzGohNtgcSEe1DNuvFyGGdgbBGkXahpWgsG4a
z0A6cKvycyrVyPxmPLwAZRpmT04CVIWibxVOZeiCyD4kduPsS54PfXKiafQJUlgA6v6sNyDXGjF2
YHz3sSunD5o9iYTXSMeJffx4g8K8OAEo2DLmND2vICjwh/9olACrG3y2sFfPv9lf1XjPp93j9ajh
jfDVK3Wnc0UunAVOCr1AouZFks7jx5FSMCfzci/C/rC/OcHxNTKBOLZob9wR3hIjfZ6htphXQ3KT
mCItfpUGceTSHeucU3OjY8Yq24+k4ZgVsMnoKhfZKWFRsK2XeEJg669zaiDyN+DhHC3jvWSvie/r
aOX/krrP1mdd0tL60+1jP2uI/wTxea6jJFwgBf/BhCLWKdrwP2O8os9G9deCdHQ+dxqHzqcFWyXk
tIdbBvDxp2/dVfbKGB97SzTceMcFoYjBY6p/cDTd5j/K08vaYNB1tpg6FzyMrETbt+O9riujpzzz
yfQtKaodW/ClGWwH8On2t2W5t/bOahDFTKm3050FHAdoPATohCvu8lz3J004F3Zw1tICvJO9x/aW
wNC6NTDTiwvgOPYWfu2toGsxiSr/2UpOr9Ev/+owdLkC5Fo/65OMcl3QozJHPzmGmAfTgkKKhDrG
5g1t01yziuSkLhfK3IwaQaP/w3Tz/j9WOZ3M787qPkb0SzsdKusJ7f2o+pcS67SyL14+2l/0bff8
SiVTSnDZptLb0yLZLVzWVp+jq88ykhLthT5eNh3l/lw3nmicNJVDtaZbgPjf95V3WW0OPap/9Y9R
YysqFZ0xceBS5ReKA/C9DTVegNV/67F3S0gidKhMugOuLg75WO2cfyxItZ7QCayKWqznZlOQU7z7
SQQc3JB7xNMXpm+WfyWR6+yXwIOoeaRUSVEYu4D/r/D3N972rXvBGzpyK6PDRegCf7mWtpzx7sp5
PYEc3ZCPxRdVcb0tRER3TV+/gvy/UYkWSRXkG4Od63SWECEgplbtkXDPbHNDRMvknFXLKVpATMNZ
+2ztadLzRErhdMlIrwuU3jUcjG/0bIUQNNcDI4ZhJQf6RXhaqwRH95cEd5+Jtti3Cffx2Vwy9MBr
S7chy7583uenJFmQ+bdp+1NiIS0Ztq5f1XC5lc/ZcLvf9pueLG7zEHjuzH3tbDbeqblTTkySAb+0
EE5mMVAReeL/f0aO/T1+xKsv5u8NFk4JbA2oPZeJX0nKy4IGvOarpn5vzBh3R1uv+aR0MUoGWqYo
qJ4aPjDjEO1gROscQGZry6TPUji6z7QKNanILo1CQQBZxDgh3Gyn7G6o39mp7os5/xgxQ4VRzN/d
EBz5oG65bG2ilFR+kQcjU9z/mw0M+tvTo/HJKChC5HzDN7I5UzMscenVTVIa8wm+boE8aleiP2t+
oI5Z+ZhL3+bq5oYptWBLx20kNZHtF1fkSWlYd/K9W4ZBuDv/H1qyqoQ+AeE6CUPj+BH/TaDqkbt7
+QJn6aYuuqTFTfkUjL0/hAJMMHc2p+3ER8QcBMBajjsP0qcdQXMAC1nWgkTzZtu5C2FV+1yb42cC
5t1gdx6/DCcKE1uQwyuRdFvv3D9wrSZp+xLeBZjiZB1prsBtT6GKVB9pfsZIGLYumC3Q9kdoMWUT
/4sN0i/LahEqwRyQFXhzYOC33ynapCaXuQkyScGHTOgnDhjsYz8GG48SvVE8ai0zy05kdfCuQXH0
q0zsCJ0AYA7l+pgIU9kdGtnhIgHHz7V6eyBVKheu2pEEtp5c2lgZJBgrrqeh54Hv0ePYbvXW/dWM
C+PIAmYnNkUICTE0dpFmidM3bFpakqeO29TTpCEj/iSPmKK6MMT+htMZ5GsnTdS0wJdGVFeEdNNg
hoqUKRhmZFLA9aZQjdW5GPm5HhC8Zl3MfBo448bJtPKPrwzsCeHMYX5jZ89nRfEPfJRh21tGtuqn
OJJldrpNNYXHZex52Mo1nOV7xj9OjNQPPtmHmIG/ttfB69mebg7ZsnSzSAm3qtF0gIdbepDkT5iY
F3S1DJ/TWujjHX+dKy7mJM7YzMMDc2rXGbEAiPjqltH2PnWmwAPk7laburFqZf7W6fT64hp4ucKs
9lyXBKa1WA8iX/8ZcVQcUWrE6ILJ/aWlutrmG9zDY9rBrZ49tFolQbhKd2hfJZn9CnAbCStbp7Pz
/fSYCUhxQcVZ8pbJOPqdnYTUQZScBCjbVSbVE3pbql+7NWiem4ZY33pAJdaezEuw7Uf0Osl//p33
yMUD51YXY/IgZH44TEWfnbGQZ3iia/FdtVRBBre0zFieDjMNhCQ6WdXaKVrgDqc/mJYKwRriWNvm
3ThnTx1cOshGwb2idN/a3bk5RpakWn/tdjdHvKB5zCcodOQQ0DiVq6JjPN/8nLNgoesJD5BWtcPV
rb5fLUeSURa29P4EkFXGYwkBMhbpYyK5GPZBreSK8XlRbGf4VPw8iB4ZqIrmdwWtVY3GzTfdq2Wh
ozII5FUyLf9iro+1BW1fvnSg+uO+LGNSaSDQy4R5MGkiLOwZ4k5NTQldQKIHGQ81hgSDQRP+qi1o
/LLmc+uOz6cWdNfOE0sC5vCC9B5ryhejRAtF4QRVxxuzW35jNbnWtufCP+Cveou7iDTnim8jz3Ba
G8Ny+FC1Z2DIWGKOfuVGsMrnhrvm3d+HI+awe5nObMw/WlcKWGkw2P91n2RX+YzXgZZkkeEr8yt5
WeXCp0PaWf16JlyAkvKj32U+uSM8AmClprSI91d0noU25dDmyN/2JW7+xczdXI4jMyznCOPSuXuP
LQPZlrkVSOr/3O02peQ5SHIQk6Ucg6mW3YhwptgXg1QGTlS8AVFmsCHuh1NikvUXtV9eGmLYh+p9
jGUoTf0VjXo5hKERV5dhXWlswoAMIB5z1mFvW1HlxH5kAWdHy6EZOSLihf2KK5zXthZNsL8ctCMA
CsVdWaz+HfYyOTM+G+KdFldRMJcdWFgTchpDbnhtzmnZANOI5iwRLoF6kcn3qXUaUxOlkOCC3CjO
+pTNuwveDVl+PZhRMfh7oTqeKLH1tNVKgdpqXquH0aBgP8SQBiqQ5eaXA5viH+c8hh1ItP3rLd4j
QAtJFvKcxRLeqhK5+aWe3YKsRnj3BjPv1QeDXzayLw9MsRr81BFDDShExHkcwWCmY1m2M9hWsQ/8
guWrW4NH9YydyLTP71JG9SHZXTpZEK/A/AVRa07Iw/B0KstwRft9LD2gAqR7fLcKlzwwKjwISUdR
PlsQj8lWU4BjmcA3MCiOzGh92Ntt1rkjQw16H4CBWcr6+TB+jfv+ZIyeQQ9meldCMMbvOGX8Z/uG
p3cENSba31lnxousyi/q3utys9ZyK82PCvvL5boBaG4BXQGaRPEfMuRSXbP006PAUby07w6KhtxW
UTRVrOka2Zqd3rBR+nhLCo0qWU7o0Gzt3SAcSn1KObM7duVFYuV+xpF7H0xVFZXDDxPGryQDUv1g
qj8n3gZlD4ynZJIicaa+k1aMyoWbmILaBetx1+tcuf/5xk7AXrzftIJ6AYg4UL50YRgktzC85uSY
zXX+1HhzdTHn82IIAM2f9nFnOe4xgkn5vp62HU4JUbjk4yz+0i16/5o9zy8X/98Gi7GP4UsPOVLx
L0FjYcw1oWvR7CE2FZ3Ig+jnyF6J0OmJiOQChncz2qIlpIaS3YrutTqoLX/cIwRMm7CPbYY0U4SZ
ovB+lEclt/P2BKe7DTzljZjYpU7Y4t6wY4nLbvc3y6awZe0Q6fVKD1j/eMXr1YSEjQext6L1Ubl2
Q27ldBc0nlsJJd4wyzugjBCeLnrmoM7dmSeYVM6sYhovQ5d7FTB620DE7eRcSDshN2g9Tg/a3bwq
Kc7LcY/Zap8Gp8B451GiDMzPHoXIfSy0UuMQEuHBrtP7wqgOSH3L1+nYr29dAiOn0AVrcpMVW9f6
pAjjLm2BHClLxKZGK/idbM4+8wV5/It9eG6qU4bbASn4FiyYNAKbv76NAVK697lFpiRzhv1lYmhy
TVPxnenntiN48E+GkV6WUhLuGfCo7INTJR8mGYEsck8qO2ObZ1wJb+8QiJx9IKII9ZArvQUf+7M4
me6BagN275xzr51TCFEkkR11reUbN1dBWhBx7UhTg2vNMTICyHTV/yR0VsWII5UZe2QpABM3Rain
1L+mWRd1Rz3ck9vPP3nqUiFRmqLZIrU+OSQy5YYBY4pC3zB0ExFl6XFDqYPY820kdETjqa+Yj+Ss
Rjgy0W2WmeggICtMTycEoFnfLUm3XPqaHU+eRN1gLUbaBQADAH0H0rpNNCkN4pNSbGdz51h5vx8x
QIAIYSCZxovTR+Lb8lfsd8Mzu6w36DEh0zl16DDnN/iqNmVCMRtOQTykgRksR43vZh5hME6KO6IH
xRkns/ryEwfN/HjndhUE4U619a4tlwJevW0rirGTU3+OcD6Yb20lmF8u8DSq6l6ydPJxs6VIVMnS
q/P/aJ1bkTgBBPmJYydtxYyAjk50h0PormoCqOoQop6H/mm6iR2Q8WgvKxI2l2nj1+jwQcnpM8Bt
8zgnpmLR1MVJDTqyaFfsfISxt5JTsRJ6RO+icm2GfLNAcm4WWlNeV72LEfFcoqF4P5sowl4QvMbJ
Z5CuMTYGBKF54Rr4mR913gpnG8mYZOXyQuhP6SxMHtOnkmIaX5pzgtJEDuv80A2gN9zC2xdTsaf5
7dg+zZO3Drfva7WHWX4ntnvug0JHA+o7tAzRVx7ZaQqm5l+2GgjBCX2lhSArAFjX899kSjerRT7C
MJ7Vx19HDPzX9crBd8D9rUR85d5p0DesAgeJm3tKHbWBLT73JPzr0FWw7PwK122hQplIlTgqQBj5
wfRDlPejycibAE6gdrnAaIrUmS8sYugHOqdJReayuIaD+Vb0XyrYroc3qS9exDWjtTIjbM6nS156
NqCHOyTYBI4eyKT45LU7/67+gqLuUIsGfW3HZaD1Hu4fdrQ6ZrCoO3vUDmXBgy7Xj00zGcAYmiX9
j90/4Q875Fq5xfMwiLsdPYTgTZGwrEhq8HwBIywsQz59xhyBaYjC2Pva50mQzXeAiSG37tvgzG88
imHYo6EmRTrBrDSoQi/vvX068py2n5Y3bTonnKnze1C9DI0CT1OktWF6r6CqxdNRbocoKfdN4ym2
2C8Yi/Fl7L1l2gBsvsZP1qO9B22E7t8Eb0h1gpdokjCoZMU6sh2pOA64MSjHYEQo20a2UwoPVVNt
dar+9+7HA0TJokcl/+nnhQRQPvzK6OApQS4vZjUB4TnKtOoRI6Y1hIQr+CyN1DMhHRurD69KSnB1
PuZGUdl4G8TRuYJtCCEDNn+ZDpDGadg1Fmp4gzaMf2FnwVumidRI4Vd9v3ajapOCzg3oTIFi2KgU
P06+QcL1/wD1f0zoo8Rt5VbVQGhEhlTOyO1NzmwsCbxJUIiMf/HySvy2QQ348GAu4gAdk6uISYVa
Q5/b5RAw4Cmo/bNJaRGymlgZqWsW5A5+fUmSEH7Nl+3cIQTQC7rD9GIHzYPC9JqgDuddZkpeHSSF
XatVzgD3f5SyaPqL1vKIssBcSK/youX/SbyavkwB/+SN81OdNMvobYQD3rhBAez2HH2yBRFMpTzM
k0cs41B/bl9S2U5FKPxpORREWURBlOp78zXyGh3pXJ8zW3sFg5s8ippX00dEDey7kLde94jK/4x7
Gdqpg6zdMscCzPJ+J8JxipEKj9QCDji6vw6dzNYrbbMb/8K6r5ejRIGkRhiIxeoqD4KeISiOYuDh
eJY5ijfvxDf+mq1HD27gt4DWkhEdqCzgCNeAsuDjHIEAax5EOxvlt1fAQV/QN9GaBZRJfvaesNd6
oS+f1RiOgeABz8aagolbXnms++TFY7AG/vBYVcPTCbJSOwGCSR1F6ZfOHk+K3x5NoCcLqzYji5yY
Sp6JTtUYtqxu6BIoUAKYVvVLD66z4GAsNoWaBBA3fxV+iHXhmz16ICRJIBLBrbomjCMCi7xC6cCv
a/CHarNibpXMZhMOSapambYKomWpIG93JosTpNXSxGENK6qBNgn23/a1F3WUlCX5IMNzk1L88bSy
u6LTW7HHlUNk20B7CQC/tPh3RdtuzfBeZYqoHHoCe2tF1LWlQ52GNsPxLKQwICg2vdH9aKU3GxS4
TChUNdrmaWhxlBhfzGK0qVFpMBPuzV+yXbtpviDJjyP7w2EUEMCkC/qvu43Ex7ryIp09muYyozgW
RTV+xaKfDFvK3jobOw3gj7tnE5rs/9T4WyrPkxzCh5wgNa66uV4PYGGy8FUtihUm31zSxdxmRidP
qz8b1wkAVU1h3djU1EvZmfJrqNnn6wVUETt7QyxBeXy9RObBE3PNlFtvys2OziNfSTPlnkTzEVSf
q+raT3jR8ZhsvheaVdhf4XOWq+ZJp9ujhov0YkvZR/bgMjWa7FV5/Sn3ETge9wDLTNJyY2CyGAS6
ygI/0IF/AlVQn3qAlQzHK64hncj+ByoZc7g2ofy9xIIFD9gVGenQK0yIyi72IM+FEfB+Thpd6Zjf
1qjxXST8Rx+rRTGb/RNpAUxIKvEG18mUHQJD/bQDGZ+VGZQie28Z7QCHuaM1+NlWm/+C2Zl14OYS
OAuBkkJ7SoOFrl8b2hV2zs4Xr4If42DUq3J//z7CrjIYrNRd14dnCIjYaw0i0ZtMa1dWTC7gqjKA
FlYT5/yHpAAiBnTmimJRWy/NDU+Dx3a3IPQNcLkywv4aciy0z1XbVWsuJLbnFNEybkVUiuAtjXi9
hkxopuxB0m6NQ/FTergZPtRYAGB49wfKT4eCeszdaMt4EvlPqvmpAp4uUmnYpLU+rdYc58+ttLEV
m05gnsjTEeaIRMF0h0A7tBwjfPaUqIOOIVbVtLClrjeOV9s6Jz+LSOGR7e+C03IchfZnvPwnpTiB
ArZ8VjPi1DU46EtLNGF1CnxgufJS/PMLKZIXyf3D44w7SBwDhEYkL+jHRy6FfN60JDQzusBri+mc
OQpO9odzQOqv/QCjpKYlChRDwVp4GoM28JDzqU3ArfaX3hLGny4Tv7IzVdVXaTDyEHO5bvocIeU7
PhyJdVjkikPB9NQWkSSrqrbJ84lXU/gom/hTcSbMeOyEf8wI2KMYTZuw89tvsjKb3uQFHktuOIEP
Rp6RHYlX8kMS+e/IjiaK9FQRdZxgHwkT5y76qnuzfI6vpjd2eYenEb3aAESmHsAd6IR+N5eIwLL0
DTIrDksLROZoyBKw5FcRtmOWAllenVQFE+UlS7/gYL9mj9R02SDRUXFQGtIqgK0qOXnhXIySk4ei
DL8FnwXjuqmsR08PSwsd/JpRk3tnn0sRELKsxB5XJjoW5jfT2ciy7t07XkuDrhr+1r8PfuvqTsHy
LSYmB9YHd9M4Cyj2igrKfdVzMMQ4maFJFNwaYOl8bl0FlHUk9PphgRBZ7CdiwlnhgrHKOn0BySFm
/XTG/+DINQ/w2yZgoT0Tj1b1ZfqMna8UhmrbZT0o+Jq9jFBzg6rauSIf+DxNUROCOGe3WGFYALxr
KSUw4AB7LedV/YEHbJzoXJX+cponlOCQsvPwoVI0UNRnypfaHDHHHLuMFCW+91YrI/ldR/tYX1TV
ufOyBQSDKW/2pv3QeBYdCBBrVcxVKxEbRFfwXJLukzEqkBQOc0pD979A7RO+wsGsy8Is9vHE1grO
rVrr4UYyAS7vmGuQXsduiHKN1Yz8sYHyZQySVqZ/wIz04wHnH23FlihyzjlwOvWOtBqsq9YfQESn
O7atpn1y6D+kLPXGd2AR6HdgdBb5c6h11VR6luU9giqTOrrS2fL1Mos/CzD25nuYaAIZB73Mnrh4
roRWZ6LAbcdhuY76QG95zyNv5SYfWO3WqYPIigffQgbDt5sXkmy4NMkPsl4f0iz6ioYcbNruYlRN
W+MmsrfAG1cjMu6SaSGlpLmxulrnFkd2fHhvnimiHgCCDOoniio3LbYyKrn2noezoTaxhcHClGpQ
/16B2F+He6/XELGVjCJww/cYjqH0Hvdi6H04GxjA5clJUxVlsXotZ0bFXyjAqkXVCfq9bV7xoFHz
eKdG78DLfScnZ7NLzgTlvJ9KKV0z1OoE38+aYWkDUlMkzKNrq+a3476uWJoZbUSutNv7Nqks5KWA
LluBDUbdKdn77ct08JpU5M5HQjsnvJWiodrG0hZoorwb4GLcwiax6EFU0CP3EdGgrVxw6+YvaqKo
Od+Pay/1PyaNDluAP6TfLNgt+MWOlSpY9eTk2la2MEu/ziBMGdJsOWD1Xjux634UbBe+xyZeewb7
SSS9SLCSQ7IjerZ3eApE+LhpDiZV9+ngeTuKFqksoGZnCHS+uAmEBoVafZsvwUhH2k+ZOEGnPLpm
AVozAHPUReQE7Ihr+WG59v+phP0vd8oImECUFUmG09FT9tf8MZxnzNiTBjx1Ya3EiZjfkq1IyWtG
G9jLX8xQIRoARkHfapQ+poNle7oHl8DmsnNTLsUOsOsJol4hrdX9hK/z76HxxRrrx3na9Q1BjMNJ
VqyxXshePO5zehKFfxumXhAC8HRrmG4DZbaw7aHTz4urdGNSQU5i8cLy8qyYD0ORM+iSqG350Ch+
Cy7g1KbG6OCzQu0P7sdcfBOjvL+zh0VM1M9v5Yx9zvgXJWKXQB/5qL8Gv0IVczsQ+RYd/eaQ1WNm
8eHOV5bdrUFeMc+uxyttpysGi41iJMClELomJ4lGCRdoIVWym4DBm9j0l3Wg1xAhXodwzEqRdHuw
sEOFdqyThDfCA7gV7w+TUYEMmYIZo2OzljF8l9NekosTIGZyV1Ms+PPFml/3iL/6IkCscXBQiu14
Wq+qjU/vlOCbUPko+zU34A1COAUyarPkfqdFHsUKmwuQkH3jTwMFhSPExiMNsi0FutBQ6SW/Bmjk
+CT/cIYkP8HNmuDx6JQVkwc0e9FqtJ8wNd39rzENbjrN601OtZV/IU5pYSIelmo8iBnNbXW4kR6X
75KVK7VskK7/oCglpRXzeuvH6WYh3tcW1Rg+jo+h51GWvswzcvWfofrfhBBDgB0Ceb5gz204l7oH
13Fhm84C05G/16ZVUw1KS4SUKWxd6uZgQWGXXQ9dwzPivLeUKI9rfu0g32BCS+J7GkC8C/Dzf9Qw
/XG/6bgmOMCcEgPduvoxAkCVjpaTPUCwgbJVt3OxrOn29Z4bpqpI5EgG7n2yXartx1RBdQJyjdbz
PCC2GbzPJ7BMzDqLcBgckLSLIaE7ghfRUFlq2HXTwv60qrRvxGqLEAy2xN3bIyYheknB518F5Cpz
EFbh0/ZCAokgmUmh/PAznC+YrH+NPOgc+9bSKPKKFWz1jKAYlT77J1xaq6PM8GjHebORtcqKVObL
HYKgq+j0M+YJI9FzfcqEGCziUUXGU5rDsW0uSb+EgNTUhhSUxdHHGR+krUgP4oN6bKSDEcWvssTk
Yodf1A4LKtifc7Amfopnivohhexr3bzpy4WBtwRhwWU7DjlzpZGJu2Vp4IPLkX/vCWKMe2Kb1cFg
1l3ZOI9VQTHzll+P0dohrJlIu5LMAMIqgMaNDFdnmVh8qDqTifqUTRh+sWcPgujlid7PIKkG0TR4
OJ2Kr6+083gGRIu+Nrg0273SQrlniYuCWLe+nTv/ZPuHAR47gZrQ8eB1ILqyMRJY5TiBzK6B8cCD
yfCbncWHOhossKhe7bRpyooh6MvsVXnOE4DFSjKCpSZIbQ86W/wEmXcvtzvWbWJaYDsCUj9ASGho
ZNK2PkQ57MEw2acCaNKbJrV5p1QuYzneW7MP+xb9pclrF0riQ5qYAwSJoMc8TMs7Q5WoLgB1OGbE
Wwim7s33tdljx0Fpdu5Rw25WqOhNvHczL8ZNFVBJFhmrXYMDh8t0TpFTQJlyfFgiCCoHZ20Akznj
Oefsfwm+OSGYAlN+xcawK9HIFluAhtcHMAd2lLDBwri3LvUNFnFMfeVmfR+jL34m0o+bHZuLgjlt
YflD1c+D/CKl/Uw7dPDWqFconfUD/c80aI2aUm9XraXrf4AXOxtxL30CV4RmSRKNTckyKkWZb8av
1kdqBWYZU+k/AtfBY1elqHFwyXr2I5EYU9SOfC0M2MXOK2h6NDZgZTrAP78IgPJ4/1kMWqviwMTn
YeCxUZd1zEXN1rzdP6nuQndTfCLRnrYVX4mP/PlMP7ULhTuOuoK0AtscsCEy5wBaDh1GzpoZtN1O
nQF4pPPErbmvbOdXFZxltaUvA/v7U/+DJZIy+wYW+7irfqsqCEH+p+xaUuj0rFchB0p0xIGXAUfz
SQbMMy3+SxSdvItgv7xoJi43kmh5QWW/VjjD7apunjk7EQEuo/0fA1X5K5B7DXEdBEroJMx5fZae
dxU09TDtFtgcdNMLwvwRAwIb5nJ1QC7m9anwQGkNw+RM+dWBjoZjxFraRMhTRlrLsqWNqcoq9Tgn
wJMNT0fsuUH2BPWNyptmr0aCu3Z0Z/mNtZhVVQhdBy9KSE41bKYPoUq8ZBzieX8Klju+AtbKjRs/
C8/VxRcJFti5DeFxpARECjGW7BFffFwcNEausrvwH7EX8ErJwZo4doNNMpjjcZZyKlIAyzEkE8Ax
V/lL/xHkVpkwL71OI8rbJDLp4bIAOkpLQgytUBim+485MOMOSlVKaFRJcCc3xemJulltStnsM2Mj
xvJ7joviGxXvyO9/ZTxjp/WzjaSQtYlj4JHS4c9RtKAhBoF8rxRuOQXS4EugiWwFGo3b6XOvs32x
TspIHZYRqZM7LqXBan9RGuqmz0RYj6jpWIMOcaNbnVQGi1Tj1eCKboE3pZQhBadVzc5noHXXyl5i
6MSjWaCRTlb8x/EdTVlTwXWU1fGPkUhy7fF+W8W87ze+01A34+oZrc79bVaNJfnwvJ0gpjaKTUL8
SixKIbFb3UmvUg67+J/+sGbSncqgMcYP/PHvJIMDKb/iK+82v6CcUyQwOenDDOAn8SwbG/77wqj7
2ONMUohnu02tAmAQFjOyHrUEd9uAoYIYWTuUWvWvz4OuFZCeDQ0e2hLvQKtIyKyiHu7shq73H27C
qwkb6Q9KRLGwQ9LI1EuBxtO9agARqlOZkZJ8UhdSLLrFnfS0p4FYjJPMeVfwztEJ1ZA+Z2cqPhDK
IF8zjPasunObdpw9D7DF2oR6+X0UobG/lhSKRGsCa9rIX0hsMEkYuEUt36d0/hlnH+E6oOWLXthv
RzTPolXmaxjVzpbKD0O+Kt3YjMxbbaKXESmt/ynFQq3NMGwMls4FONsTRfYzVpXozZvCmTKqQJ8k
WFZmNMjdBVZ3XPIxi7PzcwXDL96wCb2XdQP8YOCZst6Cu7zu/AJ6fb968Z7Zo9wGvc8Ofo+hTf2U
DKftEA4cKGjzsusjWEzfOFMDklEFGGmw59JbkHQzZ2BBWzLv6MfPsoCyuDEZgqCKym53hjp7DWLr
Iwn18YkJ7c43pEAeZipVtLlDCYD80NyfQ7w2Po0MDGBuJ/+7BYCNJAxV1Q0+beTfFUQCDLmw0M7X
/ZZFi4GBKis4kR+iZMz4dcBTPTe2PObWFmpP2kANN0Q7gXBdPnIXEdh5s2RBAnPeN/V8Oc7XBUKn
ZvCMua8VnZLFAzfRYJGHn/xkimOtLrswkiCEqDJOD8DrWZ/ELahBNjbaFFH/BCIo4lZq1mUjMdwy
Hb8cI6n9BtxMBS5ATnZCC9xW6YWQioChxO2ytJ3hwKjWYrF45J3iwUnhdfnBYe8EWPezx20vjLgL
kc+nMOCayIuWgPZKBi3CD8wqGOrCsT0IXQCSHYyZYP2yR4AH3P55FSi0a1bp2p7VK6sVJ+c37tuL
DSJlBdxP9U2zlT0px70rrmF+LdDSTo6t1M1AwnQbgnoiZOou+wY7lpvqd0wZO8JesHPcRFKVDKjz
xGfMQOEnU929mq8VREnYHBcd08cn+2B4uquJQ/P2ZeFEKJ/g6w0baQOMK6c54Y7op2t3LaAb7pM4
1ewAdexwYiRyjW8joSy1aCo9y0BGg3JZYD/N8hOpTxu7z2wH2cS+u50haYY1kIhrBFy1256uWBaT
W1r+HkSzYT2Jk6YV1VeBlLKFQuSsqWo6Ome7pWEa84lpfpXJqqttOtV6g7QP2vCldbe5qzcbGavy
ZnfcZcWPX4Kf8xqinnhvOXg0ZqBVIQcMRIAPxhstVfqP8Vd0WG3l/2V0MvNplplu7MxLqTBeMwMn
cWLtC7OyPEdj/1gn1HelSDpya5Aj9BimKL4qkaUxDi0ML6Y8otW0kQuon46SMioswDumxyDXU006
ZajQ5bB616+m2zVecrmmT25IUpwIu2269S88kQYZOvMPOHmTcsT1KBCrAWTsmDdCf176WKF6LJU1
YN6nqmceRVenJVZPSjkFh04fueWIJDtqRuR4kWRIxrEY0ZOYvt3rQzuUqoB5pquZxSDY6IYzU85I
nDfT5irbnYEyV4qhZIRU6XfG51uy7hlIOIQMSFH2M7Un+nDP1DFy67mvHlI4iD7mSrAcLVvj9BA8
B2wsXdzisRkPtr4KXmW6DjVyq3KawR22SGXVYE2QmlW0WELGqE4ssJWD69qLZ6c5PyfzyWblrk1T
V+Ww9wqCcuPKNXUzdLpM1+gsPyR7QBSxR+ZBQwOqlNrKPto1x7EPNhAXAcDQ0Ey4cYYA5KO49Xjb
8lB1sDt80JmnFq11GiXh61qrZrkxRjf0h273k5m5zGVa60eGFeJyIgYOOQFDnb2SQp3ZBRikW1UO
BmAkHuBpstkPdFZrpHONt/JepkOlOiXMu+2FNAk+6EZ3GCc4IZ9Mq8gF7vytYPJLUVxtYN7AH8Jc
2QW4YJ4MZ8Gi0igzNlft15Vyny+y3GEqJ1vLfCbkTw02Q/YP0yzXTwjNlwP5l6p90QJfREjR/UCY
+6Ma3sXErengT9z5BhuVq17H9nkayukSECGwZO6SznzlkmLcDF0cyo+Al3pw+ouoT/h/2gGuv/+n
JTjOZSgdWKMGOqOz39X9vmaoQ067IuNDkUsshi/ujxdpc8pLEQHvTRIfTX0/5zJNvFlTxDTtkIFK
7HASPDLS2LDZNC6LTceMiKibRLcFhGF82F3vnux2C83nA+cV/SmdfZpYCYdOHgu6zIcAFlDb280v
AKUMR9wZDl3fO0AijMm+qcEXrafRFMOfSWh5atjvufOhYZ/SwJ08I/DACJ8oiwcH/72SPPSN+oLR
1eTCKGKxU+Uf7ZBYPZpXA7wqtrT0ScpOp+oFx6T0H3J+2ZI/z0brtyAlS+NyzdEgD9YzhBy60dnk
uFNkaHYiCHM+LySNIdldXou8Sg/zHqXjRt6Gua5sNkUHRIkr+3cYAfNDrIceVrQdX2AsEGeJA9Dp
+kNwQPeiQx7YP9Tll1zFKaa65WM72/o66jX+TYJK1GJjWjwP6odjeq4/M/lgZsBuRSf3gD+MiVUB
sQ1Q/y+ZAOsfBnQ47/69xScoNbPhCl4WkPbEeEtvRA7QbDAC21bGbYrPx//tN0wrFRdRg9TRWFbb
CC+s2Q9Oz6/hSrGWD82qvd2zjSsZyuexP04OobBgL9s0Zdmm9TS4x7hTMXXOBsN9Ju8aUIzYZn3F
P9L4I21wAVcN9n9wZz/0+iKMYr5hxU3mvGummCFfLXRBFHctjgU4HHuBnnK1rhU3eQOtVC/cbq/I
ef8snsc0msZfegkwMZH5ufEqG0XB4Nb2RY1ic76kdNYZ08N3jYPh9VjVRDROuZ43gtSjD0+/8Fda
fY1GF/YcAwbSuFhZVSCoy7qFJQU/yVgQDYs3AAJsb9DitLiUkF9AnNsZImcGTsnm54XmCaO5PUqY
HOI6HVnUKmcpGaZG5J0wQMyftah2pvqCUZ3UGaWEV0HCuDQs9ooDSVIGJMNHl2FxatorUlYPS+Vu
hMyARnbvjmY6iJ7Ccsdc43xxlrMoUD+tAqO0c6nupvijOHTk7kExCyE6DYGlqnQj/QhOo38TMHwe
NeceGmGGUnGkfDJXs58F5Dq+qZfP2z0eSAa2XgRSp0xfx1f99ahTEiOPcjziBMT51b5ldFg3hTps
qgVAWgViv9J4Vxc1S9Wrp7S29lWQE8LD7XytxUbfnUiu9YJhG5gjWYm+bIJnO4F4cgbQ3r4+boF/
44/5LqShvIllVOyY2ZwzOxs1zj4Zq3pihYcI3popxzRkkOZm0FnaF6bcqlVmGizRVttbnL75ymhR
3OGXf/JLy7yWE3UMcd3lnVTdj5qupBaNw9FJ50nCIURcctQIbsk0BQc5kbQTHQ/tr3vHy4PpVLZa
PwutZtbZ/o7UP4/31QmNqE2COCuY/d6VmydjiPQwS5/2XfU/QO6WqZAols0MKQDzsQmy4wMOsrkV
u6YjBgrmJItYOfW5rIPQmJfk/onysjBVvDHkTookYMKxHEC6P0dVvE6Q+vXc/6EMAmFHAKNB1e4c
/3f8jZ7cNFFhd+WxxschxXj63X6sAH9KajELJHMMZXLN+lpoZrWuN5rrHtmlI1iipzZmuvmuhSzk
hR7pyyuJbICS6iz6cDjUqNFEQvaSivYIqgCHz5d9Yb9LCgMxxA8adiSq5yHhnWa7XZMykc02YdW0
CRr1GjYd3Oa0O1FuRZcI1lRZZR5Av1b4ObZj1vxWX5hqnLhszQS//J2L/2/A1mgh3AnsWl0DNlY8
NRywxsN6sFiOXD16W2e/c7izcAeiV6t6tk0gtpkELAW8KLNAUzsJnOVR+P0neUFdb6qXr8bWlXov
+Rp4ZsrAxFrd5LYikkHt2bWVmpUwe4lC0tgtlWwLJyCIqUpFVF0uBxQ83vFkPdFMqDeGsMBvVFZm
mC/S0In8XCz+Wbl4Ixm0S2hgLY+6M7xb4Sxc3WKJwi/SHw6nV4ayvnskO9/KDrecjatzTsV29FCJ
a2WP3hWzvNRQq6zCFcjy4nujuVRoLJcDZBiTOqtSJRpv8LGrIIW78Wcs320kTA5tw71Tiv+o+A9W
5MgJkDVezpKJR+IslCVrbGawzIwrMw91x+ZkgCbBwRZqZrAgfxMRxX0MYUvFFXDoLjrvjIn8wdUR
vBotMHkFQyR0FDRRAo9GtUR6+UVcvNORzymMXjk8lXpLrSklYl8cpDSABbgboz+Kh2ZW3XX7YU8+
Fq5Pz5ctnD4FCFDPUHqhzzaI43JfC9FfilpQUBMULDDgfaBpQrGrjCy/b90SCIobRdCqBG75vHuC
vAor+TENhrlO1UoX1kGxgh9JmR/idyBcVMMILKft2ZmgcmCsV/NcCrAdCCFFRNFH4LFjVoaLaZpi
XjUJX4YVsd1yLQK+bxlg3vVf6YimmL7HzNuNe1wMsYMN8V2Ht1hIhRtDKej00t04nw+x4U2qKATU
Gc7DTgmB5r4EpeYlkm0M85g8bEZOUuvTrJhHRC+cJ9SIg6aFSs7REcVbB57+BUGW8UxEkxk808oy
aJYyRb4c43HocD4uyCJ6FK2zkWquVJdTXZO316WWmrS623f2R9cZ5uuhPdS+JYNSpJP6WMQOmaCq
yQ1mAByst3903r+QG6ngvIkMCoNdigjj/zqka/zKhUQppvHWQTiULOA151kj9A7rQwiQn94MB8WH
ZfZY/mV4wtjnhimaxNG/xu5iKWW24SxwcIDfnc5KWgP+lXdj3yoM/G/jZy8S36bjgzSjLSubxB6c
zpysVMBIq4XQ3RnQ5999iGmbJZyi0SgfnILYINJPMnXSMPtLgWFWdVhQPG+TboyWigIdFNzgCylm
fjCXtKU1ZVWT/lIx3ue90aOlMOxuUh3zeoMUQuaXLn07Kh9kbTwTsgiieRC+6EfAEA692wlK9DoC
a0hOlQXFMx4ULtA5fYA/VfFX9PpXK728jITOG4krrtgdHijhne5taOpyV9i+kAZvWiTt5ONc2/SE
8mHATg71uzGU70CzPhIwzRMj4lm9NJ4Mf0+1ud1V4CDxt2xpbD78i3HCp7NrUN3nME+YXJ//b+rJ
KklGeVt7FAPUasTmmM/Erh4U5FZFD1N5LN5ZhBWBdyTURj5fnJgY0Y2pZoZ0NFwyTOoz7r6W5SBL
hiQ2ZRTVoVLUZWLAbTSsAZ1/8mPqZuzUMpKNqNukd2aRveVIdxc1dHEvSiWkhpO9eg9AKUlCwgv4
5rcXVZUlcLXgTV0kfBLfKZOP9kPZ9+Qd5m7CcSfOcwT6yd1w4Azf/M8GTyW5ebYkcYWHheetEWC8
aMqIVWoJxzaJ96iUjFOjNAtBgS5q608gD3Z5GNHS9G8DmWpu0v2eRPFk8O87TwVkuJBqWwBLDD7m
j/o70yp9Zd0F4e3CWsDNxTBpR/+RRml2Gj2pW9yXOsEnTIpyAvtxgsVA5XaAhBebkST4OuBooxxR
L8EPVp1k/rRqRsUUWhsOpT+ZKGYwnohYKgpGMUnwMB6RUua47FklRqesJx7Lm/bpHzTqFbuj5Cur
GLhIpV51Y/iMtu3xS04l6ZLJX2vICAKoxW/LIUyUZ9R0meqyeaiELFsqy21xFtLquELa2ZnpgSUg
DbFsfZ10YM6P/bHUPqf9G5mJSrEBPhH3V23iHBcs2xvJbSlHH+JuUUhbD8MkXfRiCTwvyj5Gp6kt
ZukHqh3Da5/xRXqWFhvpcaFV22E3xlegC/GeLLoFIgHv/eanQ6+1Nj+jKdI9wyul4UjZdu7MFNOH
aT3XGdMG8xT+RkQpGpiHAfTCvG9Xoa9wQwit2hxEszk4t7cDQr5vRb1WI1+lGIh9U2Z6s1wMxSX8
UCsHIbRkfw7LNgOOL+6GdqIFnWndigtbTU5A32hjH2khq79Ee8/G75zOLf/AmTag6Fui5Op45X3l
ndYMBFw81LaIMnd9JSuYi+k7QDMmsed6QHOXSK78uKjoI9ruE7eWUs4/ckMJkzGZhyAHwWUrwuA6
/uj+UGjn0LA/xIwXGOJtyvGj25WmYwm57Bi2bEH/xG+thdfenZbdn2vDEX4w1CQodoIvwzNmZMBi
PtnmF5HhgjPVahgMWz2NkPm4CwZzYIm3NTrJWDtcN9X01FidpMQ99BQkgbrzdDuSmZ0UrgxHcv1N
6SyKOUQERNrKPJ1yHmDCgqXxPf95OagstQwe/g10TRa/hBFtlNOJ45He3o/Nsh1cKhSr8OK8ZH39
FSK49AsSWoHIbgJZS1Rawkba+dEEApyO+xQ/whOV8XAKCUiDGmpyrpa/s+0zU/kHL00mf5niWvw9
jTtwpYkBNrfVg4lR1Tg+8rLpmDEWLmBzBOpAb7iNQFhxRG/ALZF7Y5MbIsrj4HkF495APXkNZ7Mx
5G3icR443ukFbQSdljCYAyMsHE8YOILsPodD57TnoS2li1jtJenYwbxjJqGxaxRCtDjikpQMkPVE
NH4myVo/hgxw6cC6Wb6vNsvlT7dN1atyPH5gxDcCXr5drsAjlhy5X3KuR13E72GovGObRrU0yRZa
vsTW+rhS7DELZnTSJZOlvWCTX3xIGhT5my8lkKm0UOJHUYfUML5LLt2YETKH/8AV1ttRLAkO3wVS
8hnMwebEe75ISiOROLN1uvCAwHontrvExGTkLTCxESHGomEFad3vnwWgMNw5ihL97iHU4gr8igUO
1dFHJPPP8rJHb4nQr6lLhY398Z11HCQ420alQxrB/GrZxm5qEW20ezV1sRp7KnsD1j9pqL6mQXdj
g6vdj6a56JGkVWHrJXuQuJL+YAjO0XaSolqBq59us8cqxmx+UAA6wCgIs9x1dQw8YroeeF0ohSp8
ce23SkJ+zJSCvOWpN+lThwIw4yhbO8qGBHP3aXZg+1iDOTvc542lKRZO1vCNwulkSldTJ7Q/BqoQ
yhYcbHWhcc1LuQuGvb1XA5Ua4sVq3vXNB8cqa7phJdihpE9h9Pblw7DRXAEACvkiT3l0HF6y7yZv
m1jMExbFGNTswK9LRkrRT1FmYRnCVyevt8c2Z8yW+men4HypkIFe2u9kf98CiptuzDguQcDgpGxf
0jS+o87aTA67gTMDeS0rzLmWF06QQqfKIzfuUYh9Bk+ppJ0pHB444I2toSIQt1nCVOrdqJNiHKxV
syt7Rv33kwJStT3N6jqobhHVUqhQNKeo1doUTzUDG4aQDjc4e3wRWCw+GtCrwwAYGkXgzbbCVIYf
vI3EGyDsNqR4Omi6pp1E8oVqIQuttVEHmyhJFVtO38cT0ZeF5YlLuhcgy0OynzMB2bEFQngv1WKv
UXZy0jJyzE0P9k+16572j7sU59KzfOerX6sk7OckzqKK4x2wSzSw41VIIWwhZ6bBt6BKVVbffIvR
rC491wpQ2s/ZQ+3kdOAdhHbFTQh6P+8docFPnwF3z8p34Mhd+QaSCi7Zy/i/J3rkVyi/bSb4dqU3
gjUIWiuP9oXr4akumSk0GZj7Iiwra2vnsZNcIDemHIgVqZlXJMF/nGXPDUXuUCVxUYHUorpbosHu
ATY4uVoBefURVYG4UibRP+arsIOcxzkjeBk56evll4vPEmiwz1ar+asKBId+FI0jHNB+Q1BbTT0X
XtFR+/DedIKm6Kw8aN0v9GjFYBvWTt1yAoy1dICfRrEb95SmdLU5JMlsTk4Z5H0q2VQ8M7Vu1X9W
3YD336ncLJMgE8Ubpy6fv6BVPbTIrCew41ibQjaGXEZ6ZLQ6frQJkWA4IrPi5Z4yw81cjMrumCLd
o8kSiaR61y99gMcW1umo6MkdqRNqeVUNEv+aytJirYvNgC5nhTuYKD+GZlNvwFJ6NOu48sUdwdll
JS1GkfJTY1LINC/npDtNiSU8bWcdcOrDCh3KoQyMVOnuOc/J0dxTkvS8gEiUr59kpZ56q5YF3Tea
guk9WrBjcuD4HHKeHLjYiiZoGJ4XdOH1yitNIApjHfE5e07dm3Xz+j/BKSPriCc2/m8oSsknfRWS
/+u4MHCKRZ3LLkGEV6jRcr++eCruNN0mLV/6e9sN1wMFjlpf8QsWzZLEtQXrHkDpGPwkfs4ICls3
rpc+upSSUmxBwsvbNB6A5t6GdwIX46Yzh9aX/IoSBCx6reL0E82u3Pgg1YJMU88bZephX9/PQZOw
UqYDxh/4Ms4Mi0HxzNrr8ZIQoB0n4125YF75SCJ1kLJ0X88Tks1FnvEcy1kl9mYSZfPWAoH5rqWV
2UTvrgMJ/02XWQ6yDZhMUOoii+Q7CPCbZ5PCPJBoTsKzGb8VPxopvZ/cr9ZMAf4NRBCH8sUpXTJ4
6/7hNW5MrhUXjkfvBy1Ty08254+uGYH62/p2t7q+SWdGBMU9HcMyZV/nzXtYgE0F3JcQjAXKgMcU
eewro08+JoUIjMHs33RaNePaJ+BLLrYjsRJwgu/i0jF2WD89gP5fVVNsJx5eAyjH07PQb/aD2Loo
2DRHZ7WEi4s+9LbFUZyeyd3d8MrFgbZ+CnaRkvSxUjplerhXOzxoWnQ/bmQOwss6Rjznam9jA8G3
Oj4gsqKSRlxrDsrH3qNA9NdZ6YtFjOJzvbRXYcVZi5l7CI32nge8d8tIMhAkEXlut6PLBhRHBq5E
tOLDR0M5Ur1KqDsbTPobZaOScyxPH9faSs1q7ZWcgn9tJuDqkMzLO/PxVhRUOckJR5EOLhjAeLSe
CspdTLSvjkdH5L6W0mfTJ/aSb8r6jWc23lbqof7NVgsJTMvSYKMVuaNk6HhZB5bORWyXTT7wIs+5
vO0WawdZx2QcA8suk0Df3GzQj9CE3UUOsM4nwFIVUlvO5bSz/j34GUZivnBis05Wka0rsnN7Crif
dUkLt0wktKuT/MoOoZKWEdCCYNZHliF4MyHXmd/hH4ZJAWRfVg0GPljcUY9rWSZPNE4MKimkUBHo
oskYCtxnUM5iJ7+CR24nVbXWVT95bUw2AZG0ohXVZH/lflwXbts4lAlLQILWgOSS0LFnPTnHAGLC
nixRTWJmYGxD7S6SN9cQj4kh3EWt0sIGu5Hn4Q8xbT9y0x8YL6qe9oSooCAe5BRuKeeFN3nRAOuc
UJoDOhc/Q+jFJ18a/73VTGnu0i14ZAkBkzbRqgEvRXfEpL4x7ir/rNn7B5NIipTBJ9eATQjHU7h5
zKHbFcZneJLoZVyuUo/OYBcG00ZaQfXVDS85rwjtfwKF65BNFCZtIJ47w9kiPGmiNnKtvWEHlcMn
3aUmgNisJ68q2LeX2hdvJ0PYIRXJqvzxry1QBN5Shv+VHt3Cs+dHhS8LQiGAqKAhT/cTwLy7CT4t
16+iXHV8MwQxXWdUx96RsErEb54j4CtPjPlhJw86IzT+3KOg592ZrrtL5DWwPOkBDOHsUfWDb2Wn
GrQEIvb6Gj8dBg0/KE087XieQzg8xefhVEBywIrpWHI3B7+zQT0zDvlATX7Lu3x3wRHBGaFJnRYP
24bo8KGiB5NY7hcIFcmcJbLgyy94V7rpf3qmovYk3q+zuDyWHEHQRLpSfyjNwN7xZQupJYzRkONW
FDdm/g1FhSsPoHG3xL3PE9Nj4NpCNkM+AJ36p+ZoskIZDxME2ZsE6TcxU1rF4YIM1BJaMQ+tlWH1
p7zGGowR3Jd3QF4FUk6lXyFUbhVjygApU+5p3XMZe+DaWyw1t3ktriMK8uFOi0RIG84l18Wcg8OK
D6udPsY5JRi4t/G1ccgyBUcJntoc8GAGrUyVkg8sO+gh8T8508XS9QHGw187JBfJ8IlBVfBVBCR2
sPHHp6qrco8CZLit4+PhabBlTLX5eo4p9hFBlplZaoQmpRgfLBPFmOLLk3mopbikfIQtp/nyeV9J
HyzXR/rbZqLQcCbi/zwojFrzJLA05DtyIpcDolkh06c7zWSn/VqY4HuPIxGixaQlcT6O2z35g+p9
dUeqTenWinGfO4aDcI5kMLfl6UBxBK9wy8Pa4hDDK252nDgz+zI4qH5S079nuenxVGOvgR8rMKhx
SOvzhEdpd4xbryG83E3vQ78D3pwAmyi1gUj6p38xBfdtNGF3w6y7Rj8ZMf0Qcw102XmTymGs1oqF
8/sDTtXU8o2bTOd+atNkAjESLAMlKYTltPNz9qhGCke3ULoZNrOc28Ad9fr+/Fdfk/FAzIV5Aqrj
+TUagF7C2xEyHqEY283xw16LipgBaA9xRbRiouDGFz6N6pqB8Bk53mRxBf7Irb1hbfMR6sInj5OV
g9sdnMKoz2eCyRWcYkZ0AGhZ4aP4wYkN+4QKqViiw2t2HGr6oB0OlJkUQteysydypvOesdxFgMNv
Y95zQfmsQmDQq1RELMI4WRitgM83EhI/M9ywGD5RQVIFL0esXEIwnee/0RHKNdiIRGPIe3HyTLCj
Q0j+SX7eZp2o2tfGW8Fki30kxFfk2Eeo+0oO2MeY2t0pqZ8lMt55a9sX2btgaQP6oQ8FpSrj5OEG
tiAqdDb2YdiJfQsu/v0Y5r6CDOMI/l3NiVwKXK2Z+u4v0UHhMUM32LSCjqJsb0+/2se5caNfsseR
hgME5vJ1DFj1ai2sYZD/i95jbB8mEnYSeC8Av12rSuZM6FE2AZaZP26whrSC2Py1/3OMnDTF9uJC
a/UoBe8aa8o0MQofZ4tvSURK+iO5zT45b+aBCGmBu7aU1FWyPkto5Cmy6vQUdODs4ybJ0gD+3aMw
YnbJ/lN/9RzP6Ut82HHOW9hiRRvRdDpm5mX8oEh8/CyY1P8KBN18GtaRteEBZHoN6lkfT5W1Upj5
NpmYDVV0/kTk8GTmMpuGVP1U4fPb1SJqQ3A2TrSUjE5INFis2nFjD1xxzQPn7kdxDEvzJDUGtamI
5eMLk+hNER1WSUF6N/IvVkwTdeEZUNsQT1CwpP9kT0saIywlXXQvmRUcdmT+bGKPUYic6d7rPDc/
RGw//z/B2k90BzhG7AnjVoISAMsp5BE0IuEKjIPeJGYR0Kb1nIur6bOJNaM0qWBrKXS9IrGYeEJh
El3oP9bYs32eKAdGuRzsA1u8zpMzm5RHkuY6H/lin+ioAcO3iXqVeoMCZfW0GXCZ14+6s5o0p0Jc
gv+xBYsXvG86XWH1DNzVE879aYqpi86d2qpTCqa6a8EJgeJao6tk4NmKh7dcG85XAtDkxNrTJAZT
kppLxcxmoOCvggPVs5uLd2gRSzAtLnhiC7bWicRy5GAj4cBBWSqOzUVkm5/9jAKks27ND3NlPx7I
ZoxrOqUcYbCJCNeONHOn9FqY6zh9dF3L/I079ghe703Z2LY8Mbc4lqCkfjNST9IBgvqkWC2xOA8b
nrQYVx8iQ4MiyUcTMJ9YJIdnL+jO46oQ2SzVhSEbgB6f7vrwdP20H2nVcRWmYzx7/B4PX5Ea1hyy
DUipVJF99Ofu5Xx04DRzaR6ZizrpPJ1l0GpMBvvc6ssi0cLrW9lG7AZjvPGzX+RpeVp8HkblBGlO
t0GzJsTt3+U3iq6GPRW3NNSDZ1aGHyfHbzTxFAaOHBqKSrjb90078+tFMOaxxuVV2TVBWhlMjamZ
zosRNEiH3ac7LABsIHz9ovWTJIHuBOsMr1m3c7WvK1cjJ+rytuAhiemRlGGWg7Aj5RSX0J4twjv3
JjBpO83KSegmivx7c0m4J/tTiSVKJPobka5qXf32hOuDaq+8wzEKnoaZTQuZp2O4cbqJVMpuUJYT
Ly5Y5HbzJFpV8Xqf4pHyWdRcIwoQm4ZFI4hcCFz19hiuWO6sx5SaKQu9BvByZpv3jSPNY0ndGk+P
mG62ugvMqbmV+FQYiE8YpX11WWue5EKeaMmpXo/SCfv1nmKuDUniUGeGGXlPLN4iVR9Hndb21gaZ
hms8cbZBFgE291+GlTvvNMgevN92uUsSRZ1VHjdYGMd3szKHIJg6RswM6SflBgyPWY9/O/Yd86mf
vlHscx/6s/nCuhoKT6t6Qj86lGfqdbA9KKY2pqFvPzS02X1pwvWteC5OU0DtGQI8nwCAgFjOqJ/X
4shE7WqLq+odyLhouLhfkDbcQvp8uGTE/pK5kEXwYKhxT0z17TA7pCFPNu1N29SiV5T7pvmAi8aE
Ed8Ud1K8dXZHQDIj+2+rqjokNgwYCYnZ6l068AWq+bsRXcp7JkSIyIbnCu/MQanTjFEisfA4vU48
FSXXMBe9iu8Q3o1+RAXK2pKI31wXHyUUKBEu/4bhvIfDmZZS4kegVpmcvEOXuJBTW4iz0RoA6/D8
Y/TxbAalakrmYs4iSsnGOSvCEu4W76D/tLnGMXQUKS7sDWMd5PouYPtcDKnjVOW2FQg1BZ3drTlW
JHhyQjj/G9wpf0FePb49V5VDvQENCl6j8uwgItbHOjr4xcn5TLgNOupTME0oR4RIm3rDr9YhQJ75
cbvnEXXzjBzuyFN0FeiPrbnk9n7zK0z5rhdPfEd+I9mPoWtO8VDU5CFj/2TkvfDkI5rxfHofH6Dm
4444WZoz2y+yIqwcDOSEXvoVnMaPPipdKS1b6fgv7bkqBq8u5OIrzs90AvJxQMJ94IEUIxmnMnav
dzavPs9uCYdGiFCnYCPm8DtqPu5zFpCz1FKLQRjpAiH4PQ0sBhwyZFfiereNZI3SeU24Gyy1YvWr
ry+iMWNL77F5x4gOXPn7NFUeZKiF6fNhHg28EpLVx82CpciNWwhASbrfzlcE7tfknn7Ebi8298PG
hvEqDHuq0wFzWrx+4QEb9BbfogSNREn5q+ThFPVG5LjUNyCvKtTbmIQ5HhA2FhQHgXvxvWw8BHMh
aNrbg7g4X3aq4lxUp8BcxCl7ypitt23+fHsmm4FsZrlD+8mALigj2IgOkSf8N42mq+mxXwHamLeN
0dYzgOSfipnItNZnvZI3KnBdM8r+AultQtKIqmJkgtY6Var3wXlFCBotrIceSEjc9j3WdPNgnkb1
n2W3Bt4ZEko0wbTwni0YbJ/cfWk/d7+m2nPJsrVPFGNQJRyG/xc35tHnjtrHnLkgciRG8I1ubMV/
E62MxGduvOZGnybyq+oMwtmkuxmbT1xT9daJk3J8BCsGYuZs0w1cSQF/LUrsIcFCzbRg76/r8GUp
kGBNl8wjUw9VKGDqV/bOcCuDLnSrl6bPt82AF8wHrh+q72hP+nKXQaUPdt0wri15vH4e1eQzADGB
EzhgqRBDJl7GIWliZdjnfTV3pB65m6fz/4R56nFA82Vijpm+TEEPNh/B/OjFo2UguROAXaAfgqdM
nWKdpyeHgm572v6xDLqM2qyD6Z2Kytt2nvd2DUTzRq5+BWqjqse7ICz2sEPbS2SaFRe/2wzgRGHY
NONkqH3KAcE+VOndOSNEZzfJ8h2GMLDNcVD3kVuUZY+aEaZqdnI6SSyc54fTrtIlV5+vQUGOYUPz
vGbi7wdJ7/9+8a59r8ms7HE/DiYADE1jzGP0+CdmzmEys+Tx0yL+oAdN4sW2fN9VKVZTEag0N2fk
QGGcCKsVq+2FBLl9QpJgzF6Bww1BwDuAzEWlGBjkrsaX2T7Ak+ooeWkN/P7xp9S9sc44VD3oyeeQ
N73r3OarIpdc9MuZwRnm5jRd2yngqL2SZBRoIL+Z6lJTv/4zjS5eLa5bOnO/bzjVniiit3uaXMIV
6FZz/jn6vPNtO2x0Ae/6PJ95FKjMQ+iatkq+GqgVmny8teAT8gqArt0PuYADYsENMV+yG6SdHQPd
hldRphL5ZdiAxyzwA3A862/sog90XDjuHQbQh+aPer3QpvY8a/U+pL4f1UKmrkdNTyRZCyM8dN48
fUTI0Qe7CCzeWqwCa+5Lc+/xZvsyxuB8PH7x/2Jnam3fLSY0zdi2FUGnNWoXJmBUBNaeMAbHdK68
MOHV6tA3odMU/M7ZfmXLPoUWEoAtjuFtUQ2ieVUvNoYb4BTkBRWcDPmhcow84xXCuCkTgymjNmUW
QGEN6ZaZ1wsTGWBmcvNRWnBtj8ur18icl5Dvd7XRo5NeXM+b76NLvu7iaL8mWojTifWdU8aqi9F1
R9gGfzm3XlK26rdYpd96ml26oq7t9+dPoAfJdX0F8VGOJLmBf6GSzAOAzwwBJPLm5//0fyLaFqMI
ZhQrh9pXCwJ9rl9ekNdLmpFN1SJa0P5C+phTqQLqBgs5XVifCJ1UgiIiXInGtthD9eqHRpYOo0Ul
LdIlRtwmknxitl4djVIKmtf8yRCIQMs1quxotLpAE1Zh2FEHvus=
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif

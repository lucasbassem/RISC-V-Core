// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue Oct 27 10:01:55 2026
// Host        : LucasXPS running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/lukeb/RISCV-Build/vivado_a/part_a.gen/sources_1/ip/data_ram_ip/data_ram_ip_sim_netlist.v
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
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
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

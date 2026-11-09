v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 20 280 80 280 {lab=T1}
N 80 200 80 280 {lab=T1}
N 80 280 80 360 {lab=T1}
N 200 180 200 240 {lab=#net1}
N 200 240 240 240 {lab=#net1}
N 240 280 240 380 {lab=#net2}
N 200 380 240 380 {lab=#net2}
N 600 380 620 380 {lab=T2}
N 360 260 620 260 {lab=#net3}
N 620 300 620 440 {lab=T2}
N 740 280 740 360 {lab=#net4}
N 740 360 760 360 {lab=#net4}
N 740 400 760 400 {lab=#net5}
N 740 400 740 460 {lab=#net5}
N -280 480 620 480 {lab=CIN}
N 480 400 480 480 {lab=CIN}
N 480 260 480 360 {lab=#net3}
N -280 400 80 400 {lab=B}
N -280 160 80 160 {lab=A}
N -100 160 -100 260 {lab=A}
N -100 300 -100 400 {lab=B}
N 600 620 680 620 {lab=COUT}
N 400 600 480 600 {lab=T1}
N 400 640 480 640 {lab=T2}
N 880 380 920 380 {lab=SUM}
C {sky130_stdcells/nand2_1.sym} -40 280 0 0 {name=x1 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/nand2_1.sym} 140 180 0 0 {name=x2 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/nand2_1.sym} 140 380 0 0 {name=x3 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/nand2_1.sym} 300 260 0 0 {name=x4 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/nand2_1.sym} 540 380 0 0 {name=x5 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/nand2_1.sym} 680 280 0 0 {name=x6 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/nand2_1.sym} 680 460 0 0 {name=x7 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/nand2_1.sym} 820 380 0 0 {name=x8 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/nand2_1.sym} 540 620 0 0 {name=x9 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} 400 600 0 0 {name=p1 sig_type=std_logic lab=T1
}
C {lab_pin.sym} 400 640 0 0 {name=p2 sig_type=std_logic lab=T2}
C {lab_pin.sym} 620 380 2 0 {name=p3 sig_type=std_logic lab=T2
}
C {lab_pin.sym} 80 280 2 0 {name=p4 sig_type=std_logic lab=T1
}
C {ipin.sym} -280 160 0 0 {name=p5 lab=A}
C {ipin.sym} -280 400 0 0 {name=p6 lab=B}
C {ipin.sym} -280 480 0 0 {name=p7 lab=CIN}
C {ipin.sym} -280 580 0 0 {name=p8 lab=VDD}
C {ipin.sym} -280 620 0 0 {name=p9 lab=GND}
C {opin.sym} 680 620 0 0 {name=p10 lab=COUT
}
C {opin.sym} 920 380 0 0 {name=p11 lab=SUM
}

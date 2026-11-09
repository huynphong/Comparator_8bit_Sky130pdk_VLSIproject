v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 350 340 420 340 {lab=GT}
N 420 380 470 380 {lab=GT}
N 420 340 420 380 {lab=GT}
N 390 480 420 480 {lab=EQ}
N 420 420 420 480 {lab=EQ}
N 420 420 470 420 {lab=EQ}
N 320 -40 370 -40 {lab=#net1}
N 320 140 370 140 {lab=#net2}
N -220 140 -180 140 {lab=#net3}
N -220 -40 -180 -40 {lab=#net4}
C {FA_1bit.sym} -30 0 0 0 {name=x1}
C {FA_1bit.sym} -30 180 0 0 {name=x2}
C {FA_1bit.sym} 520 0 0 0 {name=x3}
C {FA_1bit.sym} 520 180 0 0 {name=x4}
C {sky130_stdcells/inv_1.sym} -260 -40 0 0 {name=x5 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/inv_1.sym} -260 140 0 0 {name=x6 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/inv_1.sym} 280 -40 0 0 {name=x7 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/inv_1.sym} 280 140 0 0 {name=x8 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/nor4_1.sym} 330 480 0 0 {name=x9 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/inv_1.sym} 310 340 0 0 {name=x10 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/nor2_1.sym} 530 400 0 0 {name=x11 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} 120 140 2 0 {name=p1 sig_type=std_logic lab=SUM2}
C {lab_pin.sym} 120 160 2 0 {name=p2 sig_type=std_logic lab=C2}
C {lab_pin.sym} 120 -40 2 0 {name=p3 sig_type=std_logic lab=SUM3}
C {lab_pin.sym} 120 -20 2 0 {name=p4 sig_type=std_logic lab=C3}
C {lab_pin.sym} 670 -40 2 0 {name=p5 sig_type=std_logic lab=SUM1}
C {lab_pin.sym} 670 140 2 0 {name=p6 sig_type=std_logic lab=SUM0
}
C {lab_pin.sym} 670 -20 2 0 {name=p7 sig_type=std_logic lab=C1}
C {lab_pin.sym} 670 160 2 0 {name=p8 sig_type=std_logic lab=C0}
C {lab_pin.sym} -180 -20 0 0 {name=p9 sig_type=std_logic lab=B[3]}
C {lab_pin.sym} -180 0 0 0 {name=p10 sig_type=std_logic lab=C2}
C {lab_pin.sym} -180 20 0 0 {name=p11 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -180 40 0 0 {name=p12 sig_type=std_logic lab=GND}
C {lab_pin.sym} -180 160 0 0 {name=p13 sig_type=std_logic lab=B[2]}
C {lab_pin.sym} -180 180 0 0 {name=p14 sig_type=std_logic lab=C1}
C {lab_pin.sym} -180 200 0 0 {name=p15 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -180 220 0 0 {name=p16 sig_type=std_logic lab=GND}
C {lab_pin.sym} 370 -20 0 0 {name=p17 sig_type=std_logic lab=B[1]}
C {lab_pin.sym} 370 0 0 0 {name=p18 sig_type=std_logic lab=C0}
C {lab_pin.sym} 370 20 0 0 {name=p19 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 370 40 0 0 {name=p20 sig_type=std_logic lab=GND}
C {lab_pin.sym} 370 160 0 0 {name=p21 sig_type=std_logic lab=B[0]
}
C {lab_pin.sym} 370 180 0 0 {name=p22 sig_type=std_logic lab=CIN}
C {lab_pin.sym} 370 200 0 0 {name=p23 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 370 220 0 0 {name=p24 sig_type=std_logic lab=GND}
C {lab_pin.sym} 270 340 0 0 {name=p25 sig_type=std_logic lab=C3}
C {lab_pin.sym} 270 420 0 0 {name=p26 sig_type=std_logic lab=SUM3

}
C {lab_pin.sym} 270 460 0 0 {name=p27 sig_type=std_logic lab=SUM0

}
C {lab_pin.sym} 270 500 0 0 {name=p28 sig_type=std_logic lab=SUM2}
C {lab_pin.sym} 270 540 0 0 {name=p29 sig_type=std_logic lab=SUM1}
C {lab_pin.sym} 590 400 2 0 {name=p30 sig_type=std_logic lab=LT}
C {ipin.sym} -190 380 0 0 {name=p31 lab=A[3:0]
}
C {ipin.sym} -190 420 0 0 {name=p32 lab=B[3:0]}
C {ipin.sym} -190 500 0 0 {name=p33 lab=VDD
}
C {opin.sym} -120 380 0 0 {name=p34 lab=GT
}
C {ipin.sym} -190 540 0 0 {name=p35 lab=GND}
C {opin.sym} -120 440 0 0 {name=p36 lab=EQ
}
C {opin.sym} -120 500 0 0 {name=p37 lab=LT
}
C {lab_pin.sym} 240 140 0 0 {name=p38 sig_type=std_logic lab=A[0]}
C {lab_pin.sym} 240 -40 0 0 {name=p39 sig_type=std_logic lab=A[1]}
C {lab_wire.sym} -300 140 0 0 {name=p40 sig_type=std_logic lab=A[2]}
C {lab_wire.sym} -300 -40 0 0 {name=p41 sig_type=std_logic lab=A[3]
}
C {ipin.sym} -190 460 0 0 {name=p42 lab=CIN}
C {lab_pin.sym} 420 450 0 0 {name=p43 sig_type=std_logic lab=EQ}
C {lab_pin.sym} 420 360 0 0 {name=p44 sig_type=std_logic lab=GT}

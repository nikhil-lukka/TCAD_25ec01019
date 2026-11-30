# project name
name MOSFET_Copy_Copy
# execution graph
job 10   -post { extract_vars "$nodedir" n10_dvs.out 10 }  -o n10_dvs "sde -e -l n10_dvs.cmd"
job 1   -post { extract_vars "$nodedir" n1_dvs.out 1 }  -o n1_dvs "sde -e -l n1_dvs.cmd"
job 8 -d "1"  -post { extract_vars "$nodedir" n8_des.out 8 }  -o n8_des "sdevice pp8_des.cmd"
job 4 -d "1"  -post { extract_vars "$nodedir" n4_des.out 4 }  -o n4_des "sdevice pp4_des.cmd"
job 6 -d "1"  -post { extract_vars "$nodedir" n6_des.out 6 }  -o n6_des "sdevice pp6_des.cmd"
job 12 -d "1"  -post { extract_vars "$nodedir" n12_des.out 12 }  -o n12_des "sdevice pp12_des.cmd"
job 16 -d "1"  -post { extract_vars "$nodedir" n16_des.out 16 }  -o n16_des "sdevice pp16_des.cmd"
job 3 -d "1"  -post { extract_vars "$nodedir" n3_des.out 3 }  -o n3_des "sdevice pp3_des.cmd"
job 5 -d "1"  -post { extract_vars "$nodedir" n5_des.out 5 }  -o n5_des "sdevice pp5_des.cmd"
job 2 -d "1"  -post { extract_vars "$nodedir" n2_des.out 2 }  -o n2_des "sdevice pp2_des.cmd"
check mos_dvs.cmd 1789107592
check Eqbm_des.cmd 1789106616
check Id_Vds_des.cmd 1789106616
check Id_Vgs_des.cmd 1789106616
check breakdown_des.cmd 1789106928
check global_tooldb 1697803711
check gtree.dat 1789107633
# included files

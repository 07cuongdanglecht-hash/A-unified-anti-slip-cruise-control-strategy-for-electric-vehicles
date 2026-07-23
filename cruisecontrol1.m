clear all
clc

%Cycle ECE
%load UDDS;

%load NEDC.mat;
%idx = CYCL.time >= 780 & CYCL.time <= 1200;
%CYCL.time = CYCL.time(idx);
%CYCL.velocity = CYCL.velocity(idx);
%CYCL.time = CYCL.time - CYCL.time(1);

%load cycle_ECE;
load WLTCclasse2.mat
idx = CYCL.time >= 1000 & CYCL.time <= 1500;
CYCL.time = CYCL.time(idx);
CYCL.velocity = CYCL.velocity(idx);
CYCL.time = CYCL.time - CYCL.time(1);

%thong so bo nguon
Bat.Rint=0.01;
Bat.Qrate=50;
Bat.nbat_seri=88;
Bat.nbat_par=1;
Bat.OCV_data=[3.0, 3.4, 3.5, 3.6, 3.7, 3.8, 3.9, 4.0, 4.1, 4.15, 4.2];
Bat.SoC_data=[0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1];

%thong so bo tranformation
Tran.clarke=[1,-1/2,-1/2;0,sqrt(3)/2,-sqrt(3)/2];
Tran.clarke_inv=[1,0;-1/2,sqrt(3)/2;-1/2,-sqrt(3)/2];
%thong so khoi phan ung
Arm.Rs=12e-3;
Arm.Ld=0.14e-3;
Arm.Lq=0.21e-3;
%thong so khoi Electromechanic
El.we=1;%toc do goc dien dong bo
El.xi_m=0.06;%toc do tu thong rotor
El.p=8; %so doi cuc
%thong so khoi gearbox
Gear.K_gear=6.08;
%thong so khoi Wheel
Wheel.jw=2;%momen quan tinh cua banh xe
Wheel.Reff=0.28;%ban kinh banh xe
Wheel.Kp=3*Wheel.jw/0.01;
%thong so khoi tire
Tire.a1=1.275;
Tire.h=0.5343;
Tire.l=2.55;
Tire.c1= 0.1946;Tire.c2=94.129;Tire.c3=0.0646; Tire.c4=0.003;
Tire.c10=1.2801;Tire.c20=23.99;Tire.c30=0.52;
Tire.c100= 0.05;Tire.c200=306.39;Tire.c300=0;
Tire.Tst=80;
Tire.Ted=160;
Tire.Tst1=135;
Tire.Ted1=138;
Tire.Tst2=180;
Tire.Ted2=185;
%thong so khoi chassis
Chas.M=1422;%khoi luong tong the ca xe va hanh khach
%thong so khoi environment
Env.g=9.81;
Env.pi=1.2041;
Env.Af=2.49;%dien tich mat truoc(m2)
Env.Cd=0.29;%he so can khi dong hoc
Env.Crr0=0.015;%(s2/m2)
Env.Crr1=7e-6;
%thong so bo dieu khien vantoc
V.Kp=11376;%5680;%%Chas.M*0.014^2;
V.Ki=22752;%11388;%%2*0.707*0.1414*Chas.M;
%thong so bo dieu khien dong dien
%thong so bo dieu khien phan ung
Arm.Tres_I=1e-4;
Arm.Kid=(3*Arm.Rs)/Arm.Tres_I;
Arm.Kpd=(Arm.Ld/Arm.Rs)*Arm.Kid;
Arm.Kiq=(3*Arm.Rs)/Arm.Tres_I;
Arm.Kpq=(Arm.Lq/Arm.Rs)*Arm.Kiq;
%thong so bo strategy
Str.Kp_a=0.4;
Str.Ki_a=10.5;
Str.Kp_d=0.4;
Str.Ki_d=15;


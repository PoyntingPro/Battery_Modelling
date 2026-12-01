% Code to plot the Drive Cycles 

clc;
clear;
close all;

addpath("../PlottingLib")

%%

wmtc_ls = load("../Codes/DataBase/DriveCycle/WMTC_low_speed.mat");
wmtc_ms = load("../Codes/DataBase/DriveCycle/WMTC_medium_speed.mat");
wmtc_hs = load("../Codes/DataBase/DriveCycle/WMTC_high_speed.mat");



%%

hfig1 = pub_figure("Width", 20, "HeightRatio", 0.4);


plot(wmtc_ls.time, wmtc_ls.speed);
xlabel("Time in $\mathrm{s}$")
ylabel("Speed in $\mathrm{km/h}$")
ylim([-1 max(wmtc_ls.speed)+0.1*max(wmtc_ls.speed)])
title("Low Speed WMTC")

pub_format(hfig1)
pub_save(hfig1,"../Results/Low_speed_WMTC.pdf",'pdf')


%%
hfig2 = pub_figure("Width", 20, "HeightRatio", 0.4);



plot(wmtc_ms.time, wmtc_ms.speed);
xlabel("Time in $\mathrm{s}$")
ylabel("Speed in $\mathrm{km/h}$")
ylim([-1 max(wmtc_ms.speed)+0.1*max(wmtc_ms.speed)])
title("Medium Speed WMTC")
pub_format(hfig2)
pub_save(hfig2,"../Results/Medium_speed_WMTC.pdf",'pdf')

%%
hfig3 = pub_figure("Width", 20, "HeightRatio", 0.4);


plot(wmtc_hs.time, wmtc_hs.speed);
xlabel("Time in $\mathrm{s}$")
ylabel("Speed in $\mathrm{km/h}$")
ylim([-1 max(wmtc_hs.speed)+0.1*max(wmtc_hs.speed)])
title("High Speed WMTC")

pub_format(hfig3)
pub_save(hfig3,"../Results/High_speed_WMTC.pdf",'pdf')


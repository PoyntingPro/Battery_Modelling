% Preallocates and initializes state/result structs
% Add new outputs of sub-models here when you need them.
% Layout: every cell-level field is (n_cell_series x n_cell_parallel).
% Can also have custom size if requried
% Pack-level and vehicle-level fields are scalars.

% Allows for others to see the design of the variables
function [battery] = structureData(options)

    ns = options.n_cell_series;
    np = options.n_cell_parallel;
    Z  = zeros(ns,np);      % template for cell-level quantities
    O  = ones(ns,np);       % template for quantities that start at 1 (e.g. SoH)
    
    % Time and electrical (cell level) ########################################
    battery = struct();
    battery.time      = 0;      % simulation time [s]
    battery.P         = Z;      % cell power [W]
    battery.P_control = Z;      % power requested by the controller [W]
    battery.I         = Z;      % cell current [A] (+ discharge, - charge)
    battery.U         = Z;      % terminal voltage [V]
    battery.T         = Z;      % cell temperature [K or degC]
    battery.SoC       = Z;      % state of charge [-]
    battery.OCV       = Z;      % open-circuit voltage [V]
    battery.h         = Z;      % hysteresis voltage [V]
    battery.Entropy   = Z;      % entropic coefficient dOCV/dT [V/K]
    
    % Thermal #################################################################
    battery.Q         = Z;      % total heat generation [W]
    battery.Q_irr     = Z;      % irreversible (Joule) heat [W]
    battery.Q_rev     = Z;      % reversible (entropic) heat [W]
    battery.Q_cooling = Z;      % heat removed by cooling/convection [W]
    battery.T_amb     = 0;      % ambient temperature
    
    % Pack level (series/parallel aggregation) ################################
    battery.Pack = struct();
    battery.Pack.U           = 0;   % pack voltage [V]
    battery.Pack.I           = 0;   % pack current [A]
    battery.Pack.P           = 0;   % pack power [W]
    battery.Pack.SoC         = 0;   % mean pack SoC [-]
    battery.Pack.T_max       = 0;   % hottest cell
    battery.Pack.U_cell_min  = 0;   % lowest cell voltage [V]
    battery.Pack.U_cell_max  = 0;   % highest cell voltage [V]
    battery.Pack.Energy_used = 0;   % energy drawn from the pack [Wh]
    
    % Power demand model (drive cycle -> battery power) #######################
    battery.PowerDemand = struct();
    battery.PowerDemand.v         = 0;   % vehicle speed [m/s]
    battery.PowerDemand.a         = 0;   % acceleration [m/s^2]
    battery.PowerDemand.slope     = 0;   % road gradient [rad]
    battery.PowerDemand.F_roll    = 0;   % rolling resistance force [N]
    battery.PowerDemand.F_drag    = 0;   % aerodynamic drag force [N]
    battery.PowerDemand.F_grade   = 0;   % gradient force [N]
    battery.PowerDemand.F_inertia = 0;   % inertial force [N]
    battery.PowerDemand.F_total   = 0;   % total tractive force [N]
    battery.PowerDemand.P_wheel   = 0;   % mechanical power at the wheel [W]
    battery.PowerDemand.P_motor   = 0;   % mechanical power at the motor shaft [W]
    battery.PowerDemand.eta_motor = 0;   % motor + controller efficiency [-]
    battery.PowerDemand.P_aux     = 0;   % auxiliary load: lights, display [W]
    battery.PowerDemand.P_batt    = 0;   % electrical power demanded from battery [W]
    battery.PowerDemand.P_regen   = 0;   % regenerative braking power [W]
    battery.PowerDemand.distance  = 0;   % travelled distance [m]
    
    % Equivalent circuit model ################################################
    battery.ECM = struct();
    battery.ECM.R           = Z;    % ohmic resistance R0 [Ohm]
    battery.ECM.R_RC1       = Z;    % RC pair resistances [Ohm]
    battery.ECM.R_RC2       = Z;
    battery.ECM.R_RC3       = Z;
    battery.ECM.tau_RC1     = Z;    % RC pair time constants [s]
    battery.ECM.tau_RC2     = Z;
    battery.ECM.tau_RC3     = Z;
    battery.ECM.Usc         = Z;    % total voltage over all RC pairs [V]
    battery.ECM.U_R         = Z;    % ohmic voltage drop [V]
    battery.ECM.U_RC1       = Z;    % RC pair voltages [V]
    battery.ECM.U_RC2       = Z;
    battery.ECM.U_RC3       = Z;
    battery.ECM.Overvoltage = Z;    % total overvoltage OCV - U [V]
    
    % Aging ###################################################################
    battery.Aging = struct();
    battery.Aging.SoH_C        = O;   % capacity state of health (starts at 1)
    battery.Aging.SoH_R        = O;   % resistance state of health (starts at 1)
    battery.Aging.Q_loss_cycle = Z;   % capacity loss from cycling [-]
    battery.Aging.Q_loss_cal   = Z;   % capacity loss from calendar aging [-]
    battery.Aging.C_nom_aged   = Z;   % current usable capacity [Ah]
    
    % Mechanical ##############################################################
    battery.Mechanical = struct();
    battery.Mechanical.Exp_Anode   = Z;   % anode expansion
    battery.Mechanical.Exp_Cathode = Z;   % cathode expansion
    battery.Mechanical.Exp_Total   = Z;   % total cell thickness change [m]
    battery.Mechanical.Stress      = Z;   % mechanical stress [Pa]
    battery.Mechanical.Pressure    = Z;   % swelling pressure [Pa]
    
    % Limits and flags ########################################################
    battery.Flags = struct();
    battery.Flags.U_min_hit   = false(ns,np);   % under-voltage reached
    battery.Flags.U_max_hit   = false(ns,np);   % over-voltage reached
    battery.Flags.I_limit_hit = false(ns,np);   % current limit active
    battery.Flags.T_limit_hit = false(ns,np);   % temperature limit active
    battery.Flags.P_not_met   = false;          % demanded power could not be delivered
end
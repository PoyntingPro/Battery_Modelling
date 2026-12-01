% Simulation options (switches for thermal/aging/mech, dt, etc.)

% Usage in run script:   options = options();
% Example: please change as required


function [options] = optionsModel()
    options = struct();
    
    % Simulation ##############################################################
    options.dt            = 1;          % time step [s]
    options.t_end         = [];         % end time [s]; [] = use length of the drive cycle
    options.stop_at_Umin  = true;       % stop the simulation when the cell hits U_min
    
    % Model switches (true/false) #############################################
    options.thermal       = true;       % thermal model on/off
    options.aging         = false;      % aging model on/off
    options.mechanical    = false;      % mechanical (expansion/stress) model on/off
    options.regen         = false;      % regenerative braking on/off
    
    % Battery pack layout #####################################################
    options.n_cell_series   = 10;       % cells in series
    options.n_cell_parallel = 4;        % cells in parallel
    options.cell_name       = 'Samsung50S';   % folder name inside DataBase/
    
    % Initial conditions ######################################################
    options.SoC_init      = 1.0;        % initial state of charge [-]
    options.T_init        = 25;         % initial cell temperature [degC]
    options.T_amb         = 25;         % ambient temperature [degC]
    options.SoH_C_init    = 1.0;        % initial capacity state of health [-]
    options.SoH_R_init    = 1.0;        % initial resistance state of health [-]
    
    % Electrical (ECM) ########################################################
    options.n_RC          = 3;          % number of RC pairs in the ECM
    options.param_source  = 'Pulse';    % 'Pulse' or 'EIS' parametrization file
    options.U_min         = 2.5;        % minimum cell voltage [V]
    options.U_max         = 4.2;        % maximum cell voltage [V]
    options.I_max_dis     = 20;         % max cell discharge current [A]
    options.I_max_chg     = 5;          % max cell charge current [A]
    options.P_solver      = 'quadratic';% how current is found from power: 'quadratic' or 'iterative'
    
    % Drive cycle and power demand ############################################
    options.drive_cycle   = 'DriveCycle_Urban.mat';   % file in PowerDemand/DriveCycles/
    options.slope_const   = 0;          % constant road gradient [rad] if the cycle has none
    
    % Vehicle parameters (bike + rider)
    options.vehicle.m_total   = 100;    % total mass: bike + rider + cargo [kg]
    options.vehicle.m_rot     = 3;      % equivalent rotating mass (wheels) [kg]
    options.vehicle.Crr       = 0.008;  % rolling resistance coefficient [-]
    options.vehicle.Cd        = 0.9;    % drag coefficient [-]
    options.vehicle.A_front   = 0.6;    % frontal area [m^2]
    options.vehicle.rho_air   = 1.2;    % air density [kg/m^3]
    options.vehicle.g         = 9.81;   % gravity [m/s^2]
    options.vehicle.r_wheel   = 0.34;   % wheel radius [m]
    options.vehicle.P_rider   = 100;    % rider pedalling power share [W] (0 = motor only)
    
    % Motor and controller
    options.motor.P_nom       = 250;    % nominal motor power [W]
    options.motor.P_max       = 500;    % peak motor power [W]
    options.motor.v_max       = 25/3.6; % assist cut-off speed [m/s] (25 km/h)
    options.motor.eta_const   = 0.80;   % constant efficiency (used if no map is given)
    options.motor.use_map     = false;  % true = use efficiency map in MotorEfficiency.m
    options.motor.eta_regen   = 0.60;   % efficiency when braking energy is recovered
    options.P_aux             = 5;      % auxiliary load: lights, display [W]
    
    % Thermal #################################################################
    options.thermal_cfg.h_conv   = 10;      % convection coefficient [W/(m^2 K)]
    options.thermal_cfg.T_max    = 60;      % maximum allowed cell temperature [degC]
    options.thermal_cfg.T_min    = -10;     % minimum allowed cell temperature [degC]
    options.thermal_cfg.cooling  = 'passive'; % 'passive' or 'active'
    
    % Aging ###################################################################
    options.aging_cfg.cycle      = true;    % include cycle aging
    options.aging_cfg.calendar   = true;    % include calendar aging
    options.aging_cfg.EOL_C      = 0.8;     % end of life: capacity at 80 %
    options.aging_cfg.EOL_R      = 2.0;     % end of life: resistance at 200 %
    
    % Saving and plotting #####################################################
    options.save_results  = true;       % save results to the Results/ folder
    options.result_name   = 'EBike_run';% name of the saved results file
    options.plot_results  = true;       % plot the standard result figures
    options.save_every    = 1;          % store every n-th step to save memory
end
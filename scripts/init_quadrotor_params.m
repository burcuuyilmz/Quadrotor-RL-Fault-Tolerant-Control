%% init_quadrotor_params.m
% Initializes physical, aerodynamic, simulation, and fault-injection
% parameters for the 6-DoF Quadrotor RL Fault-Tolerant Control project.
%
% MathWorks Global Student Challenge 2026 (Project 235)

%% Simulation Settings (Fixed-Step for MBD / Real-Time Compatibility)
simParams.Ts      = 0.005;   % Controller sample time [s] (200 Hz)
simParams.Tfinal  = 20.0;    % Total simulation duration [s]

%% Environment Parameters
env.g             = 9.80665; % Gravity [m/s^2]
env.rho           = 1.225;   % Air density at sea level [kg/m^3]

%% Quadrotor Physical Parameters (X-Configuration, ~1.2 kg class UAV)
quad.mass         = 1.20;    % Total mass [kg]
quad.armLength    = 0.225;   % Center-to-rotor distance [m]
quad.Ixx          = 0.0120;  % Roll moment of inertia [kg*m^2]
quad.Iyy          = 0.0120;  % Pitch moment of inertia [kg*m^2]
quad.Izz          = 0.0220;  % Yaw moment of inertia [kg*m^2]
quad.I            = diag([quad.Ixx, quad.Iyy, quad.Izz]);

%% Propulsion / Rotor Parameters
quad.kT           = 1.5e-5;  % Thrust coefficient [N / (rad/s)^2]
quad.kQ           = 2.4e-7;  % Drag torque coefficient [N*m / (rad/s)^2]
quad.omegaMin     = 0.0;     % Minimum rotor angular speed [rad/s]
quad.omegaMax     = 1000.0;  % Maximum rotor angular speed [rad/s]
quad.motorTau     = 0.025;   % First-order motor time constant [s]

% Hover rotor speed per motor [rad/s]
quad.omegaHover   = sqrt((quad.mass * env.g) / (4 * quad.kT));

%% Linear Aerodynamic Drag (Body Frame)
quad.dragCoeff    = [0.15; 0.15; 0.25]; % [N / (m/s)]

%% Default Fault Injection Configuration (Loss of Effectiveness - LoE)
fault.enable      = true;    % Enable/disable motor fault injection
fault.time        = 5.0;     % Fault onset time [s]
fault.motorIndex  = 1;       % Affected motor (1..4)
fault.effectiveness = 0.60;  % Remaining motor effectiveness (1.0 = healthy, 0.0 = total loss)

%% Initial Conditions (Hover at 2 m altitude, NED convention: z = -2 m)
initCond.posNED   = [0; 0; -2.0]; % [m]
initCond.velBody  = [0; 0; 0];    % [m/s]
initCond.eulerZYX = [0; 0; 0];    % [rad] (yaw, pitch, roll)
initCond.omegaB   = [0; 0; 0];    % [rad/s]

fprintf('[OK] Quadrotor parameters initialized (Hover speed: %.1f rad/s).\n', quad.omegaHover);

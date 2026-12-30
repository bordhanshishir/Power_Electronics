
model BuckSwitchingA
  import Modelica.Electrical.Analog.Basic;
  import Modelica.Electrical.Analog.Sources;
  import Modelica.Electrical.Analog.Ideal;
  import Modelica.Blocks.Sources.BooleanPulse;

  // Input and switching parameters
  parameter Real Vin = 24;
  parameter Real D = 50 "Duty cycle in percent";
  parameter Real fs = 50000 "Switching frequency in Hz";

  // Power components
  Sources.ConstantVoltage source(V = Vin);

  Ideal.IdealClosingSwitch mosfet(
    Ron = 0.001,
    Goff = 1e-5);

  Ideal.IdealDiode diode;

  Basic.Inductor inductor(
    L = 470e-6,
    i(start = 0, fixed = true));

  Basic.Capacitor capacitor(
    C = 470e-6,
    v(start = 0, fixed = true));

  Basic.Resistor load(R = 6);

  Basic.Ground ground;

  // PWM command
  BooleanPulse pwm(
    period = 1/fs,
    width = D,
    startTime = 0);

equation
  // Positive input rail and MOSFET
  connect(source.p, mosfet.p);

  // Switching node
  connect(mosfet.n, inductor.p);
  connect(mosfet.n, diode.n);

  // Output filter and load
  connect(inductor.n, capacitor.p);
  connect(inductor.n, load.p);

  // Common negative rail
  connect(source.n, ground.p);
  connect(diode.p, ground.p);
  connect(capacitor.n, ground.p);
  connect(load.n, ground.p);

  // Gate command
  connect(pwm.y, mosfet.control);

end BuckSwitchingA;

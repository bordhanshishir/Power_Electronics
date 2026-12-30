model BuckSwitchingB
  Modelica.Electrical.Analog.Basic.Inductor inductor(L = 470e-6, i(fixed = true))  annotation(
    Placement(transformation(origin = {10, 20}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Basic.Capacitor capacitor(C = 470e-6, v(fixed = true))  annotation(
    Placement(transformation(origin = {44, -10}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Electrical.Analog.Basic.Resistor resistor(R = 6)  annotation(
    Placement(transformation(origin = {80, -12}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Electrical.Analog.Basic.Ground ground annotation(
    Placement(transformation(origin = {14, -50}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Ideal.IdealDiode diode annotation(
    Placement(transformation(origin = {-10, -10}, extent = {{-10, -10}, {10, 10}}, rotation = 90)));
  Modelica.Electrical.Analog.Ideal.IdealClosingSwitch switch(Ron = 0.001, Goff = 1e-5)  annotation(
    Placement(transformation(origin = {-30, 20}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Sources.ConstantVoltage constantVoltage(V = 24)  annotation(
    Placement(transformation(origin = {-76, -10}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Blocks.Sources.BooleanPulse booleanPulse(width = 50, period = 1/50000)  annotation(
    Placement(transformation(origin = {-60, 68}, extent = {{-10, -10}, {10, 10}})));
equation
  connect(constantVoltage.p, switch.p) annotation(
    Line(points = {{-76, 0}, {-76, 20}, {-40, 20}}, color = {0, 0, 255}));
  connect(constantVoltage.n, ground.p) annotation(
    Line(points = {{-76, -20}, {-76, -40}, {14, -40}}, color = {0, 0, 255}));
  connect(resistor.n, ground.p) annotation(
    Line(points = {{80, -22}, {80, -40}, {14, -40}}, color = {0, 0, 255}));
  connect(switch.n, diode.n) annotation(
    Line(points = {{-20, 20}, {-10, 20}, {-10, 0}}, color = {0, 0, 255}));
  connect(inductor.p, diode.n) annotation(
    Line(points = {{0, 20}, {-10, 20}, {-10, 0}}, color = {0, 0, 255}));
  connect(capacitor.p, inductor.n) annotation(
    Line(points = {{44, 0}, {44, 20}, {20, 20}}, color = {0, 0, 255}));
  connect(resistor.p, inductor.n) annotation(
    Line(points = {{80, -2}, {80, 20}, {20, 20}}, color = {0, 0, 255}));
  connect(diode.p, ground.p) annotation(
    Line(points = {{-10, -20}, {-10, -40}, {14, -40}}, color = {0, 0, 255}));
  connect(capacitor.n, ground.p) annotation(
    Line(points = {{44, -20}, {44, -40}, {14, -40}}, color = {0, 0, 255}));
  connect(booleanPulse.y, switch.control) annotation(
    Line(points = {{-48, 68}, {-30, 68}, {-30, 32}}, color = {255, 0, 255}));
  annotation(
    uses(Modelica(version = "4.1.0")));
end BuckSwitchingB;
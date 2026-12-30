model BuckSwitchingBVMC
  Modelica.Electrical.Analog.Basic.Inductor inductor(L = 470e-6, i(fixed = true)) annotation(
    Placement(transformation(origin = {10, -52}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Basic.Capacitor capacitor(C = 470e-6, v(start = 0.01, fixed = true)) annotation(
    Placement(transformation(origin = {44, -82}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Electrical.Analog.Basic.Ground ground annotation(
    Placement(transformation(origin = {14, -122}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Ideal.IdealDiode diode(Ron = 1e-5, Goff = 1e-5, Vknee = 0.7) annotation(
    Placement(transformation(origin = {-10, -82}, extent = {{-10, -10}, {10, 10}}, rotation = 90)));
  Modelica.Electrical.Analog.Ideal.IdealClosingSwitch switch(Ron = 0.001, Goff = 1e-5) annotation(
    Placement(transformation(origin = {-30, -52}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Sources.ConstantVoltage constantVoltage(V = 24) annotation(
    Placement(transformation(origin = {-76, -82}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Blocks.Sources.Constant const(k = 12.5) annotation(
    Placement(transformation(origin = {-248, 116}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Feedback feedback annotation(
    Placement(transformation(origin = {-152, 84}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor Vout annotation(
    Placement(transformation(origin = {146, -80}, extent = {{-10, 10}, {10, -10}}, rotation = -90)));
  Modelica.Blocks.Continuous.Integrator integrator(k = 2) annotation(
    Placement(transformation(origin = {-58, 60}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Gain gain(k = 0.005) annotation(
    Placement(transformation(origin = {-58, 108}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Add add annotation(
    Placement(transformation(origin = {-6, 84}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Nonlinear.Limiter limiter(uMax = 0.9, uMin = 0) annotation(
    Placement(transformation(origin = {156, 84}, extent = {{-70, -10}, {-50, 10}})));
  Modelica.Blocks.Discrete.ZeroOrderHold zeroOrderHold(final samplePeriod = 1/20000, final startTime = 0) annotation(
    Placement(transformation(origin = {176, 84}, extent = {{-40, -10}, {-20, 10}})));
  Modelica.Blocks.Sources.SawTooth sawtooth(final amplitude = 1, final nperiod = -1, final offset = 0, final period = 1/20000, final startTime = 0) annotation(
    Placement(transformation(origin = {120, 54}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Logical.Greater greaterEqual_p annotation(
    Placement(transformation(origin = {192, 84}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Routing.Replicator replicator(nout = 2) annotation(
    Placement(transformation(origin = {-102, 84}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Add addOffsetD(k2 = 0)  annotation(
    Placement(transformation(origin = {44, 78}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Division division annotation(
    Placement(transformation(origin = {-50, 6}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor Vin annotation(
    Placement(transformation(origin = {-110, -80}, extent = {{10, 10}, {-10, -10}}, rotation = 90)));
  Modelica.Blocks.Math.Add3 Vref annotation(
    Placement(transformation(origin = {-194, 84}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Pulse pulse(amplitude = 2, width = 60, period = 0.5)  annotation(
    Placement(transformation(origin = {-248, 84}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Sine sine(amplitude = 1, f = 3, continuous = true)  annotation(
    Placement(transformation(origin = {-248, 52}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Basic.VariableResistor resistor annotation(
    Placement(transformation(origin = {72, -80}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Blocks.Sources.CombiTimeTable VR(table = [0, 2; 1, 4; 2, 6; 3, 1; 4, 2], smoothness = Modelica.Blocks.Types.Smoothness.LinearSegments, extrapolation = Modelica.Blocks.Types.Extrapolation.Periodic)  annotation(
    Placement(transformation(origin = {110, -80}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
equation
  connect(constantVoltage.p, switch.p) annotation(
    Line(points = {{-76, -72}, {-76, -52}, {-40, -52}}, color = {0, 0, 255}));
  connect(constantVoltage.n, ground.p) annotation(
    Line(points = {{-76, -92}, {-76, -112}, {14, -112}}, color = {0, 0, 255}));
  connect(switch.n, diode.n) annotation(
    Line(points = {{-20, -52}, {-10, -52}, {-10, -72}}, color = {0, 0, 255}));
  connect(inductor.p, diode.n) annotation(
    Line(points = {{0, -52}, {-10, -52}, {-10, -72}}, color = {0, 0, 255}));
  connect(capacitor.p, inductor.n) annotation(
    Line(points = {{44, -72}, {44, -52}, {20, -52}}, color = {0, 0, 255}));
  connect(diode.p, ground.p) annotation(
    Line(points = {{-10, -92}, {-10, -112}, {14, -112}}, color = {0, 0, 255}));
  connect(capacitor.n, ground.p) annotation(
    Line(points = {{44, -92}, {44, -112}, {14, -112}}, color = {0, 0, 255}));
  connect(Vout.v, feedback.u2) annotation(
    Line(points = {{157, -80}, {180, -80}, {180, -144}, {-152, -144}, {-152, 76}}, color = {0, 0, 127}));
  connect(gain.y, add.u1) annotation(
    Line(points = {{-47, 108}, {-39, 108}, {-39, 90}, {-18, 90}}, color = {0, 0, 127}));
  connect(integrator.y, add.u2) annotation(
    Line(points = {{-47, 60}, {-39, 60}, {-39, 78}, {-18, 78}}, color = {0, 0, 127}));
  connect(limiter.y, zeroOrderHold.u) annotation(
    Line(points = {{107, 84}, {134, 84}}, color = {0, 0, 127}));
  connect(zeroOrderHold.y, greaterEqual_p.u1) annotation(
    Line(points = {{157, 84}, {180, 84}}, color = {0, 0, 127}));
  connect(replicator.y[1], gain.u) annotation(
    Line(points = {{-91, 84}, {-85, 84}, {-85, 108}, {-71, 108}}, color = {0, 0, 127}));
  connect(replicator.y[2], integrator.u) annotation(
    Line(points = {{-91, 84}, {-85, 84}, {-85, 60}, {-71, 60}}, color = {0, 0, 127}));
  connect(feedback.y, replicator.u) annotation(
    Line(points = {{-143, 84}, {-115, 84}}, color = {0, 0, 127}));
  connect(sawtooth.y, greaterEqual_p.u2) annotation(
    Line(points = {{131, 54}, {167, 54}, {167, 76}, {179, 76}}, color = {0, 0, 127}));
  connect(greaterEqual_p.y, switch.control) annotation(
    Line(points = {{203, 84}, {221, 84}, {221, -20}, {-30, -20}, {-30, -40}}, color = {255, 0, 255}));
  connect(addOffsetD.y, limiter.u) annotation(
    Line(points = {{56, 78}, {62, 78}, {62, 84}, {84, 84}}, color = {0, 0, 127}));
  connect(add.y, addOffsetD.u1) annotation(
    Line(points = {{6, 84}, {32, 84}}, color = {0, 0, 127}));
  connect(division.y, addOffsetD.u2) annotation(
    Line(points = {{-38, 6}, {22, 6}, {22, 72}, {32, 72}}, color = {0, 0, 127}));
  connect(Vin.p, constantVoltage.p) annotation(
    Line(points = {{-110, -70}, {-110, -52}, {-76, -52}, {-76, -72}}, color = {0, 0, 255}));
  connect(Vin.n, constantVoltage.n) annotation(
    Line(points = {{-110, -90}, {-110, -112}, {-76, -112}, {-76, -92}}, color = {0, 0, 255}));
  connect(Vin.v, division.u2) annotation(
    Line(points = {{-120, -80}, {-134, -80}, {-134, 0}, {-62, 0}}, color = {0, 0, 127}));
  connect(Vref.y, feedback.u1) annotation(
    Line(points = {{-182, 84}, {-160, 84}}, color = {0, 0, 127}));
  connect(division.u1, Vref.y) annotation(
    Line(points = {{-62, 12}, {-172, 12}, {-172, 84}, {-182, 84}}, color = {0, 0, 127}));
  connect(pulse.y, Vref.u2) annotation(
    Line(points = {{-236, 84}, {-206, 84}}, color = {0, 0, 127}));
  connect(const.y, Vref.u1) annotation(
    Line(points = {{-236, 116}, {-226, 116}, {-226, 92}, {-206, 92}}, color = {0, 0, 127}));
  connect(sine.y, Vref.u3) annotation(
    Line(points = {{-236, 52}, {-226, 52}, {-226, 76}, {-206, 76}}, color = {0, 0, 127}));
  connect(resistor.p, inductor.n) annotation(
    Line(points = {{72, -70}, {72, -52}, {20, -52}}, color = {0, 0, 255}));
  connect(resistor.n, ground.p) annotation(
    Line(points = {{72, -90}, {72, -112}, {14, -112}}, color = {0, 0, 255}));
  connect(Vout.n, ground.p) annotation(
    Line(points = {{146, -90}, {146, -112}, {14, -112}}, color = {0, 0, 255}));
  connect(Vout.p, resistor.p) annotation(
    Line(points = {{146, -70}, {146, -52}, {72, -52}, {72, -70}}, color = {0, 0, 255}));
  connect(VR.y[1], resistor.R) annotation(
    Line(points = {{100, -80}, {84, -80}}, color = {0, 0, 127}));
  annotation(
    uses(Modelica(version = "4.1.0")),
  Diagram(graphics = {Rectangle(origin = {-54, 80}, lineColor = {131, 163, 214}, fillColor = {131, 163, 214}, pattern = LinePattern.Dash, lineThickness = 0.5, extent = {{-70, 50}, {70, -50}}), Rectangle(origin = {142, 80}, lineColor = {131, 163, 214}, fillColor = {131, 163, 214}, pattern = LinePattern.Dash, lineThickness = 0.5, extent = {{-70, 50}, {70, -50}}), Text(origin = {-39, 37}, extent = {{-1, -1}, {1, 1}}, textString = "text"), Text(origin = {-54, 38}, extent = {{30, -6}, {-30, 6}}, textString = "PI Controller", fontSize = 10), Text(origin = {146, 122}, extent = {{30, -6}, {-30, 6}}, textString = "PWM Generator", fontSize = 10), Text(origin = {-244, 24}, extent = {{30, -6}, {-30, 6}}, textString = "Ref. Variation", fontSize = 10), Rectangle(origin = {-229, 75}, lineColor = {131, 163, 214}, fillColor = {131, 163, 214}, pattern = LinePattern.Dash, lineThickness = 0.5, extent = {{-51, 59}, {51, -59}})}, coordinateSystem(extent = {{-340, -160}, {220, 140}}, initialScale = 1)),
  version = "",
  Icon(coordinateSystem(extent = {{-340, -160}, {220, 140}}, initialScale = 1)));
end BuckSwitchingBVMC;
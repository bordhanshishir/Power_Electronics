model BuckAveraged

  // Electrical parameters
  parameter Real Vin = 24 "Input voltage (V)";
  parameter Real D = 0.5 "Duty cycle (0 to 1)";
  parameter Real L = 470e-6 "Inductance (H)";
  parameter Real C = 470e-6 "Capacitance (F)";
  parameter Real R = 6 "Load resistance (ohm)";
  
  // State variables
  Real iL(start = 0, fixed = true) "Inductor current (A)";
  Real vC(start = 0, fixed = true) "Capacitor voltage (V)";
  
  // Output variable
  Real iLoad "Load current (A)";

equation
  // Averaged inductor equation
  der(iL) = (D * Vin - vC) / L;

  // Averaged capacitor equation
  der(vC) = (iL - vC / R) / C;

  // Load current
  iLoad = vC / R;

end BuckAveraged;

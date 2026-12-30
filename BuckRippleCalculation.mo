
model BuckRippleCalculation
  parameter Real Vin = 24;
  parameter Real Vout = 12;
  parameter Real fs = 50000;
  parameter Real L = 470e-6;
  parameter Real C = 470e-6;
  parameter Real R = 6;

  parameter Real D = Vout / Vin;

  Real IL_average;
  Real deltaIL;
  Real deltaV;
  Real Ipeak;
  Real Ivalley;

equation
  IL_average = Vout / R;

  deltaIL = (Vin - Vout) * D / (L * fs); //pek to peak value

  deltaV = deltaIL / (8 * fs * C); //pek to peak value

  Ipeak = IL_average + deltaIL / 2;

  Ivalley = IL_average - deltaIL / 2;

end BuckRippleCalculation;

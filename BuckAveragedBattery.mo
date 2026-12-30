model BuckAveragedBattery
  // Buck converter parameters
  parameter Real Vin = 24;
  parameter Real D = 0.5;
  parameter Real L = 470e-6;
  parameter Real C = 470e-6;

  // Simplified battery parameters
  parameter Real Rint = 0.1;
  parameter Real CapacityAh = 10;
  parameter Real SOC_start = 0.5;

  // Battery open-circuit voltage model:
  // illustrative relationship, not chemistry-specific
  parameter Real Voc_min = 11;
  parameter Real Voc_span = 2;

  // Dynamic states
  Real iL(start = 0, fixed = true);
  Real vBat(start = 12, fixed = true);
  Real SOC(start = SOC_start, fixed = true);

  // Battery variables
  Real Voc;
  Real iBat;
  Real iCap;

equation
  // Illustrative open-circuit voltage vs SOC
  Voc = Voc_min + Voc_span * SOC;

  // Battery current: positive means charging
  iBat = (vBat - Voc) / Rint;

  // Averaged buck converter
  der(iL) = (D * Vin - vBat) / L;

  // Output capacitor current balance
  iCap = iL - iBat;
  der(vBat) = iCap / C;

  // Battery charge accumulation
  der(SOC) = iBat / (3600 * CapacityAh);

end BuckAveragedBattery;
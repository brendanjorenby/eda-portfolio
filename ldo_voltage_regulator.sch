<Qucs Schematic 24.1.0>
<Properties>
  <View>0,0,1200,900,1,0,0</View>
  <Grid>10,10,1</Grid>
  <DataSet>ldo_voltage_regulator.dat</DataSet>
  <DataDisplay>ldo_voltage_regulator.dpl</DataDisplay>
  <OpenDisplay>1</OpenDisplay>
  <Script>ldo_voltage_regulator.m</Script>
  <RunScript>0</RunScript>
  <showFrame>0</showFrame>
  <FrameText0>Title: LDO Voltage Regulator — 5V to 3.3V</FrameText0>
  <FrameText1>Drawn by: Brendan Jorenby</FrameText1>
  <FrameText2>Date: 2025-02-14</FrameText2>
  <FrameText3>Revision: 1.0</FrameText3>
</Properties>
<Symbol>
</Symbol>
<Components>
  <!-- Input Voltage Source: 5V DC -->
  <Vdc V1 1 100 300 18 -26 0 1>
    <"U" "5 V">
    <"Temp" "26.85">
  </Vdc>

  <!-- LDO Regulator modeled as behavioral voltage source with dropout -->
  <!-- Output = 3.3V, Dropout = 0.3V, Input must be > 3.6V -->
  <SPICE X1 1 350 200 -26 20 0 0>
    <"File" "ldo_model.lib">
    <"Ports" "IN GND OUT">
    <"Preprocessor" "spicecompat">
  </SPICE>

  <!-- Input Bulk Capacitor: 10uF -->
  <C C1 1 200 350 17 -26 0 1>
    <"C" "10 uF">
    <"V" "">
    <"Temp" "26.85">
    <"tanD" "0">
    <"Model" "ideal">
  </C>

  <!-- Output Filter Capacitor: 22uF -->
  <C C2 1 500 350 17 -26 0 1>
    <"C" "22 uF">
    <"V" "">
    <"Temp" "26.85">
    <"tanD" "0">
    <"Model" "ideal">
  </C>

  <!-- Load Resistor: 100 Ohm (33mA load at 3.3V) -->
  <R R1 1 600 300 15 -26 0 1>
    <"R" "100 Ohm">
    <"Temp" "26.85">
    <"Tc1" "0">
    <"Tc2" "0">
    <"Tnom" "26.85">
    <"Model" "ideal">
  </R>

  <!-- Ground nodes -->
  <GND * 1 100 400 0 0 0 0>
  <GND * 1 600 400 0 0 0 0>

  <!-- DC Simulation -->
  <DC DC1 1 80 80 0 0 0 0>
  </DC>

  <!-- Transient Simulation: observe startup and load step response -->
  <TR TR1 1 80 140 0 0 0 0>
    <"Type" "lin">
    <"Start" "0">
    <"Stop" "10 ms">
    <"Points" "1000">
    <"IntegrationMethod" "Trapezoidal">
    <"Order" "2">
    <"InitialStep" "1 ns">
    <"MinStep" "1 ps">
  </TR>
</Components>
<Wires>
  <!-- Vin+ to LDO IN -->
  <100 200 350 200 "" 0 0 0 "">
  <!-- LDO OUT to load -->
  <350 200 600 200 "" 0 0 0 "">
  <!-- GND connections -->
  <100 400 600 400 "" 0 0 0 "">
  <!-- Capacitor connections -->
  <200 200 200 300 "" 0 0 0 "">
  <500 200 500 300 "" 0 0 0 "">
</Wires>
<Diagrams>
  <Rect 700 500 400 250 3 #c0c0c0 1 00 1 0 0.002 0.01 1 -0.1 0.5 1.1 315 0 225>
    <"Vout.Vt" "" 0 #ff0000 0 100 0 0 0 0 "Output Voltage (V)">
    <"Vin.Vt" "" 0 #0000ff 0 100 0 0 0 0 "Input Voltage (V)">
  </Rect>
</Diagrams>
<Paintings>
  <Text 700 60 14 #000000 0 "LDO Regulator: 5V → 3.3V\nLoad: 100Ω (33mA)\nDropout: ~300mV\nOutput ripple analysis">
</Paintings>

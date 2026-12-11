# Generator de Semnal PWM (SystemVerilog / FPGA)

Circuit digital proiectat și verificat în SystemVerilog care generează un semnal cu factor de umplere variabil (PWM - Pulse-Width Modulation) prin compararea valorii unui numărător cu praguri prestabilite.

## Ierarhia Modulelor

- PWM.sv — Modulul principal care interconectează numărătorul, comparatoarele și logica de ieșire pentru generarea semnalului PWM.
- counter.sv — Numărător binar care generează baza de timp pentru perioada semnalului PWM.
- comparatormare.sv — Comparator digital care verifică depășirea pragului superior.
- comparatormicegal.sv — Comparator digital care menține semnalul activ cât timp numărătorul se află sub pragul impus.
- or_gate.sv — Poartă logică SAU (OR) pentru combinarea condițiilor de control.
- testbench.sv — Modul de simulare care verifică forma semnalului PWM pentru diferite valori ale factorului de umplere.

## Tehnologii Utilizate

- Limbaj HDL: SystemVerilog (Design RTL și Verificare)
- Mediu de dezvoltare și simulare: Xilinx Vivado (XSim)

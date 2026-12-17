/* Situation 
Suppose you are designing a circuit to control a cellphone's ringer and vibration motor. 
Whenever the phone needs to ring from an incoming call (input ring), your circuit must either turn on the ringer (output ringer = 1) or the motor (output motor = 1), but not both. 
If the phone is in vibrate mode (input vibrate_mode = 1), turn on the motor. 
Otherwise, turn on the ringer. 

ring vibrate_mode  ringer  motor
0    X              0       0
1    0              1       0
1    1              0       1

ringer = ring & ~vibrate_mode
motor = ring & vibrate_mode
*/
module top_module (
    input ring,
    input vibrate_mode,
    output ringer,       // Make sound
    output motor         // Vibrate
);
    assign ringer = ring & ~vibrate_mode;
    assign motor = ring & vibrate_mode;
    
endmodule
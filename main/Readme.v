//This module simply provides an overview of the final project
//The goal of the final project was to create a stopwatch and a timer using Dflipflops.
//The top module tied together the logic by implementing a 1Hz clock to pulse the logic in either
//the stopwatch or timer modes. Additionally, a universal asynchonous reset button was applied to the circuit.
//The timer can load a 0-59 bit value onto leds as well as a 7 segment display. When the enable is high,
//the timer counts down from the loaded value.
//The stopwatch counts from 0-59 and wraps back to 0 after hitting 59. The load logic does not apply to the stopwatch.
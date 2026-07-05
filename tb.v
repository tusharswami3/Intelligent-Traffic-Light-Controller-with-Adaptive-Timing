`timescale 1ns / 1ps

module traffic_controller_tb;

    // Inputs
    reg clk;
    reg reset;
    reg traffic_ns;
    reg traffic_ew;

    // Outputs
    wire [1:0] ns_light;
    wire [1:0] ew_light;

    // Instantiate the DUT (Device Under Test)
    traffic_controller uut (
        .clk(clk),
        .reset(reset),
        .traffic_ns(traffic_ns),
        .traffic_ew(traffic_ew),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );

    // Clock Generation (10 ns period)
    initial
    begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test Cases
    initial
    begin

        // Initialize Inputs
        reset = 1;
        traffic_ns = 0;
        traffic_ew = 0;

        // Hold reset
        #20;
        reset = 0;

        // Test Case 1: No traffic
        #60;

        // Test Case 2: Traffic on North-South road
        traffic_ns = 1;
        #80;
        traffic_ns = 0;

        // Test Case 3: Traffic on East-West road
        traffic_ew = 1;
        #80;
        traffic_ew = 0;

        // Test Case 4: Traffic on both roads
        traffic_ns = 1;
        traffic_ew = 1;
        #80;

        traffic_ns = 0;
        traffic_ew = 0;

        // End Simulation
        #50;
        $finish;

    end

endmodule

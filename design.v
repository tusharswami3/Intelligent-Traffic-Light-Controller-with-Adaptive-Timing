`timescale 1ns / 1ps

module traffic_controller(
    input clk,
    input reset,
    input traffic_ns,   // Traffic on North-South road
    input traffic_ew,   // Traffic on East-West road

    output reg [1:0] ns_light,
    output reg [1:0] ew_light
);

// Light Encoding
parameter RED    = 2'b00;
parameter YELLOW = 2'b01;
parameter GREEN  = 2'b10;

// FSM States
parameter S0 = 2'b00;   // NS Green
parameter S1 = 2'b01;   // NS Yellow
parameter S2 = 2'b10;   // EW Green
parameter S3 = 2'b11;   // EW Yellow

reg [1:0] state;
reg [3:0] timer;

// State Transition
always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        state <= S0;
        timer <= 0;
    end
    else
    begin
        timer <= timer + 1;

        case(state)

        // North-South Green
        S0:
        begin
            if(traffic_ns)
            begin
                if(timer == 8)      // Extra green time
                begin
                    state <= S1;
                    timer <= 0;
                end
            end
            else
            begin
                if(timer == 5)
                begin
                    state <= S1;
                    timer <= 0;
                end
            end
        end

        // North-South Yellow
        S1:
        begin
            if(timer == 2)
            begin
                state <= S2;
                timer <= 0;
            end
        end

        // East-West Green
        S2:
        begin
            if(traffic_ew)
            begin
                if(timer == 8)
                begin
                    state <= S3;
                    timer <= 0;
                end
            end
            else
            begin
                if(timer == 5)
                begin
                    state <= S3;
                    timer <= 0;
                end
            end
        end

        // East-West Yellow
        S3:
        begin
            if(timer == 2)
            begin
                state <= S0;
                timer <= 0;
            end
        end

        endcase
    end
end

// Output Logic
always @(*)
begin
    case(state)

    S0:
    begin
        ns_light = GREEN;
        ew_light = RED;
    end

    S1:
    begin
        ns_light = YELLOW;
        ew_light = RED;
    end

    S2:
    begin
        ns_light = RED;
        ew_light = GREEN;
    end

    S3:
    begin
        ns_light = RED;
        ew_light = YELLOW;
    end

    default:
    begin
        ns_light = RED;
        ew_light = RED;
    end

    endcase
end

endmodule

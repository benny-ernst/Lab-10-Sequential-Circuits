module top(
    input [15:0] sw,
    input btnC,
    output [15:0] led
    );
    
    d_latch latch_inst(
        .D(sw[0]),
        .E(btnC),
        .Q(led[0]),
        .NotQ(led[1])
    );
    
    memory_system memory_inst(
        .data(sw[15:8]),
        .store(btnC),
        .addr(sw[7:6]),
        .memory(led[15:8])
    );
endmodule

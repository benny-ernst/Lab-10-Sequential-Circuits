module memory_system(
    input [7:0] data,
    input store,
    input [1:0] addr,
    output [7:0] memory
    );
    
    wire [7:0] input_data[3:0];
    wire store_wire[3:0];
    wire [7:0] output_data[3:0];
    
    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin
            byte_memory byte_inst(
                .data(input_data[i]),
                .store(store_wire[i]),
                .memory(output_data[i])
            );
        end
    endgenerate
    
    
    //demux for input
    assign input_data[0] = (addr == 2'b00) ? data : 8'd0;
    assign input_data[1] = (addr == 2'b01) ? data : 8'd0;
    assign input_data[2] = (addr == 2'b10) ? data : 8'd0;
    assign input_data[3] = (addr == 2'b11) ? data : 8'd0;
    
    //demux for store
    assign store_wire[0] = (addr == 2'b00) ? store : 2'd0;
    assign store_wire[1] = (addr == 2'b01) ? store : 2'd0;
    assign store_wire[2] = (addr == 2'b10) ? store : 2'd0;
    assign store_wire[3] = (addr == 2'b11) ? store : 2'd0;
    
    //mux for memory
    assign memory = (addr == 2'b00) ? output_data[0] :
                    (addr == 2'b01) ? output_data[1] :
                    (addr == 2'b10) ? output_data[2] : output_data[3];
endmodule

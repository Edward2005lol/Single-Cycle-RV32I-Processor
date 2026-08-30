module data_mem
    (input  logic        clock,
     input  logic [31:0] addr,
     input  logic [31:0] write_data,
     input  logic        mem_write,
     input  logic        mem_read,
     output logic [31:0] read_data);

    logic [31:0] memory[255:0];

    always_ff @(posedge clock) begin
        if (mem_write) begin
            memory[addr[9:2]] <= write_data;
        end
    end

    always_comb begin
        if (mem_read) begin
            read_data = memory[addr[9:2]];
        end
        else begin
            read_data = 32'd0;
        end
    end
    
endmodule:data_mem
//`default_nettype none

module regfile 
    (input logic [4:0] rs1_addr, rs2_addr, rd_addr, 
     input logic reg_write, 
     input logic [31:0] write_data, 
     input logic clock, reset, 
     output logic [31:0] rs1_data, rs2_data);

    logic [31:0] registers [31:0];
    
    //Handle the register reads
    //Simultaneous reads in the register file with writes
    //Register 0 will always be a 0 in RISC-V convention
    always_comb begin
        if (rs1_addr == 5'd0) begin
            rs1_data = 32'd0;
        end 
        else begin
            rs1_data = registers[rs1_addr];
        end
        if (rs2_addr == 5'd0) begin
            rs2_data = 32'd0;
        end
        else begin
            rs2_data = registers[rs2_addr];
        end
    end

    integer i;
    //Writes happen on every clock cycle
    always_ff @(posedge clock) begin
        if (reset) begin
            for (i = 0; i < 32; i = i+1) begin
                //do I zero out all the registers when reset is called? 
                registers[i] <= 32'd0;
            end
        end
        else begin
            if (reg_write) begin
                if (rd_addr == 5'd0) begin
                    registers[rd_addr] <= 32'd0;
                end
                else begin
                    registers[rd_addr] <= write_data;
                end
            end
        end
    end

endmodule : regfile

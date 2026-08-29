module alu 
    (input logic [31:0] operand_a, operand_b,
     input logic [3:0] alu_control,
     output logic [31:0] alu_result, 
     output logic zero);
    
    always_comb begin
        case (alu_control) 
            4'b0000: begin
                //AND operand 
                alu_result = operand_a & operand_b;
            end
            4'b0001: begin
                //OR operand
                alu_result = operand_a | operand_b;
            end
            4'b0010: begin
                //ADD operand
                //Maybe check for overflow eventually?
                alu_result = operand_a + operand_b;
            end
            4'b0110: begin
                //SUB command
                alu_result = operand_a - operand_b;
            end
            4'b0111: begin
                //SLT (Set less than (SIGNED)) 
                if ($signed(operand_a) < $signed(operand_b)) begin
                    alu_result = 32'd1;
                end
                else begin
                    alu_result = 32'd0;
                end
            end
            4'b0011: begin
                //XOR
                alu_result = operand_a ^ operand_b; 
            end
            4'b0100: begin
                //SLL (Shift left logical)
                alu_result = operand_a << operand_b[4:0];
            end
            4'b0101: begin
                //SRL (Shift right logical)
                alu_result = operand_a >> operand_b[4:0];
            end
            4'b1000: begin
                //SRA (Shfit left arithmetic)
                alu_result = $signed(operand_a) >>> operand_b[4:0];
            end
            default: begin
                alu_result = 32'bxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx;
            end
        endcase
    end
    assign zero = (alu_result == 32'd0);

endmodule : alu

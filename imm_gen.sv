module imm_gen 
    (input logic [31:0] instruction,
     output logic [31:0] imm_out);
    
    logic [6:0] opcode;
    assign opcode = instruction[6:0];
    always_comb begin
        case (opcode) 
            7'b0000011, 7'b0010011, 7'b1100111: begin
                //This is a I-type instruction
                imm_out = {{20{instruction[31]}}, instruction[31:20]};
            end
            7'b0100011: begin
                //This a S-type instruction
                imm_out = {{20{instruction[31]}}, instruction[31:25], instruction[11:7]};
            end
            7'b1100011: begin
                //This is the B-type instruction
                imm_out = {{19{instruction[31]}}, instruction[31], instruction[7], instruction[30:25], instruction[11:8], 1'b0};
            end
            7'b1101111: begin
                //This is the J type instruction
                imm_out = {{11{instruction[31]}}, instruction[31], instruction[19:12], instruction[20], instruction[30:21], 1'b0};
            end
            default: begin
                imm_out = 32'd0;
            end
        endcase 
    end
endmodule:imm_gen

    
    

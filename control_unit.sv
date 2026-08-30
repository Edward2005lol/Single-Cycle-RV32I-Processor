module control_unit
    (input  logic [6:0] opcode,
     input  logic [2:0] funct3,
     input  logic [6:0] funct7,
     output logic       reg_write,
     output logic       mem_write,
     output logic       mem_to_reg,
     output logic       alu_src,
     output logic       branch,
     output logic       branch_type,
     output logic [3:0] alu_control);

    always_comb begin
        case (opcode) 
            7'b0000011: begin
                //Memory I-type instructions
                reg_write = 1;
                mem_write = 0;
                mem_to_reg = 1;
                alu_src = 1;
                branch = 0; 
                branch_type = 1'bx;
                case (funct3) 
                    3'b000: begin
                        //Load Byte sign extend
                        //(We are just adding)
                        alu_control = 4'b0010; 
                    end
                    3'b100: begin
                        //Load Byte (Unsigned)
                        //(Zero extend)
                        alu_control = 4'b0010;
                    end
                    3'b001: begin
                        //Load half-word
                        //(Sign extended)
                        alu_control = 4'b0010;
                    end
                    3'b101: begin
                        //Load half-word
                        //(Zero extended)
                        alu_control = 4'b0010;
                    end
                    3'b010: begin
                        //Load word
                        alu_control = 4'b0010;
                    end
                    default: begin
                        alu_control = 4'bxxxx;
                    end
                endcase
            end
            7'b0010011: begin
                //These are the arithmitic type I-type instructions
                //Do not currently have support for the I* type instructions 
                //As I did not write this case in my imm_gen file (but I can)
                //Also don't have shift less than (unsigned) operation in my alu 
                //I think
                reg_write = 1;
                mem_write = 0;
                mem_to_reg = 0;
                alu_src = 1;
                branch = 0;
                branch_type = 1'bx;
                case (funct3)
                    3'b000: begin
                        //ADDI
                        alu_control = 4'b0010;
                    end
                    3'b111: begin
                        //ANDI
                        alu_control = 4'b0000;
                    end
                    3'b110: begin
                        //ORI
                        alu_control = 4'b0001;
                    end
                    3'b100: begin
                        //XORI
                        alu_control = 4'b0011;
                    end
                    3'b010: begin
                        //Set less than
                        alu_control = 4'b0111;
                    end
                    default: begin
                        alu_control = 4'bxxxx;
                    end
                endcase
            end
            // 7'b1100111: begin
            //     //Control
            //     reg_write = 1;
            //     mem_write = 0;
            //     mem_to_reg = 1;
            //     alu_src = 1;
            //     branch = 0;
            //     //There seems to be only one I-type instruction with this opcode
            //     //It is Jump and Link Register
            //     alu_control = 4'b0010;
            // end
            7'b0100011: begin
                //This is a S-type opcode so you need to choose immediate
                reg_write = 0;
                mem_write = 1;
                mem_to_reg = 0;
                alu_src = 1;
                branch = 0;
                branch_type = 1'bx;
                alu_control = 4'b0010;
            end
            7'b1100011: begin
                //This is the B-type opcode
                //Branch if less than (unsigned)
                //We don't have a less than alu operation that is unsigned
                reg_write = 0;
                mem_write = 0;
                mem_to_reg = 0;
                alu_src = 0;
                branch = 1;
                case (funct3) 
                    3'b000: begin
                        //Branch if equal
                        branch_type = 1;
                        alu_control = 4'b0110;
                    end
                    3'b001: begin
                        //Branch if not equal
                        branch_type = 0;
                        alu_control = 4'b0110;
                    end
                    3'b100: begin
                        //Branch if less than (signed)
                        branch_type = 1'bx;
                        alu_control = 4'b0111;
                    end
                    // 3'b110: begin
                    //     //Branch if less than (unsigned)
                    // end 
                    // 3'b101: begin
                    //     //Branch if greater than (signed)
                    //     //Don't have support for greater than
                    // end
                    // 3'b111: begin
                    //     //Branch if greater than (unsigned)
                    //     //Don't have support for greater than 
                    // end
                    default: begin
                        branch_type = 1'bx; 
                        alu_control = 4'bxxxx;
                    end
                endcase
            end
            // 7'b1101111: begin
            //     //This is the J-type opcode
            //     reg_write = 0;
            //     mem_write = 0;
            //     mem_to_reg = 0;
            //     alu_src = 0;
            //     branch = 0;
            //     branch_type = 1'bx;
            //     alu_control = 4'd0;
            // end
            7'b0110011: begin
                //This is the R-type opcode 
                reg_write = 1;
                mem_write = 0;
                mem_to_reg = 0;
                alu_src = 0;
                branch = 0;
                branch_type = 1'bx;
                case (funct3) 
                    3'b000: begin
                        //ADD or SUB
                        if (funct7 == 7'b0000000) begin
                            alu_control = 4'b0010;
                        end
                        else if (funct7 == 7'b0100000) begin
                            alu_control = 4'b0110;
                        end
                        else begin
                            alu_control = 4'bxxxx;
                        end
                    end
                    3'b001: begin
                        //SLL
                        alu_control = 4'b0100;
                    end
                    3'b011: begin
                        //SLT
                        alu_control = 4'b0111;
                    end
                    3'b100: begin
                        //XOR
                        alu_control = 4'b0011;
                    end
                    3'b101: begin
                        //SRL 
                        alu_control = 4'b0101;
                    end
                    3'b110: begin
                        //OR
                        alu_control = 4'b0001;
                    end
                    3'b111: begin
                        //AND
                        alu_control = 4'b0000;
                    end
                    default: begin
                        alu_control = 4'bxxxx;
                    end
                endcase
            end
            default: begin
                reg_write = 1'bx;
                mem_write = 1'bx;
                mem_to_reg = 1'bx;
                alu_src = 1'bx;
                branch = 1'bx;
                branch_type = 1'bx;
                alu_control = 4'bxxxx;
            end
        endcase
    end


endmodule:control_unit
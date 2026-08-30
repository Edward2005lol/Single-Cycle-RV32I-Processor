module RISCVCore 
    (input logic clock, reset);

    logic [31:0] pc, pc_next, pc_plus4, branch_target;
    logic [31:0] instruction;
    logic [31:0] rs1_data, rs2_data, imm_out, alu_operand_b, alu_result, write_back_data, mem_read_data;
    logic [4:0]  rs1_addr, rs2_addr, rd_addr;
    logic [6:0]  opcode, funct7;
    logic [2:0]  funct3;
    logic        reg_write, mem_write, mem_to_reg, alu_src, branch, branch_type, zero, take_branch;
    logic [3:0]  alu_control;

    //PC Register
    always_ff @(posedge clock) begin
        if (reset) begin
            pc <= 32'd0;
        end
        else begin
            pc <= pc_next;
        end
    end

    //Next PC value calculations
    assign pc_plus4 = pc + 4;
    assign branch_target = pc + imm_out;
    assign take_branch = branch & ~(zero ^ branch_type);
    assign pc_next = take_branch ? (branch_target) : pc_plus4;

    assign opcode = instruction[6:0];
    assign rd_addr = instruction[11:7];
    assign funct3 = instruction[14:12];
    assign rs1_addr = instruction[19:15];
    assign rs2_addr = instruction[24:20];
    assign funct7 = instruction[31:25];

    regfile registers (.rs1_addr(rs1_addr),
                       .rs2_addr(rs2_addr), 
                       .rd_addr(rd_addr), 
                       .reg_write(reg_write),
                       .write_data(write_back_data), 
                       .clock(clock), 
                       .reset(reset), 
                       .rs1_data(rs1_data), 
                       .rs2_data(rs2_data));


    imm_gen imm_generator(.instruction(instruction), 
                          .imm_out(imm_out));
   
    control_unit control (.opcode(opcode),
                          .funct3(funct3), 
                          .funct7(funct7), 
                          .reg_write(reg_write), 
                          .mem_write(mem_write), 
                          .mem_to_reg(mem_to_reg), 
                          .alu_src(alu_src), 
                          .branch(branch), 
                          .branch_type(branch_type), 
                          .alu_control(alu_control));

    assign alu_operand_b = alu_src ? imm_out : rs2_data;

    alu arithmetic (.operand_a(rs1_data), 
                    .operand_b(alu_operand_b), 
                    .alu_control(alu_control), 
                    .alu_result(alu_result), 
                    .zero(zero));
    
    
    assign write_back_data = mem_to_reg ? mem_read_data : alu_result;

    data_mem data (.clock(clock), 
                   .addr(alu_result), 
                   .write_data(rs2_data), 
                   .mem_write(mem_write), 
                   .mem_read(1'b1), 
                   .read_data(mem_read_data));
 
    instr_mem instruction_memory (.addr(pc), .instr(instruction));

endmodule:RISCVCore


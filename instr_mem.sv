module instr_mem 
    (input logic [31:0] addr,
     output logic [31:0] instr);

    logic [31:0] memory [255:0];

    initial begin
        $readmemh("program.mem", memory);
    end
    
    //Address bit slicing is log2(memory size)
    assign instr = memory[addr[9:2]];

endmodule:instr_mem
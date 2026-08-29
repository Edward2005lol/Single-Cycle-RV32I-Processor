    module alu_tb;
        
        logic [31:0] operand_a, operand_b;
        logic [3:0] alu_control;
        logic [31:0] alu_result;
        logic zero;

        alu dut (.operand_a(operand_a), .operand_b(operand_b), 
                .alu_control(alu_control), .alu_result(alu_result), 
                .zero(zero));
        integer and_wrong, or_wrong, add_wrong, sub_wrong, slt_wrong, xor_wrong;
        integer sll_wrong, srl_wrong, sra_wrong, zero_wrong;
        initial begin
            zero_wrong = 0;
            //Test AND
            and_wrong = 0;
            alu_control = 4'b0000;
            
            //Test case 1
            operand_a = 32'hF0F0F0F0; 
            operand_b = 32'h0FF00FF0;
            #5;
            if (alu_result != 32'h00F000F0) begin
                and_wrong = and_wrong + 1;
            end
            //Test case 2
            operand_a = 32'hFFFFFFFF;
            operand_b = 32'h00000000;
            #5;
            if (alu_result != 32'h00000000) begin
                and_wrong = and_wrong + 1;
            end
            if (zero != 1) begin
                zero_wrong = zero_wrong + 1;
            end
            //Test case 3
            operand_a = 32'hFFFFFFFF;
            operand_b = 32'hFFFFFFFF;
            #5;
            if (alu_result != 32'hFFFFFFFF) begin
                and_wrong = and_wrong + 1;
            end
            //Test case 4
            operand_a = 32'hAAAAAAAA;
            operand_b = 32'h55555555;
            #5;
            if (alu_result != 32'h00000000) begin
                and_wrong = and_wrong + 1;
            end
            if (zero != 1) begin
                zero_wrong = zero_wrong + 1;
            end
            //Test case 5
            operand_a = 32'h12345678;
            operand_b = 32'h0F0F0F0F;
            #5;
            if (alu_result != 32'h02040608) begin
                and_wrong = and_wrong + 1;
            end
            if (and_wrong > 0) begin
                $display("Your AND instruction is wrong \n");
            end
            else begin
                $display("Your AND instruction is working correctly \n");  
            end 

            //Test OR
            or_wrong = 0;
            alu_control = 4'b0001;
            //Test case 1
            operand_a = 32'hF0F0F0F0; 
            operand_b = 32'h0FF00FF0;
            #5;
            if (alu_result != 32'hFFF0FFF0) begin
                or_wrong = or_wrong + 1;
            end
            //Test case 2
            operand_a = 32'hFFFFFFFF;
            operand_b = 32'h00000000;
            #5;
            if (alu_result != 32'hFFFFFFFF) begin
                or_wrong = or_wrong + 1;
            end
            //Test case 3
            operand_a = 32'hAAAAAAAA;
            operand_b = 32'h55555555;
            #5;
            if (alu_result != 32'hFFFFFFFF) begin
                or_wrong = or_wrong + 1;
            end
            //Test case 4
            operand_a = 32'h00000000;
            operand_b = 32'h00000000;
            #5;
            if (alu_result != 32'h00000000) begin
                or_wrong = or_wrong + 1;
            end
            if (zero != 1) begin
                zero_wrong = zero_wrong + 1;
            end
            //Test case 5
            operand_a = 32'h12345678;
            operand_b = 32'h0F0F0F0F;
            #5;
            if (alu_result != 32'h1F3F5F7F) begin
                or_wrong = or_wrong + 1;
            end
            if (or_wrong > 0) begin
                $display("Your OR instruction is wrong \n");
            end
            else begin
                $display("Your OR instruction is working correctly \n");  
            end 

            //Test ADD
            add_wrong = 0;
            alu_control = 4'b0010;
            //Test case 1
            operand_a = 32'h00000005; 
            operand_b = 32'h0000000A;
            #5;
            if (alu_result != 32'h0000000F) begin
                add_wrong = add_wrong + 1;
            end
            //Test case 2
            operand_a = 32'hFFFFFFFF;
            operand_b = 32'h00000001;
            #5;
            if (alu_result != 32'h00000000) begin
                add_wrong = add_wrong + 1;
            end
            if (zero != 1) begin
                zero_wrong = zero_wrong + 1;
            end
            //Test case 3
            operand_a = 32'h7FFFFFFF;
            operand_b = 32'h00000001;
            #5;
            if (alu_result != 32'h80000000) begin
                add_wrong = add_wrong + 1;
            end
            //Test case 4
            operand_a = 32'hFFFFFFFF;
            operand_b = 32'hFFFFFFFF;
            #5;
            if (alu_result != 32'hFFFFFFFE) begin
                add_wrong = add_wrong + 1;
            end
            //Test case 5
            operand_a = 32'h12345678;
            operand_b = 32'h0F0F0F0F;
            #5;
            if (alu_result != 32'h21436587) begin
                add_wrong = add_wrong + 1;
            end
            if (add_wrong > 0) begin
                $display("Your ADD instruction is wrong \n");
            end
            else begin
                $display("Your ADD instruction is working correctly \n");  
            end 
            //Test SUB
            sub_wrong = 0;
            alu_control = 4'b0110;
            //Test case 1
            operand_a = 32'h0000000A; 
            operand_b = 32'h00000005;
            #5;
            if (alu_result != 32'h00000005) begin
                sub_wrong = sub_wrong + 1;
            end
            //Test case 2
            operand_a = 32'h00000005;
            operand_b = 32'h0000000A;
            #5;
            if (alu_result != 32'hFFFFFFFB) begin
                sub_wrong = sub_wrong + 1;
            end
            //Test case 3
            operand_a = 32'h00000000;
            operand_b = 32'h00000001;
            #5;
            if (alu_result != 32'hFFFFFFFF) begin
                sub_wrong = sub_wrong + 1;
            end
            //Test case 4
            operand_a = 32'h80000000;
            operand_b = 32'h00000001;
            #5;
            if (alu_result != 32'h7FFFFFFF) begin
                sub_wrong = sub_wrong + 1;
            end
            //Test case 5
            operand_a = 32'h12345678;
            operand_b = 32'h12345678;
            #5;
            if (alu_result != 32'h00000000) begin
                sub_wrong = sub_wrong + 1;
            end
            if (zero != 1) begin
                zero_wrong = zero_wrong + 1;
            end
            if (sub_wrong > 0) begin
                $display("Your SUB instruction is wrong \n");
            end
            else begin
                $display("Your SUB instruction is working correctly \n");  
            end 

            //Test SLT
            slt_wrong = 0;
            alu_control = 4'b0111;
            //Test case 1
            operand_a = 32'h00000005; 
            operand_b = 32'h0000000A;
            #5;
            if (alu_result != 32'h00000001) begin
                slt_wrong = slt_wrong + 1;
            end
            //Test case 2
            operand_a = 32'h0000000A;
            operand_b = 32'h00000005;
            #5;
            if (alu_result != 32'h00000000) begin
                slt_wrong = slt_wrong + 1;
            end
            if (zero != 1) begin
                zero_wrong = zero_wrong + 1;
            end
            //Test case 3
            operand_a = 32'hFFFFFFFF;
            operand_b = 32'h00000001;
            #5;
            if (alu_result != 32'h00000001) begin
                slt_wrong = slt_wrong + 1;
            end
            //Test case 4
            operand_a = 32'h00000001;
            operand_b = 32'hFFFFFFFF;
            #5;
            if (alu_result != 32'h00000000) begin
                slt_wrong = slt_wrong + 1;
            end
            if (zero != 1) begin
                zero_wrong = zero_wrong + 1;
            end
            //Test case 5
            operand_a = 32'h80000000;
            operand_b = 32'h7FFFFFFF;
            #5;
            if (alu_result != 32'h00000001) begin
                slt_wrong = slt_wrong + 1;
            end
            if (slt_wrong > 0) begin
                $display("Your SLT instruction is wrong \n");
            end
            else begin
                $display("Your SLT instruction is working correctly \n");  
            end 

            //Test XOR
            xor_wrong = 0;
            alu_control = 4'b0011;
            //Test case 1
            operand_a = 32'hF0F0F0F0; 
            operand_b = 32'h0FF00FF0;
            #5;
            if (alu_result != 32'hFF000000) begin
                xor_wrong = xor_wrong + 1;
            end
            //Test case 2
            operand_a = 32'hFFFFFFFF;
            operand_b = 32'h00000000;
            #5;
            if (alu_result != 32'hFFFFFFFF) begin
                xor_wrong = xor_wrong + 1;
            end
            //Test case 3
            operand_a = 32'hFFFFFFFF;
            operand_b = 32'hFFFFFFFF;
            #5;
            if (alu_result != 32'h00000000) begin
                xor_wrong = xor_wrong + 1;
            end
            if (zero != 1) begin
                zero_wrong = zero_wrong + 1;
            end
            //Test case 4
            operand_a = 32'hAAAAAAAA;
            operand_b = 32'h55555555;
            #5;
            if (alu_result != 32'hFFFFFFFF) begin
                xor_wrong = xor_wrong + 1;
            end
            //Test case 5
            operand_a = 32'h12345678;
            operand_b = 32'h12345678;
            #5;
            if (alu_result != 32'h00000000) begin
                xor_wrong = xor_wrong + 1;
            end
            if (zero != 1) begin
                zero_wrong = zero_wrong + 1;
            end
            if (xor_wrong > 0) begin
                $display("Your XOR instruction is wrong \n");
            end
            else begin
                $display("Your XOR instruction is working correctly \n");  
            end 

            //Test SLL
            sll_wrong = 0;
            alu_control = 4'b0100;
            //Test case 1
            operand_a = 32'h00000001; 
            operand_b = 32'h00000000;
            #5;
            if (alu_result != 32'h00000001) begin
                sll_wrong = sll_wrong + 1;
            end
            //Test case 2
            operand_a = 32'h00000001;
            operand_b = 32'h00000004;
            #5;
            if (alu_result != 32'h00000010) begin
                sll_wrong = sll_wrong + 1;
            end
            //Test case 3
            operand_a = 32'h00000001;
            operand_b = 32'h0000001F;
            #5;
            if (alu_result != 32'h80000000) begin
                sll_wrong = sll_wrong + 1;
            end
            //Test case 4
            operand_a = 32'hFFFFFFFF;
            operand_b = 32'h00000008;
            #5;
            if (alu_result != 32'hFFFFFF00) begin
                sll_wrong = sll_wrong + 1;
            end
            //Test case 5
            operand_a = 32'h00000001;
            operand_b = 32'h00000020;
            #5;
            if (alu_result != 32'h00000001) begin
                sll_wrong = sll_wrong + 1;
            end
            if (sll_wrong > 0) begin
                $display("Your SLL instruction is wrong \n");
            end
            else begin
                $display("Your SLL instruction is working correctly \n");  
            end 

            //Test SRL
            srl_wrong = 0;
            alu_control = 4'b0101;
            //Test case 1
            operand_a = 32'h00000010; 
            operand_b = 32'h00000000;
            #5;
            if (alu_result != 32'h00000010) begin
                srl_wrong = srl_wrong + 1;
            end
            //Test case 2
            operand_a = 32'h00000010;
            operand_b = 32'h00000004;
            #5;
            if (alu_result != 32'h00000001) begin
                srl_wrong = srl_wrong + 1;
            end
            //Test case 3
            operand_a = 32'h80000000;
            operand_b = 32'h0000001F;
            #5;
            if (alu_result != 32'h00000001) begin
                srl_wrong = srl_wrong + 1;
            end
            //Test case 4
            operand_a = 32'hFFFFFFFF;
            operand_b = 32'h00000008;
            #5;
            if (alu_result != 32'h00FFFFFF) begin
                srl_wrong = srl_wrong + 1;
            end
            //Test case 5
            operand_a = 32'h80000000;
            operand_b = 32'h00000020;
            #5;
            if (alu_result != 32'h80000000) begin
                srl_wrong = srl_wrong + 1;
            end
            if (srl_wrong > 0) begin
                $display("Your SRL instruction is wrong \n");
            end
            else begin
                $display("Your SRL instruction is working correctly \n");  
            end 

            //Test SRA
            sra_wrong = 0;
            alu_control = 4'b1000;
            //Test case 1
            operand_a = 32'h00000010; 
            operand_b = 32'h00000000;
            #5;
            if (alu_result != 32'h00000010) begin
                sra_wrong = sra_wrong + 1;
            end
            //Test case 2
            operand_a = 32'h00000010;
            operand_b = 32'h00000004;
            #5;
            if (alu_result != 32'h00000001) begin
                sra_wrong = sra_wrong + 1;
            end
            //Test case 3
            operand_a = 32'h80000000;
            operand_b = 32'h0000001F;
            #5;
            if (alu_result != 32'hFFFFFFFF) begin
                sra_wrong = sra_wrong + 1;
            end
            //Test case 4
            operand_a = 32'hFFFFFFF8;
            operand_b = 32'h00000001;
            #5;
            if (alu_result != 32'hFFFFFFFC) begin
                sra_wrong = sra_wrong + 1;
            end
            //Test case 5
            operand_a = 32'h80000000;
            operand_b = 32'h00000020;
            #5;
            if (alu_result != 32'h80000000) begin
                sra_wrong = sra_wrong + 1;
            end
            if (sra_wrong > 0) begin
                $display("Your SRA instruction is wrong \n");
            end
            else begin
                $display("Your SRA instruction is working correctly \n");  
            end

            //Report Zero Wrong tests
            if (zero_wrong > 0) begin
                $display("Your Zero variable is not working \n");
            end
            else begin
                $display("Your Zero variable is working correctly \n");  
            end

            //Test default case
            alu_control = 4'b1111;
            operand_a = 32'h00000001;
            operand_b = 32'h00000001;
            #5;
            if (alu_result !== 32'bx) begin
                $display("Your default case is not returning x \n");
            end
            else begin
                $display("Your default case is working correctly \n");
            end


            $finish;
        end
    endmodule:alu_tb


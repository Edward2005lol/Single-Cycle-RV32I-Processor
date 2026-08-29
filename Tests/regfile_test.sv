module regfile_test;
    logic clock;
    
    initial begin
        clock = 0;
        forever #5 clock = ~clock;
    end

    logic reset; 
    logic [4:0] rs1_addr, rs2_addr, rd_addr; 
    logic reg_write; 
    logic [31:0] write_data; 
    logic [31:0] rs1_data, rs2_data;

    regfile dut (.clock(clock), .reset(reset), .rs1_addr(rs1_addr),
                 .rs2_addr(rs2_addr), .rd_addr(rd_addr), 
                 .reg_write(reg_write), .write_data(write_data), 
                 .rs1_data(rs1_data), .rs2_data(rs2_data));
    
    integer i, j, k;
    integer reset_correct; 
    initial begin
        //See if reset works
        reset = 1;
        @(posedge clock);
        reset = 0;
        reset_correct = 1;
        for (i = 0; i < 16; i = i+1) begin
            rs1_addr = i;
            rs2_addr = 31-i;
            if (rs1_data != 32'd0 || rs2_data != 32'd0) begin
                $display("There is something wrong with your reset function! \n");
                if (rs1_data != 32'd0) begin
                    $display("Register %d was not reset correctly \n", rs1_addr);
                end
                if (rs2_data != 32'd0) begin
                    $display("Register %d was not reset correctly \n", rs2_addr);
                end
                reset_correct = 0;
            end
        end
        if (reset_correct == 1) begin
            $display("Your reset works as expected \n");
        end
        else begin
            $display("Take a look at ur test cases buddy \n");
        end
        //Check to see if writing to address 0 just gets us 0 
        reg_write = 1; 
        rd_addr = 5'd0;
        write_data = 32'd1;
        @(posedge clock);
        //Check to see that register 0 is still 0 and not 1
        reg_write = 0;
        rs1_addr = 5'd0;
        if (rs1_data != 32'd0) begin
            $display("You somehow wrote a value that was not 0 into the 0th register \n");
        end
        else begin
            $display("Writing to register 0 works as expected \n");
        end

        //Now we will test writing to every register 
        reg_write = 1;
        for (j = 1; j < 32; j = j+1) begin
            rd_addr = j;
            write_data = j;
            @(posedge clock);
        end
        @(posedge clock);
        
        //Stop writing 
        reg_write = 0;
        //Now we will check that every register has been written to 
        for (k = 0; k < 16; k = k+1) begin
            rs1_addr = k;
            rs2_addr = 31-k; 
            if (rs1_data != k) begin
                $display("The value you wrote to register %d incorrect \n", rs1_addr);
            end
            else begin
                $display("Register %d was written to correctly \n", rs1_addr);
            end
            if (rs2_data != 31-k) begin
                $display("The value you wrote to register %d is incorrect \n", rs2_addr);
            end
            else begin
                $display("Register %d was written to correctly \n", rs2_addr);
            end
        end

        @(posedge clock);
        $finish; 
    end

endmodule : regfile_test


    

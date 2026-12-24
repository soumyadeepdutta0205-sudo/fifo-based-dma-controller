`timescale 1ns/1ps

module basic_dma_tb;

    parameter ADDR_WIDTH = 8;
    parameter DATA_WIDTH = 32;

    reg clk;
    reg rst;

    reg start;

    reg [ADDR_WIDTH-1:0] src_addr;
    reg [ADDR_WIDTH-1:0] dst_addr;
    reg [ADDR_WIDTH-1:0] transfer_count;

    reg [DATA_WIDTH-1:0] read_data;
    wire [ADDR_WIDTH-1:0] read_addr;

    wire [ADDR_WIDTH-1:0] write_addr;
    wire [DATA_WIDTH-1:0] write_data;
    wire write_en;

    wire busy;
    wire done;

    reg [DATA_WIDTH-1:0] memory [0:255];

    integer i;

    integer cycle_count;
    integer start_cycle;
    integer end_cycle;
    integer latency_cycles;
    integer latency_ns;

    real throughput;

    basic_dma dut (

        .clk(clk),
        .rst(rst),

        .start(start),

        .src_addr(src_addr),
        .dst_addr(dst_addr),
        .transfer_count(transfer_count),

        .read_data(read_data),
        .read_addr(read_addr),

        .write_addr(write_addr),
        .write_data(write_data),
        .write_en(write_en),

        .busy(busy),
        .done(done)
    );

    always #5 clk = ~clk;

    always @(posedge clk) begin
        cycle_count = cycle_count + 1;
    end

    always @(*) begin
        read_data = memory[read_addr];
    end

    always @(posedge clk) begin

        if (write_en) begin

            memory[write_addr] <= write_data;

            $display(
                "TIME=%0t ns : WRITE ADDR=%0d DATA=%h",
                $time,
                write_addr,
                write_data
            );

        end

    end

    initial begin

        clk = 0;
        rst = 1;

        start = 0;

        cycle_count = 0;
        start_cycle = 0;
        end_cycle = 0;

        src_addr = 8'd0;
        dst_addr = 8'd100;
        transfer_count = 8'd32;

        for (i = 0; i < 256; i = i + 1)
            memory[i] = 32'h00000000;

        for (i = 0; i < 32; i = i + 1)
            memory[i] = 32'hAAAA0000 + (i + 1);

        #20;

        rst = 0;

        #10;

        start = 1;

        // Align start measurement to a clock edge
        @(posedge clk);
        start_cycle = cycle_count;

        start = 0;

        wait(done);

        // Wait one complete clock edge after DONE
        // so the final memory write is committed
        @(posedge clk);
        #1;

        end_cycle = cycle_count;

        latency_cycles = end_cycle - start_cycle;

        // Clock period = 10 ns
        latency_ns = latency_cycles * 10;

        // Throughput = words transferred / latency
        throughput = transfer_count * 1.0 / latency_cycles;

        $display("");
        $display("==============================================");
        $display("              BASIC DMA PERFORMANCE");
        $display("==============================================");

        $display("Transfer Size       : %0d words",
                 transfer_count);

        $display("Clock Frequency     : 100 MHz");

        $display("Clock Period        : 10 ns");

        $display("----------------------------------------------");

        $display("Start Cycle         : %0d",
                 start_cycle);

        $display("End Cycle           : %0d",
                 end_cycle);

        $display("Latency             : %0d cycles",
                 latency_cycles);

        $display("Latency             : %0d ns",
                 latency_ns);

        $display("Throughput          : %.3f words/cycle",
                 throughput);

        $display("==============================================");

        $display("");
        $display("==============================================");
        $display("           DESTINATION MEMORY CHECK");
        $display("==============================================");

        for (i = 100; i < 132; i = i + 1)

            $display(
                "MEM[%0d] = %h",
                i,
                memory[i]
            );

        $display("==============================================");

        #20;

        $display("");
        $display("BASIC DMA SIMULATION FINISHED.");
        $display("");

        $finish;

    end

    initial begin

        #1000;

        $display("");
        $display("ERROR: BASIC DMA SIMULATION TIMEOUT.");
        $display("");

        $finish;

    end

    initial begin

        $dumpfile("basic_dma_waveform.vcd");
        $dumpvars(0, basic_dma_tb);

    end

endmodule
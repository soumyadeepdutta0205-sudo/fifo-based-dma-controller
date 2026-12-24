`timescale 1ns/1ps

module burst_dma_tb;

    parameter ADDR_WIDTH   = 8;
    parameter DATA_WIDTH   = 32;
    parameter BURST_LENGTH = 4;

    reg clk;
    reg rst;
    reg start;

    reg [ADDR_WIDTH-1:0] src_addr;
    reg [ADDR_WIDTH-1:0] dst_addr;
    reg [ADDR_WIDTH-1:0] transfer_count;

    reg [DATA_WIDTH-1:0] read_data;
    wire [ADDR_WIDTH-1:0] read_addr;
    wire read_en;

    wire [ADDR_WIDTH-1:0] write_addr;
    wire [DATA_WIDTH-1:0] write_data;
    wire write_en;

    wire busy;
    wire done;

    reg [DATA_WIDTH-1:0] memory [0:255];

    integer i;

    integer start_time;
    integer end_time;

    integer start_cycle;
    integer end_cycle;

    integer latency_ns;
    integer latency_cycles;

    real throughput;

    burst_dma #(
        .ADDR_WIDTH(ADDR_WIDTH),
        .DATA_WIDTH(DATA_WIDTH),
        .BURST_LENGTH(BURST_LENGTH)
    ) dut (

        .clk(clk),
        .rst(rst),

        .start(start),

        .src_addr(src_addr),
        .dst_addr(dst_addr),
        .transfer_count(transfer_count),

        .read_data(read_data),
        .read_addr(read_addr),
        .read_en(read_en),

        .write_addr(write_addr),
        .write_data(write_data),
        .write_en(write_en),

        .busy(busy),
        .done(done)
    );

    always #5 clk = ~clk;

    always @(*) begin

        if (read_en)
            read_data = memory[read_addr];
        else
            read_data = 32'h00000000;

    end

    always @(posedge clk) begin

        if (write_en) begin

            memory[write_addr] <= write_data;

            $display(
                "TIME=%0t ns : BURST WRITE ADDR=%0d DATA=%h",
                $time,
                write_addr,
                write_data
            );

        end

    end

    initial begin

        $dumpfile("burst_dma_waveform.vcd");
        $dumpvars(0, burst_dma_tb);

    end

    initial begin

        clk = 0;
        rst = 1;
        start = 0;

        src_addr       = 8'd0;
        dst_addr       = 8'd100;
        transfer_count = 8'd32;

        for (i = 0; i < 256; i = i + 1)
            memory[i] = 32'h00000000;

        for (i = 0; i < 32; i = i + 1)
            memory[i] = 32'hAAAA0000 + (i + 1);

        #20;

        rst = 0;

        #10;

        start = 1;

        // Record start time
        start_time = $time;

        // Clock cycle at which transfer starts
        start_cycle = $time / 10;


        #10;

        start = 0;

        wait(done);

        // Record completion
        end_time = $time;

        // Clock cycle at which transfer ends
        end_cycle = $time / 10;

        latency_ns = end_time - start_time;

        latency_cycles = latency_ns / 10;

        throughput = transfer_count * 1.0 / latency_cycles;

        $display("");
        $display("==================================================");
        $display("              BURST DMA PERFORMANCE");
        $display("==================================================");

        $display(
            "Transfer Size       : %0d words",
            transfer_count
        );

        $display(
            "Burst Length        : %0d words",
            BURST_LENGTH
        );

        $display(
            "Clock Frequency     : 100 MHz"
        );

        $display(
            "Clock Period        : 10 ns"
        );

        $display("--------------------------------------------------");

        $display(
            "Start Cycle         : %0d",
            start_cycle
        );

        $display(
            "End Cycle           : %0d",
            end_cycle
        );

        $display(
            "Latency             : %0d ns",
            latency_ns
        );

        $display(
            "Latency             : %0d cycles",
            latency_cycles
        );

        $display(
            "Throughput          : %.3f words/cycle",
            throughput
        );

        $display("==================================================");

        #20;

        $display("");
        $display("==================================================");
        $display("            DESTINATION MEMORY CHECK");
        $display("==================================================");

        for (i = 100; i < 132; i = i + 1) begin

            $display(
                "MEM[%0d] = %h",
                i,
                memory[i]
            );

        end

        $display("==================================================");

        #20;

        $display("");
        $display("BURST DMA SIMULATION FINISHED.");
        $display("");

        $finish;

    end

    initial begin

        #1000;

        $display("");
        $display("ERROR: BURST DMA SIMULATION TIMEOUT.");
        $display("");

        $finish;

    end

endmodule
`timescale 1ns/1ps

module burst_dma #(
    parameter ADDR_WIDTH   = 8,
    parameter DATA_WIDTH   = 32,
    parameter BURST_LENGTH = 4
)(
    input  wire                  clk,
    input  wire                  rst,

    input  wire                  start,

    input  wire [ADDR_WIDTH-1:0] src_addr,
    input  wire [ADDR_WIDTH-1:0] dst_addr,
    input  wire [ADDR_WIDTH-1:0] transfer_count,

    input  wire [DATA_WIDTH-1:0] read_data,
    output reg  [ADDR_WIDTH-1:0] read_addr,
    output reg                   read_en,

    output reg  [ADDR_WIDTH-1:0] write_addr,
    output reg  [DATA_WIDTH-1:0] write_data,
    output reg                   write_en,

    output reg                   busy,
    output reg                   done
);


    localparam IDLE  = 2'b00;
    localparam FILL  = 2'b01;
    localparam DRAIN = 2'b10;

    reg [1:0] state;

    reg [ADDR_WIDTH-1:0] src_reg;
    reg [ADDR_WIDTH-1:0] dst_reg;

    reg [ADDR_WIDTH-1:0] remaining;

    reg [ADDR_WIDTH-1:0] burst_count;

    reg [ADDR_WIDTH-1:0] buffer_count;


    reg [DATA_WIDTH-1:0] burst_buffer [0:BURST_LENGTH-1];

    integer i;

    always @(*) begin

        read_addr = 0;
        read_en   = 0;

        if (state == FILL) begin

            read_addr = src_reg + burst_count;
            read_en   = 1;

        end

    end

    always @(posedge clk or posedge rst) begin

        if (rst) begin

            state        <= IDLE;

            src_reg      <= 0;
            dst_reg      <= 0;

            remaining    <= 0;
            burst_count  <= 0;
            buffer_count <= 0;

            write_addr   <= 0;
            write_data   <= 0;
            write_en     <= 0;

            busy         <= 0;
            done         <= 0;

            for (i = 0; i < BURST_LENGTH; i = i + 1)
                burst_buffer[i] <= 0;

        end

        else begin

            write_en <= 0;
            done     <= 0;

            case (state)

                IDLE: begin

                    busy <= 0;

                    if (start && transfer_count != 0) begin

                        src_reg   <= src_addr;
                        dst_reg   <= dst_addr;
                        remaining <= transfer_count;

                        burst_count  <= 0;
                        buffer_count <= 0;

                        busy  <= 1;
                        state <= FILL;

                    end

                end

                FILL: begin

                    busy <= 1;

                    burst_buffer[burst_count] <= read_data;

                    if ((burst_count == BURST_LENGTH - 1) ||
                        (burst_count == remaining - 1)) begin

                        if (remaining < BURST_LENGTH)
                            buffer_count <= remaining;
                        else
                            buffer_count <= BURST_LENGTH;

                        burst_count <= 0;

                        state <= DRAIN;

                    end

                    else begin

                        burst_count <= burst_count + 1;

                    end

                end

                DRAIN: begin

                    busy <= 1;

                    write_addr <= dst_reg + burst_count;
                    write_data <= burst_buffer[burst_count];
                    write_en   <= 1;

                    if (burst_count == buffer_count - 1) begin

                        if (remaining <= BURST_LENGTH) begin

                            remaining <= 0;

                            busy <= 0;
                            done <= 1;

                            state <= IDLE;

                        end

                        else begin

                            src_reg <= src_reg + BURST_LENGTH;
                            dst_reg <= dst_reg + BURST_LENGTH;

                            remaining <= remaining - BURST_LENGTH;

                            burst_count  <= 0;
                            buffer_count <= 0;

                            state <= FILL;

                        end

                    end

                    else begin

                        burst_count <= burst_count + 1;

                    end

                end

                default: begin

                    state <= IDLE;
                    busy  <= 0;

                end

            endcase

        end

    end

endmodule
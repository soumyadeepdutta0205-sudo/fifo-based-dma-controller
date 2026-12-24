`timescale 1ns/1ps

module basic_dma #(
    parameter ADDR_WIDTH = 8,
    parameter DATA_WIDTH = 32
)(
    input  wire                  clk,
    input  wire                  rst,

    input  wire                  start,

    input  wire [ADDR_WIDTH-1:0] src_addr,
    input  wire [ADDR_WIDTH-1:0] dst_addr,
    input  wire [ADDR_WIDTH-1:0] transfer_count,

    input  wire [DATA_WIDTH-1:0] read_data,
    output reg  [ADDR_WIDTH-1:0] read_addr,

    output reg  [ADDR_WIDTH-1:0] write_addr,
    output reg  [DATA_WIDTH-1:0] write_data,
    output reg                   write_en,

    output reg                   busy,
    output reg                   done
);

    localparam IDLE  = 2'b00;
    localparam READ  = 2'b01;
    localparam WRITE = 2'b10;

    reg [1:0] state;

    reg [ADDR_WIDTH-1:0] src_reg;
    reg [ADDR_WIDTH-1:0] dst_reg;
    reg [ADDR_WIDTH-1:0] count_reg;

    reg [DATA_WIDTH-1:0] data_reg;

    always @(posedge clk or posedge rst) begin

        if (rst) begin

            state          <= IDLE;

            src_reg        <= 0;
            dst_reg        <= 0;
            count_reg      <= 0;

            read_addr      <= 0;
            write_addr     <= 0;
            write_data     <= 0;

            data_reg       <= 0;

            write_en       <= 0;
            busy           <= 0;
            done           <= 0;

        end else begin

            write_en <= 0;
            done     <= 0;

            case (state)

                IDLE: begin

                    busy <= 0;

                    if (start && transfer_count != 0) begin

                        src_reg   <= src_addr;
                        dst_reg   <= dst_addr;
                        count_reg <= transfer_count;

                        busy  <= 1;
                        state <= READ;

                    end

                end


                READ: begin

                    read_addr <= src_reg;

                    data_reg <= read_data;

                    state <= WRITE;

                end


                WRITE: begin

                    write_addr <= dst_reg;
                    write_data <= data_reg;
                    write_en   <= 1;

                    if (count_reg == 1) begin

                        count_reg <= 0;

                        busy  <= 0;
                        done  <= 1;

                        state <= IDLE;

                    end else begin

                        src_reg   <= src_reg + 1;
                        dst_reg   <= dst_reg + 1;
                        count_reg <= count_reg - 1;

                        state <= READ;

                    end

                end

                default: state <= IDLE;

            endcase

        end

    end

endmodule
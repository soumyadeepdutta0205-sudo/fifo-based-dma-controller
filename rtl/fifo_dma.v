module fifo_dma #(
    parameter ADDR_WIDTH = 8,
    parameter DATA_WIDTH = 32,
    parameter FIFO_DEPTH = 4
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

    // =========================================================
    // 4-ENTRY FIFO STORAGE
    // Explicit registers instead of a Verilog memory array
    // =========================================================

    reg [DATA_WIDTH-1:0] fifo0;
    reg [DATA_WIDTH-1:0] fifo1;
    reg [DATA_WIDTH-1:0] fifo2;
    reg [DATA_WIDTH-1:0] fifo3;

    // =========================================================
    // FIFO POINTERS / CONTROL
    // =========================================================

    reg [1:0] wr_ptr;
    reg [1:0] rd_ptr;

    reg [ADDR_WIDTH:0] fifo_count;

    reg [ADDR_WIDTH-1:0] remaining;

    reg [ADDR_WIDTH-1:0] src_reg;
    reg [ADDR_WIDTH-1:0] dst_reg;

    wire fifo_empty;
    wire fifo_full;

    assign fifo_empty = (fifo_count == 0);
    assign fifo_full  = (fifo_count == FIFO_DEPTH);

    // =========================================================
    // FIFO PUSH / POP
    // =========================================================

    wire fifo_push;
    wire fifo_pop;

    assign fifo_push =
        busy &&
        !fifo_full &&
        (remaining != 0);

    assign fifo_pop =
        busy &&
        !fifo_empty;

    // =========================================================
    // READ INTERFACE
    // =========================================================

    always @(*) begin

        read_addr = src_reg;
        read_en   = 0;

        if (fifo_push)
            read_en = 1;

    end

    // =========================================================
    // WRITE INTERFACE
    // =========================================================

    always @(*) begin

        write_addr = dst_reg;
        write_data = 0;
        write_en   = 0;

        if (fifo_pop) begin

            write_en = 1;

            case (rd_ptr)

                2'd0:
                    write_data = fifo0;

                2'd1:
                    write_data = fifo1;

                2'd2:
                    write_data = fifo2;

                2'd3:
                    write_data = fifo3;

                default:
                    write_data = 0;

            endcase

        end

    end

    // =========================================================
    // FIFO DMA CONTROL
    // =========================================================

    always @(posedge clk or posedge rst) begin

        if (rst) begin

            busy       <= 0;
            done       <= 0;

            src_reg    <= 0;
            dst_reg    <= 0;
            remaining  <= 0;

            wr_ptr     <= 0;
            rd_ptr     <= 0;
            fifo_count <= 0;

            fifo0      <= 0;
            fifo1      <= 0;
            fifo2      <= 0;
            fifo3      <= 0;

        end

        else begin

            // -------------------------------------------------
            // DONE IS A ONE-CYCLE PULSE
            // -------------------------------------------------

            done <= 0;

            // -------------------------------------------------
            // IDLE
            // -------------------------------------------------

            if (!busy) begin

                if (start && transfer_count != 0) begin

                    busy       <= 1;

                    src_reg    <= src_addr;
                    dst_reg     <= dst_addr;
                    remaining  <= transfer_count;

                    wr_ptr     <= 0;
                    rd_ptr     <= 0;
                    fifo_count <= 0;

                end

            end

            // -------------------------------------------------
            // DMA ACTIVE
            // -------------------------------------------------

            else begin

                // =============================================
                // FIFO PUSH
                // =============================================

                if (fifo_push) begin

                    case (wr_ptr)

                        2'd0:
                            fifo0 <= read_data;

                        2'd1:
                            fifo1 <= read_data;

                        2'd2:
                            fifo2 <= read_data;

                        2'd3:
                            fifo3 <= read_data;

                        default:
                            fifo0 <= read_data;

                    endcase

                    // Advance write pointer

                    if (wr_ptr == FIFO_DEPTH - 1)
                        wr_ptr <= 0;
                    else
                        wr_ptr <= wr_ptr + 1;

                    // Advance source address

                    src_reg <= src_reg + 1;

                    // Reduce remaining transfer count

                    remaining <= remaining - 1;

                end

                // =============================================
                // FIFO POP
                // =============================================

                if (fifo_pop) begin

                    // Advance read pointer

                    if (rd_ptr == FIFO_DEPTH - 1)
                        rd_ptr <= 0;
                    else
                        rd_ptr <= rd_ptr + 1;

                    // Advance destination address

                    dst_reg <= dst_reg + 1;

                end

                // =============================================
                // FIFO COUNT
                // =============================================

                case ({fifo_push, fifo_pop})

                    2'b10:
                        fifo_count <= fifo_count + 1;

                    2'b01:
                        fifo_count <= fifo_count - 1;

                    2'b11:
                        fifo_count <= fifo_count;

                    default:
                        fifo_count <= fifo_count;

                endcase

                // =============================================
                // TRANSFER COMPLETE
                // =============================================

                if ((remaining == 0) &&
                    (fifo_count == 1) &&
                    fifo_pop) begin

                    busy <= 0;
                    done <= 1;

                end

            end

        end

    end

endmodule

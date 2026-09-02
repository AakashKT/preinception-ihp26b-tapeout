`default_nettype none

// `include "command_processor.v"
// `include "uart_packet.v"

module tt_um_preinception_top (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // will go high when the design is enabled
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

    reg rst_n_i;
    reg [7:0] cnt;

    always @(posedge clk or negedge rst_n)
      if (~rst_n) rst_n_i <= 1'b0;
      else rst_n_i <= 1'b1;

    always @(posedge clk or negedge rst_n_i)
      if (~rst_n_i) cnt <= 0;
      else cnt <= cnt + 1;

    assign uo_out  = ~rst_n ? ui_in : ui_in[0] ? cnt : uio_in;
    assign uio_out = ui_in[0] ? cnt : 8'h00;
    assign uio_oe  = rst_n && ui_in[0] ? 8'hff : 8'h00;

    // avoid linter warning about unused pins:
    wire _unused_pins = ena;

    // assign uo_out[0] = 1'b0;
    // assign uo_out[1] = 1'b0;
    // assign uo_out[2] = 1'b0;
    // assign uo_out[3] = 1'b0;
    // assign uo_out[5] = 1'b0;
    // assign uo_out[6] = 1'b0;
    // assign uo_out[7] = 1'b0;

    // assign uio_out = 8'b00000000;
    // assign uio_oe  = 8'b00000000;

    // wire [63:0] rx_packet;
    // wire rx_packet_ready;

    // wire [63:0] tx_packet;
    // wire tx_packet_ready;
    // wire tx_packet_sent;

    // reg [7:0] uart_tx_reg;
    // reg rst_n_i;
    // // wire uart_tx_wire;
    // assign uo_out = ~rst_n ? 8'b0 : uart_tx_reg;

    // always @(posedge clk or negedge rst_n)
    //   if (~rst_n) rst_n_i <= 1'b0;
    //   else rst_n_i <= 1'b1;

    // always @(posedge clk or negedge rst_n_i)
    // begin
    //     if(~rst_n_i)
    //     begin
    //         uart_tx_reg <= 8'd0;
    //     end
    //     else
    //     begin
    //         uart_tx_reg <= uart_tx_reg + 1;
    //     end
    // end

    // UARTPacket #(.DELAY_WAIT(5208)) uartPacket(
    //     .extern_clock(clk),
    //     .extern_uart_rx(ui_in[3]),
    //     .extern_uart_tx(uart_tx_wire),
    //     .extern_reset(rst_p),
    //     .rx_packet_flat(rx_packet),
    //     .rx_packet_ready(rx_packet_ready),
    //     .tx_packet_flat(tx_packet),
    //     .tx_packet_ready(tx_packet_ready),
    //     .tx_packet_sent(tx_packet_sent)
    // );

    // CommandProcessor cp(
    //     .extern_clock(clk),
    //     .extern_reset(rst_p),
    //     .rx_packet(rx_packet),
    //     .rx_packet_ready(rx_packet_ready),
    //     .tx_packet(tx_packet),
    //     .tx_packet_ready(tx_packet_ready),
    //     .tx_packet_sent(tx_packet_sent)
    // );

    // wire _unused_pins = &{uio_in, ui_in, ena};

endmodule
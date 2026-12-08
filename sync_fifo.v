module sync_fifo(
  input clk, rst, wr_en, rd_en,
  input [7:0] data_in,
  output reg [7:0] data_out,
  output full, empty
);

  reg [7:0] mem [0:3];
  reg [2:0] wr_ptr, rd_ptr;
  reg [2:0] count;

  assign full = (count == 4);
  assign empty = (count == 0);

  always @(posedge clk) begin
    if(rst) begin
      wr_ptr <= 0;
      rd_ptr <= 0;
      count <= 0;
      data_out <= 0;
    end
    else begin
      if(wr_en && !full) begin
        mem[wr_ptr[1:0]] <= data_in;
        wr_ptr <= wr_ptr + 1;
        count <= count + 1;
      end
      if(rd_en && !empty) begin
        data_out <= mem[rd_ptr[1:0]];
        rd_ptr <= rd_ptr + 1;
        count <= count - 1;
      end
    end
  end
endmodule

  module tb;
  reg clk, rst, wr_en, rd_en;
  reg [7:0] data_in;
  wire [7:0] data_out;
  wire full, empty;

  sync_fifo uut(
    .clk(clk), .rst(rst),
    .wr_en(wr_en), .rd_en(rd_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full), .empty(empty)
  );

  always #5 clk = ~clk;

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars;
    clk=0; rst=1; wr_en=0; rd_en=0;
    #10 rst=0;

    wr_en=1; data_in=5; #10;
    data_in=7; #10;
    data_in=9; #10;
    wr_en=0;

    rd_en=1; #10; #10; #10;
    rd_en=0;

    #10 $finish;
  end
endmodule

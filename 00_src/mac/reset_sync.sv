module reset_sync (
  input  logic i_clk,
  input  logic i_rstn,
  output logic o_rstn
);

//====================================DECLARATION==============================================================//

  logic rst_ff1;

//============================================================================================================//

//==========================================MODULE============================================================//

  // Assert bất đồng bộ (i_rstn = 0 xóa ngay), nhả (release) đồng bộ theo i_clk sau 2 cạnh lên
  d_ffnbits #(.WIDTH(1)) u_dff_rst1 (.i_d(1'b1),    .i_clk(i_clk), .i_rstn(i_rstn), .i_en(1'b1), .o_q(rst_ff1));
  d_ffnbits #(.WIDTH(1)) u_dff_rst2 (.i_d(rst_ff1), .i_clk(i_clk), .i_rstn(i_rstn), .i_en(1'b1), .o_q(o_rstn));

//============================================================================================================//

endmodule
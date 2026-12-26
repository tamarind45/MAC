module mac (
  input  logic        clk_i,
  input  logic        rst_ni,
  input  logic [15:0] op_adat_i,
  input  logic [15:0] op_bdat_i,
  input  logic        op_vld_i,
  input  logic        op_clr_i,
  output logic [31:0] mac_dat_o,
  output logic        mac_vld_o,
  output logic        mac_ovf_o
);

//====================================DECLARATION==============================================================//

  logic        rstn_sync;

  // Tầng 1: thanh ghi operand (chỉ cập nhật khi op_vld_i = 1)
  logic [15:0] a_q;
  logic [15:0] b_q;
  logic        clr_q;

  // Đường valid
  logic        vld_q1;

  // Tổ hợp: nhân, cộng
  logic [31:0] mul_result;
  logic [31:0] acc_in;
  logic [31:0] acc_result;
  logic        add_cout;
  logic        ovf_now;
  logic        ovf_next;

//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//

  // op_clr_i = 1: cặp này bắt đầu tổng mới, Y <= A x B nên cộng với 0
  assign acc_in   = clr_q ? 32'd0 : mac_dat_o;
  // Cờ tràn sticky: giữ đến khi gặp cặp có clr
  assign ovf_next = clr_q ? ovf_now : (mac_ovf_o | ovf_now);

//============================================================================================================//

//==========================================MODULE============================================================//

  reset_sync u_rst_sync (.i_clk(clk_i), .i_rstn(rst_ni), .o_rstn(rstn_sync));

  // Tầng 1: operand + clr, enable = op_vld_i
  d_ffnbits #(.WIDTH(16)) u_dff_a   (.i_d(op_adat_i), .i_clk(clk_i), .i_rstn(rstn_sync), .i_en(op_vld_i), .o_q(a_q));
  d_ffnbits #(.WIDTH(16)) u_dff_b   (.i_d(op_bdat_i), .i_clk(clk_i), .i_rstn(rstn_sync), .i_en(op_vld_i), .o_q(b_q));
  d_ffnbits #(.WIDTH( 1)) u_dff_clr (.i_d(op_clr_i),  .i_clk(clk_i), .i_rstn(rstn_sync), .i_en(op_vld_i), .o_q(clr_q));

  multiplier16b u_multiplier (.i_a(a_q), .i_b(b_q), .o_product(mul_result));
  adder_32b     u_adder      (.i_a(mul_result), .i_b(acc_in), .o_sum(acc_result), .o_cout(add_cout), .o_ovf(ovf_now));

  // Đường valid: op_vld_i trễ L = 2 chu kỳ
  d_ffnbits #(.WIDTH( 1)) u_dff_vld1 (.i_d(op_vld_i), .i_clk(clk_i), .i_rstn(rstn_sync), .i_en(1'b1), .o_q(vld_q1));
  d_ffnbits #(.WIDTH( 1)) u_dff_vld2 (.i_d(vld_q1),   .i_clk(clk_i), .i_rstn(rstn_sync), .i_en(1'b1), .o_q(mac_vld_o));

  // Tầng 2: accumulator Y và cờ tràn, chỉ đổi khi cặp valid (vld_q1)
  d_ffnbits #(.WIDTH(32)) u_dff_acc (.i_d(acc_result), .i_clk(clk_i), .i_rstn(rstn_sync), .i_en(vld_q1), .o_q(mac_dat_o));
  d_ffnbits #(.WIDTH( 1)) u_dff_ovf (.i_d(ovf_next),   .i_clk(clk_i), .i_rstn(rstn_sync), .i_en(vld_q1), .o_q(mac_ovf_o));

//============================================================================================================//

endmodule
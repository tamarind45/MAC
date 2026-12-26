module partialproduct_gen_16b (
  input  logic [ 15:0] i_a,
  input  logic [  7:0] i_p1,
  input  logic [  7:0] i_n1,
  input  logic [  7:0] i_p2,
  input  logic [  7:0] i_n2,
  input  logic [  7:0] i_negc,
  output logic [135:0] o_pp,
  output logic [  7:0] o_cy
);

//==========================================MODULE============================================================//

  partialproduct_16b u_pp_00 (.i_a(i_a), .i_p1(i_p1[0]), .i_n1(i_n1[0]), .i_p2(i_p2[0]), .i_n2(i_n2[0]), .i_negc(i_negc[0]), .o_pp(o_pp[ 16:  0]), .o_cy(o_cy[0]));
  partialproduct_16b u_pp_01 (.i_a(i_a), .i_p1(i_p1[1]), .i_n1(i_n1[1]), .i_p2(i_p2[1]), .i_n2(i_n2[1]), .i_negc(i_negc[1]), .o_pp(o_pp[ 33: 17]), .o_cy(o_cy[1]));
  partialproduct_16b u_pp_02 (.i_a(i_a), .i_p1(i_p1[2]), .i_n1(i_n1[2]), .i_p2(i_p2[2]), .i_n2(i_n2[2]), .i_negc(i_negc[2]), .o_pp(o_pp[ 50: 34]), .o_cy(o_cy[2]));
  partialproduct_16b u_pp_03 (.i_a(i_a), .i_p1(i_p1[3]), .i_n1(i_n1[3]), .i_p2(i_p2[3]), .i_n2(i_n2[3]), .i_negc(i_negc[3]), .o_pp(o_pp[ 67: 51]), .o_cy(o_cy[3]));
  partialproduct_16b u_pp_04 (.i_a(i_a), .i_p1(i_p1[4]), .i_n1(i_n1[4]), .i_p2(i_p2[4]), .i_n2(i_n2[4]), .i_negc(i_negc[4]), .o_pp(o_pp[ 84: 68]), .o_cy(o_cy[4]));
  partialproduct_16b u_pp_05 (.i_a(i_a), .i_p1(i_p1[5]), .i_n1(i_n1[5]), .i_p2(i_p2[5]), .i_n2(i_n2[5]), .i_negc(i_negc[5]), .o_pp(o_pp[101: 85]), .o_cy(o_cy[5]));
  partialproduct_16b u_pp_06 (.i_a(i_a), .i_p1(i_p1[6]), .i_n1(i_n1[6]), .i_p2(i_p2[6]), .i_n2(i_n2[6]), .i_negc(i_negc[6]), .o_pp(o_pp[118:102]), .o_cy(o_cy[6]));
  partialproduct_16b u_pp_07 (.i_a(i_a), .i_p1(i_p1[7]), .i_n1(i_n1[7]), .i_p2(i_p2[7]), .i_n2(i_n2[7]), .i_negc(i_negc[7]), .o_pp(o_pp[135:119]), .o_cy(o_cy[7]));

//============================================================================================================//

endmodule
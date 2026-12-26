module booth_enc_16b (
  input  wire [15:0] i_b,
  output wire [ 7:0] o_p1,
  output wire [ 7:0] o_n1,
  output wire [ 7:0] o_p2,
  output wire [ 7:0] o_n2,
  output wire [ 7:0] o_negc
);

//====================================DECLARATION==============================================================//

  wire [16:0] b_temp;

//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//

  assign b_temp = {i_b, 1'b0}; // Thêm bit giả b[-1] = 0 ở vị trí thấp nhất

//============================================================================================================//

//==========================================MODULE============================================================//

  boothradix4 u_booth_00 (.i_b(b_temp[ 2: 0]), .o_p2(o_p2[0]), .o_n2(o_n2[0]), .o_n1(o_n1[0]), .o_p1(o_p1[0]), .o_negc(o_negc[0]));
  boothradix4 u_booth_01 (.i_b(b_temp[ 4: 2]), .o_p2(o_p2[1]), .o_n2(o_n2[1]), .o_n1(o_n1[1]), .o_p1(o_p1[1]), .o_negc(o_negc[1]));
  boothradix4 u_booth_02 (.i_b(b_temp[ 6: 4]), .o_p2(o_p2[2]), .o_n2(o_n2[2]), .o_n1(o_n1[2]), .o_p1(o_p1[2]), .o_negc(o_negc[2]));
  boothradix4 u_booth_03 (.i_b(b_temp[ 8: 6]), .o_p2(o_p2[3]), .o_n2(o_n2[3]), .o_n1(o_n1[3]), .o_p1(o_p1[3]), .o_negc(o_negc[3]));
  boothradix4 u_booth_04 (.i_b(b_temp[10: 8]), .o_p2(o_p2[4]), .o_n2(o_n2[4]), .o_n1(o_n1[4]), .o_p1(o_p1[4]), .o_negc(o_negc[4]));
  boothradix4 u_booth_05 (.i_b(b_temp[12:10]), .o_p2(o_p2[5]), .o_n2(o_n2[5]), .o_n1(o_n1[5]), .o_p1(o_p1[5]), .o_negc(o_negc[5]));
  boothradix4 u_booth_06 (.i_b(b_temp[14:12]), .o_p2(o_p2[6]), .o_n2(o_n2[6]), .o_n1(o_n1[6]), .o_p1(o_p1[6]), .o_negc(o_negc[6]));
  boothradix4 u_booth_07 (.i_b(b_temp[16:14]), .o_p2(o_p2[7]), .o_n2(o_n2[7]), .o_n1(o_n1[7]), .o_p1(o_p1[7]), .o_negc(o_negc[7]));

//============================================================================================================//

endmodule
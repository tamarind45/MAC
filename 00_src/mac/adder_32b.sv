module adder_32b (
  input  logic [31:0] i_a,
  input  logic [31:0] i_b,
  output logic [31:0] o_sum,
  output logic        o_cout,
  output logic        o_ovf
);

//====================================DECLARATION==============================================================//

  logic [30:0] carry;
  logic        cout_temp;

//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//

  assign o_cout = cout_temp;
  assign o_ovf  = carry[30] ^ cout_temp; // tràn có dấu = carry vào MSB xor carry ra khỏi MSB

//============================================================================================================//

//==========================================MODULE============================================================//

  fulladder u_fa_00 (.i_a(i_a[ 0]), .i_b(i_b[ 0]), .i_cin(1'b0), .o_sum(o_sum[ 0]), .o_cout(carry[0]));
  fulladder u_fa_01 (.i_a(i_a[ 1]), .i_b(i_b[ 1]), .i_cin(carry[0]), .o_sum(o_sum[ 1]), .o_cout(carry[1]));
  fulladder u_fa_02 (.i_a(i_a[ 2]), .i_b(i_b[ 2]), .i_cin(carry[1]), .o_sum(o_sum[ 2]), .o_cout(carry[2]));
  fulladder u_fa_03 (.i_a(i_a[ 3]), .i_b(i_b[ 3]), .i_cin(carry[2]), .o_sum(o_sum[ 3]), .o_cout(carry[3]));
  fulladder u_fa_04 (.i_a(i_a[ 4]), .i_b(i_b[ 4]), .i_cin(carry[3]), .o_sum(o_sum[ 4]), .o_cout(carry[4]));
  fulladder u_fa_05 (.i_a(i_a[ 5]), .i_b(i_b[ 5]), .i_cin(carry[4]), .o_sum(o_sum[ 5]), .o_cout(carry[5]));
  fulladder u_fa_06 (.i_a(i_a[ 6]), .i_b(i_b[ 6]), .i_cin(carry[5]), .o_sum(o_sum[ 6]), .o_cout(carry[6]));
  fulladder u_fa_07 (.i_a(i_a[ 7]), .i_b(i_b[ 7]), .i_cin(carry[6]), .o_sum(o_sum[ 7]), .o_cout(carry[7]));
  fulladder u_fa_08 (.i_a(i_a[ 8]), .i_b(i_b[ 8]), .i_cin(carry[7]), .o_sum(o_sum[ 8]), .o_cout(carry[8]));
  fulladder u_fa_09 (.i_a(i_a[ 9]), .i_b(i_b[ 9]), .i_cin(carry[8]), .o_sum(o_sum[ 9]), .o_cout(carry[9]));
  fulladder u_fa_10 (.i_a(i_a[10]), .i_b(i_b[10]), .i_cin(carry[9]), .o_sum(o_sum[10]), .o_cout(carry[10]));
  fulladder u_fa_11 (.i_a(i_a[11]), .i_b(i_b[11]), .i_cin(carry[10]), .o_sum(o_sum[11]), .o_cout(carry[11]));
  fulladder u_fa_12 (.i_a(i_a[12]), .i_b(i_b[12]), .i_cin(carry[11]), .o_sum(o_sum[12]), .o_cout(carry[12]));
  fulladder u_fa_13 (.i_a(i_a[13]), .i_b(i_b[13]), .i_cin(carry[12]), .o_sum(o_sum[13]), .o_cout(carry[13]));
  fulladder u_fa_14 (.i_a(i_a[14]), .i_b(i_b[14]), .i_cin(carry[13]), .o_sum(o_sum[14]), .o_cout(carry[14]));
  fulladder u_fa_15 (.i_a(i_a[15]), .i_b(i_b[15]), .i_cin(carry[14]), .o_sum(o_sum[15]), .o_cout(carry[15]));
  fulladder u_fa_16 (.i_a(i_a[16]), .i_b(i_b[16]), .i_cin(carry[15]), .o_sum(o_sum[16]), .o_cout(carry[16]));
  fulladder u_fa_17 (.i_a(i_a[17]), .i_b(i_b[17]), .i_cin(carry[16]), .o_sum(o_sum[17]), .o_cout(carry[17]));
  fulladder u_fa_18 (.i_a(i_a[18]), .i_b(i_b[18]), .i_cin(carry[17]), .o_sum(o_sum[18]), .o_cout(carry[18]));
  fulladder u_fa_19 (.i_a(i_a[19]), .i_b(i_b[19]), .i_cin(carry[18]), .o_sum(o_sum[19]), .o_cout(carry[19]));
  fulladder u_fa_20 (.i_a(i_a[20]), .i_b(i_b[20]), .i_cin(carry[19]), .o_sum(o_sum[20]), .o_cout(carry[20]));
  fulladder u_fa_21 (.i_a(i_a[21]), .i_b(i_b[21]), .i_cin(carry[20]), .o_sum(o_sum[21]), .o_cout(carry[21]));
  fulladder u_fa_22 (.i_a(i_a[22]), .i_b(i_b[22]), .i_cin(carry[21]), .o_sum(o_sum[22]), .o_cout(carry[22]));
  fulladder u_fa_23 (.i_a(i_a[23]), .i_b(i_b[23]), .i_cin(carry[22]), .o_sum(o_sum[23]), .o_cout(carry[23]));
  fulladder u_fa_24 (.i_a(i_a[24]), .i_b(i_b[24]), .i_cin(carry[23]), .o_sum(o_sum[24]), .o_cout(carry[24]));
  fulladder u_fa_25 (.i_a(i_a[25]), .i_b(i_b[25]), .i_cin(carry[24]), .o_sum(o_sum[25]), .o_cout(carry[25]));
  fulladder u_fa_26 (.i_a(i_a[26]), .i_b(i_b[26]), .i_cin(carry[25]), .o_sum(o_sum[26]), .o_cout(carry[26]));
  fulladder u_fa_27 (.i_a(i_a[27]), .i_b(i_b[27]), .i_cin(carry[26]), .o_sum(o_sum[27]), .o_cout(carry[27]));
  fulladder u_fa_28 (.i_a(i_a[28]), .i_b(i_b[28]), .i_cin(carry[27]), .o_sum(o_sum[28]), .o_cout(carry[28]));
  fulladder u_fa_29 (.i_a(i_a[29]), .i_b(i_b[29]), .i_cin(carry[28]), .o_sum(o_sum[29]), .o_cout(carry[29]));
  fulladder u_fa_30 (.i_a(i_a[30]), .i_b(i_b[30]), .i_cin(carry[29]), .o_sum(o_sum[30]), .o_cout(carry[30]));
  fulladder u_fa_31 (.i_a(i_a[31]), .i_b(i_b[31]), .i_cin(carry[30]), .o_sum(o_sum[31]), .o_cout(cout_temp));

//============================================================================================================//

endmodule
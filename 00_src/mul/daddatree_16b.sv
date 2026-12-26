module daddatree_16b (
  input  logic [118:0] i_pp,
  input  logic [ 15:0] i_pp7,
  input  logic [  7:0] i_cy,
  input  logic [  7:0] i_k_const,
  output logic [ 29:0] o_sum,
  output logic [ 29:0] o_carry
);

//====================================DECLARATION==============================================================//

  logic [90:0] s_fa;
  logic [90:0] c_fa;
  logic [13:0] s_ha;
  logic [13:0] c_ha;

//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//

  assign o_sum[ 0]   = i_pp[0];
  assign o_carry[ 0] = 1'b0;
  assign o_sum[ 1]   = i_pp[1];
  assign o_carry[ 1] = i_cy[0];
  assign o_sum[ 2]   = i_pp[2];
  assign o_carry[ 2] = i_pp[17];
  assign o_sum[ 3]   = i_cy[1];
  assign o_carry[ 3] = s_ha[12];
  assign o_sum[ 4]   = c_ha[12];
  assign o_carry[ 4] = s_fa[66];
  assign o_sum[ 5]   = c_fa[66];
  assign o_carry[ 5] = s_fa[67];
  assign o_sum[ 6]   = c_fa[67];
  assign o_carry[ 6] = s_fa[68];
  assign o_sum[ 7]   = c_fa[68];
  assign o_carry[ 7] = s_fa[69];
  assign o_sum[ 8]   = c_fa[69];
  assign o_carry[ 8] = s_fa[70];
  assign o_sum[ 9]   = c_fa[70];
  assign o_carry[ 9] = s_fa[71];
  assign o_sum[10]   = c_fa[71];
  assign o_carry[10] = s_fa[72];
  assign o_sum[11]   = c_fa[72];
  assign o_carry[11] = s_fa[73];
  assign o_sum[12]   = c_fa[73];
  assign o_carry[12] = s_fa[74];
  assign o_sum[13]   = c_fa[74];
  assign o_carry[13] = s_fa[75];
  assign o_sum[14]   = c_fa[75];
  assign o_carry[14] = s_fa[76];
  assign o_sum[15]   = c_fa[76];
  assign o_carry[15] = s_fa[77];
  assign o_sum[16]   = c_fa[77];
  assign o_carry[16] = s_fa[78];
  assign o_sum[17]   = c_fa[78];
  assign o_carry[17] = s_fa[79];
  assign o_sum[18]   = c_fa[79];
  assign o_carry[18] = s_fa[80];
  assign o_sum[19]   = c_fa[80];
  assign o_carry[19] = s_fa[81];
  assign o_sum[20]   = c_fa[81];
  assign o_carry[20] = s_fa[82];
  assign o_sum[21]   = c_fa[82];
  assign o_carry[21] = s_fa[83];
  assign o_sum[22]   = c_fa[83];
  assign o_carry[22] = s_fa[84];
  assign o_sum[23]   = c_fa[84];
  assign o_carry[23] = s_fa[85];
  assign o_sum[24]   = c_fa[85];
  assign o_carry[24] = s_fa[86];
  assign o_sum[25]   = c_fa[86];
  assign o_carry[25] = s_fa[87];
  assign o_sum[26]   = c_fa[87];
  assign o_carry[26] = s_fa[88];
  assign o_sum[27]   = c_fa[88];
  assign o_carry[27] = s_fa[89];
  assign o_sum[28]   = c_fa[89];
  assign o_carry[28] = s_fa[90];
  assign o_sum[29]   = c_fa[90];
  assign o_carry[29] = s_ha[13];

//============================================================================================================//

//==========================================MODULE============================================================//

  // --- Stage 1: Target max height = 6 ---
  halfadder u_ha_000 (.i_a(i_pp[11]), .i_b(i_pp[26]), .o_sum(s_ha[ 0]), .o_carry(c_ha[ 0]));
  fulladder u_fa_000 (.i_a(i_pp[12]), .i_b(i_pp[27]), .i_cin(i_pp[42]), .o_sum(s_fa[  0]), .o_cout(c_fa[  0]));
  fulladder u_fa_001 (.i_a(i_pp[13]), .i_b(i_pp[28]), .i_cin(i_pp[43]), .o_sum(s_fa[  1]), .o_cout(c_fa[  1]));
  halfadder u_ha_001 (.i_a(i_pp[58]), .i_b(i_pp[73]), .o_sum(s_ha[ 1]), .o_carry(c_ha[ 1]));
  fulladder u_fa_002 (.i_a(i_pp[14]), .i_b(i_pp[29]), .i_cin(i_pp[44]), .o_sum(s_fa[  2]), .o_cout(c_fa[  2]));
  fulladder u_fa_003 (.i_a(i_pp[59]), .i_b(i_pp[74]), .i_cin(i_pp[89]), .o_sum(s_fa[  3]), .o_cout(c_fa[  3]));
  fulladder u_fa_004 (.i_a(i_pp[15]), .i_b(i_pp[30]), .i_cin(i_pp[45]), .o_sum(s_fa[  4]), .o_cout(c_fa[  4]));
  fulladder u_fa_005 (.i_a(i_pp[60]), .i_b(i_pp[75]), .i_cin(i_pp[90]), .o_sum(s_fa[  5]), .o_cout(c_fa[  5]));
  halfadder u_ha_002 (.i_a(i_pp[105]), .i_b(i_pp7[1]), .o_sum(s_ha[ 2]), .o_carry(c_ha[ 2]));
  fulladder u_fa_006 (.i_a(i_pp[16]), .i_b(i_pp[31]), .i_cin(i_pp[46]), .o_sum(s_fa[  6]), .o_cout(c_fa[  6]));
  fulladder u_fa_007 (.i_a(i_pp[61]), .i_b(i_pp[76]), .i_cin(i_pp[91]), .o_sum(s_fa[  7]), .o_cout(c_fa[  7]));
  fulladder u_fa_008 (.i_a(i_pp[106]), .i_b(i_pp7[2]), .i_cin(i_k_const[0]), .o_sum(s_fa[  8]), .o_cout(c_fa[  8]));
  fulladder u_fa_009 (.i_a(i_pp[32]), .i_b(i_pp[47]), .i_cin(i_pp[62]), .o_sum(s_fa[  9]), .o_cout(c_fa[  9]));
  fulladder u_fa_010 (.i_a(i_pp[77]), .i_b(i_pp[92]), .i_cin(i_pp[107]), .o_sum(s_fa[ 10]), .o_cout(c_fa[ 10]));
  halfadder u_ha_003 (.i_a(i_pp7[3]), .i_b(i_k_const[1]), .o_sum(s_ha[ 3]), .o_carry(c_ha[ 3]));
  fulladder u_fa_011 (.i_a(i_pp[33]), .i_b(i_pp[48]), .i_cin(i_pp[63]), .o_sum(s_fa[ 11]), .o_cout(c_fa[ 11]));
  fulladder u_fa_012 (.i_a(i_pp[78]), .i_b(i_pp[93]), .i_cin(i_pp[108]), .o_sum(s_fa[ 12]), .o_cout(c_fa[ 12]));
  fulladder u_fa_013 (.i_a(i_pp[49]), .i_b(i_pp[64]), .i_cin(i_pp[79]), .o_sum(s_fa[ 13]), .o_cout(c_fa[ 13]));
  halfadder u_ha_004 (.i_a(i_pp[94]), .i_b(i_pp[109]), .o_sum(s_ha[ 4]), .o_carry(c_ha[ 4]));
  fulladder u_fa_014 (.i_a(i_pp[50]), .i_b(i_pp[65]), .i_cin(i_pp[80]), .o_sum(s_fa[ 14]), .o_cout(c_fa[ 14]));
  halfadder u_ha_005 (.i_a(i_pp[66]), .i_b(i_pp[81]), .o_sum(s_ha[ 5]), .o_carry(c_ha[ 5]));

  // --- Stage 2: Target max height = 4 ---
  halfadder u_ha_006 (.i_a(i_pp[7]), .i_b(i_pp[22]), .o_sum(s_ha[ 6]), .o_carry(c_ha[ 6]));
  fulladder u_fa_015 (.i_a(i_pp[8]), .i_b(i_pp[23]), .i_cin(i_pp[38]), .o_sum(s_fa[ 15]), .o_cout(c_fa[ 15]));
  fulladder u_fa_016 (.i_a(i_pp[9]), .i_b(i_pp[24]), .i_cin(i_pp[39]), .o_sum(s_fa[ 16]), .o_cout(c_fa[ 16]));
  halfadder u_ha_007 (.i_a(i_pp[54]), .i_b(i_pp[69]), .o_sum(s_ha[ 7]), .o_carry(c_ha[ 7]));
  fulladder u_fa_017 (.i_a(i_pp[10]), .i_b(i_pp[25]), .i_cin(i_pp[40]), .o_sum(s_fa[ 17]), .o_cout(c_fa[ 17]));
  fulladder u_fa_018 (.i_a(i_pp[55]), .i_b(i_pp[70]), .i_cin(i_pp[85]), .o_sum(s_fa[ 18]), .o_cout(c_fa[ 18]));
  fulladder u_fa_019 (.i_a(i_pp[41]), .i_b(i_pp[56]), .i_cin(i_pp[71]), .o_sum(s_fa[ 19]), .o_cout(c_fa[ 19]));
  fulladder u_fa_020 (.i_a(i_pp[86]), .i_b(i_cy[5]), .i_cin(s_ha[0]), .o_sum(s_fa[ 20]), .o_cout(c_fa[ 20]));
  fulladder u_fa_021 (.i_a(i_pp[57]), .i_b(i_pp[72]), .i_cin(i_pp[87]), .o_sum(s_fa[ 21]), .o_cout(c_fa[ 21]));
  fulladder u_fa_022 (.i_a(i_pp[102]), .i_b(c_ha[0]), .i_cin(s_fa[0]), .o_sum(s_fa[ 22]), .o_cout(c_fa[ 22]));
  fulladder u_fa_023 (.i_a(i_pp[88]), .i_b(i_pp[103]), .i_cin(i_cy[6]), .o_sum(s_fa[ 23]), .o_cout(c_fa[ 23]));
  fulladder u_fa_024 (.i_a(c_fa[0]), .i_b(s_fa[1]), .i_cin(s_ha[1]), .o_sum(s_fa[ 24]), .o_cout(c_fa[ 24]));
  fulladder u_fa_025 (.i_a(i_pp[104]), .i_b(i_pp7[0]), .i_cin(c_fa[1]), .o_sum(s_fa[ 25]), .o_cout(c_fa[ 25]));
  fulladder u_fa_026 (.i_a(c_ha[1]), .i_b(s_fa[2]), .i_cin(s_fa[3]), .o_sum(s_fa[ 26]), .o_cout(c_fa[ 26]));
  fulladder u_fa_027 (.i_a(i_cy[7]), .i_b(c_fa[2]), .i_cin(c_fa[3]), .o_sum(s_fa[ 27]), .o_cout(c_fa[ 27]));
  fulladder u_fa_028 (.i_a(s_fa[4]), .i_b(s_fa[5]), .i_cin(s_ha[2]), .o_sum(s_fa[ 28]), .o_cout(c_fa[ 28]));
  fulladder u_fa_029 (.i_a(c_fa[4]), .i_b(c_fa[5]), .i_cin(c_ha[2]), .o_sum(s_fa[ 29]), .o_cout(c_fa[ 29]));
  fulladder u_fa_030 (.i_a(s_fa[6]), .i_b(s_fa[7]), .i_cin(s_fa[8]), .o_sum(s_fa[ 30]), .o_cout(c_fa[ 30]));
  fulladder u_fa_031 (.i_a(c_fa[6]), .i_b(c_fa[7]), .i_cin(c_fa[8]), .o_sum(s_fa[ 31]), .o_cout(c_fa[ 31]));
  fulladder u_fa_032 (.i_a(s_fa[9]), .i_b(s_fa[10]), .i_cin(s_ha[3]), .o_sum(s_fa[ 32]), .o_cout(c_fa[ 32]));
  fulladder u_fa_033 (.i_a(i_pp7[4]), .i_b(c_fa[9]), .i_cin(c_fa[10]), .o_sum(s_fa[ 33]), .o_cout(c_fa[ 33]));
  fulladder u_fa_034 (.i_a(c_ha[3]), .i_b(s_fa[11]), .i_cin(s_fa[12]), .o_sum(s_fa[ 34]), .o_cout(c_fa[ 34]));
  fulladder u_fa_035 (.i_a(i_pp7[5]), .i_b(i_k_const[2]), .i_cin(c_fa[11]), .o_sum(s_fa[ 35]), .o_cout(c_fa[ 35]));
  fulladder u_fa_036 (.i_a(c_fa[12]), .i_b(s_fa[13]), .i_cin(s_ha[4]), .o_sum(s_fa[ 36]), .o_cout(c_fa[ 36]));
  fulladder u_fa_037 (.i_a(i_pp[95]), .i_b(i_pp[110]), .i_cin(i_pp7[6]), .o_sum(s_fa[ 37]), .o_cout(c_fa[ 37]));
  fulladder u_fa_038 (.i_a(c_fa[13]), .i_b(c_ha[4]), .i_cin(s_fa[14]), .o_sum(s_fa[ 38]), .o_cout(c_fa[ 38]));
  fulladder u_fa_039 (.i_a(i_pp[96]), .i_b(i_pp[111]), .i_cin(i_pp7[7]), .o_sum(s_fa[ 39]), .o_cout(c_fa[ 39]));
  fulladder u_fa_040 (.i_a(i_k_const[3]), .i_b(c_fa[14]), .i_cin(s_ha[5]), .o_sum(s_fa[ 40]), .o_cout(c_fa[ 40]));
  fulladder u_fa_041 (.i_a(i_pp[67]), .i_b(i_pp[82]), .i_cin(i_pp[97]), .o_sum(s_fa[ 41]), .o_cout(c_fa[ 41]));
  fulladder u_fa_042 (.i_a(i_pp[112]), .i_b(i_pp7[8]), .i_cin(c_ha[5]), .o_sum(s_fa[ 42]), .o_cout(c_fa[ 42]));
  fulladder u_fa_043 (.i_a(i_pp[83]), .i_b(i_pp[98]), .i_cin(i_pp[113]), .o_sum(s_fa[ 43]), .o_cout(c_fa[ 43]));
  halfadder u_ha_008 (.i_a(i_pp7[9]), .i_b(i_k_const[4]), .o_sum(s_ha[ 8]), .o_carry(c_ha[ 8]));
  fulladder u_fa_044 (.i_a(i_pp[84]), .i_b(i_pp[99]), .i_cin(i_pp[114]), .o_sum(s_fa[ 44]), .o_cout(c_fa[ 44]));
  halfadder u_ha_009 (.i_a(i_pp[100]), .i_b(i_pp[115]), .o_sum(s_ha[ 9]), .o_carry(c_ha[ 9]));

  // --- Stage 3: Target max height = 3 ---
  halfadder u_ha_010 (.i_a(i_pp[5]), .i_b(i_pp[20]), .o_sum(s_ha[10]), .o_carry(c_ha[10]));
  fulladder u_fa_045 (.i_a(i_pp[6]), .i_b(i_pp[21]), .i_cin(i_pp[36]), .o_sum(s_fa[ 45]), .o_cout(c_fa[ 45]));
  fulladder u_fa_046 (.i_a(i_pp[37]), .i_b(i_pp[52]), .i_cin(i_cy[3]), .o_sum(s_fa[ 46]), .o_cout(c_fa[ 46]));
  fulladder u_fa_047 (.i_a(i_pp[53]), .i_b(i_pp[68]), .i_cin(c_ha[6]), .o_sum(s_fa[ 47]), .o_cout(c_fa[ 47]));
  fulladder u_fa_048 (.i_a(i_cy[4]), .i_b(c_fa[15]), .i_cin(s_fa[16]), .o_sum(s_fa[ 48]), .o_cout(c_fa[ 48]));
  fulladder u_fa_049 (.i_a(c_fa[16]), .i_b(c_ha[7]), .i_cin(s_fa[17]), .o_sum(s_fa[ 49]), .o_cout(c_fa[ 49]));
  fulladder u_fa_050 (.i_a(c_fa[17]), .i_b(c_fa[18]), .i_cin(s_fa[19]), .o_sum(s_fa[ 50]), .o_cout(c_fa[ 50]));
  fulladder u_fa_051 (.i_a(c_fa[19]), .i_b(c_fa[20]), .i_cin(s_fa[21]), .o_sum(s_fa[ 51]), .o_cout(c_fa[ 51]));
  fulladder u_fa_052 (.i_a(c_fa[21]), .i_b(c_fa[22]), .i_cin(s_fa[23]), .o_sum(s_fa[ 52]), .o_cout(c_fa[ 52]));
  fulladder u_fa_053 (.i_a(c_fa[23]), .i_b(c_fa[24]), .i_cin(s_fa[25]), .o_sum(s_fa[ 53]), .o_cout(c_fa[ 53]));
  fulladder u_fa_054 (.i_a(c_fa[25]), .i_b(c_fa[26]), .i_cin(s_fa[27]), .o_sum(s_fa[ 54]), .o_cout(c_fa[ 54]));
  fulladder u_fa_055 (.i_a(c_fa[27]), .i_b(c_fa[28]), .i_cin(s_fa[29]), .o_sum(s_fa[ 55]), .o_cout(c_fa[ 55]));
  fulladder u_fa_056 (.i_a(c_fa[29]), .i_b(c_fa[30]), .i_cin(s_fa[31]), .o_sum(s_fa[ 56]), .o_cout(c_fa[ 56]));
  fulladder u_fa_057 (.i_a(c_fa[31]), .i_b(c_fa[32]), .i_cin(s_fa[33]), .o_sum(s_fa[ 57]), .o_cout(c_fa[ 57]));
  fulladder u_fa_058 (.i_a(c_fa[33]), .i_b(c_fa[34]), .i_cin(s_fa[35]), .o_sum(s_fa[ 58]), .o_cout(c_fa[ 58]));
  fulladder u_fa_059 (.i_a(c_fa[35]), .i_b(c_fa[36]), .i_cin(s_fa[37]), .o_sum(s_fa[ 59]), .o_cout(c_fa[ 59]));
  fulladder u_fa_060 (.i_a(c_fa[37]), .i_b(c_fa[38]), .i_cin(s_fa[39]), .o_sum(s_fa[ 60]), .o_cout(c_fa[ 60]));
  fulladder u_fa_061 (.i_a(c_fa[39]), .i_b(c_fa[40]), .i_cin(s_fa[41]), .o_sum(s_fa[ 61]), .o_cout(c_fa[ 61]));
  fulladder u_fa_062 (.i_a(c_fa[41]), .i_b(c_fa[42]), .i_cin(s_fa[43]), .o_sum(s_fa[ 62]), .o_cout(c_fa[ 62]));
  fulladder u_fa_063 (.i_a(i_pp7[10]), .i_b(c_fa[43]), .i_cin(c_ha[8]), .o_sum(s_fa[ 63]), .o_cout(c_fa[ 63]));
  fulladder u_fa_064 (.i_a(i_pp7[11]), .i_b(i_k_const[5]), .i_cin(c_fa[44]), .o_sum(s_fa[ 64]), .o_cout(c_fa[ 64]));
  fulladder u_fa_065 (.i_a(i_pp[101]), .i_b(i_pp[116]), .i_cin(i_pp7[12]), .o_sum(s_fa[ 65]), .o_cout(c_fa[ 65]));
  halfadder u_ha_011 (.i_a(i_pp[117]), .i_b(i_pp7[13]), .o_sum(s_ha[11]), .o_carry(c_ha[11]));

  // --- Stage 4: Target max height = 2 ---
  halfadder u_ha_012 (.i_a(i_pp[3]), .i_b(i_pp[18]), .o_sum(s_ha[12]), .o_carry(c_ha[12]));
  fulladder u_fa_066 (.i_a(i_pp[4]), .i_b(i_pp[19]), .i_cin(i_pp[34]), .o_sum(s_fa[ 66]), .o_cout(c_fa[ 66]));
  fulladder u_fa_067 (.i_a(i_pp[35]), .i_b(i_cy[2]), .i_cin(s_ha[10]), .o_sum(s_fa[ 67]), .o_cout(c_fa[ 67]));
  fulladder u_fa_068 (.i_a(i_pp[51]), .i_b(c_ha[10]), .i_cin(s_fa[45]), .o_sum(s_fa[ 68]), .o_cout(c_fa[ 68]));
  fulladder u_fa_069 (.i_a(s_ha[6]), .i_b(c_fa[45]), .i_cin(s_fa[46]), .o_sum(s_fa[ 69]), .o_cout(c_fa[ 69]));
  fulladder u_fa_070 (.i_a(s_fa[15]), .i_b(c_fa[46]), .i_cin(s_fa[47]), .o_sum(s_fa[ 70]), .o_cout(c_fa[ 70]));
  fulladder u_fa_071 (.i_a(s_ha[7]), .i_b(c_fa[47]), .i_cin(s_fa[48]), .o_sum(s_fa[ 71]), .o_cout(c_fa[ 71]));
  fulladder u_fa_072 (.i_a(s_fa[18]), .i_b(c_fa[48]), .i_cin(s_fa[49]), .o_sum(s_fa[ 72]), .o_cout(c_fa[ 72]));
  fulladder u_fa_073 (.i_a(s_fa[20]), .i_b(c_fa[49]), .i_cin(s_fa[50]), .o_sum(s_fa[ 73]), .o_cout(c_fa[ 73]));
  fulladder u_fa_074 (.i_a(s_fa[22]), .i_b(c_fa[50]), .i_cin(s_fa[51]), .o_sum(s_fa[ 74]), .o_cout(c_fa[ 74]));
  fulladder u_fa_075 (.i_a(s_fa[24]), .i_b(c_fa[51]), .i_cin(s_fa[52]), .o_sum(s_fa[ 75]), .o_cout(c_fa[ 75]));
  fulladder u_fa_076 (.i_a(s_fa[26]), .i_b(c_fa[52]), .i_cin(s_fa[53]), .o_sum(s_fa[ 76]), .o_cout(c_fa[ 76]));
  fulladder u_fa_077 (.i_a(s_fa[28]), .i_b(c_fa[53]), .i_cin(s_fa[54]), .o_sum(s_fa[ 77]), .o_cout(c_fa[ 77]));
  fulladder u_fa_078 (.i_a(s_fa[30]), .i_b(c_fa[54]), .i_cin(s_fa[55]), .o_sum(s_fa[ 78]), .o_cout(c_fa[ 78]));
  fulladder u_fa_079 (.i_a(s_fa[32]), .i_b(c_fa[55]), .i_cin(s_fa[56]), .o_sum(s_fa[ 79]), .o_cout(c_fa[ 79]));
  fulladder u_fa_080 (.i_a(s_fa[34]), .i_b(c_fa[56]), .i_cin(s_fa[57]), .o_sum(s_fa[ 80]), .o_cout(c_fa[ 80]));
  fulladder u_fa_081 (.i_a(s_fa[36]), .i_b(c_fa[57]), .i_cin(s_fa[58]), .o_sum(s_fa[ 81]), .o_cout(c_fa[ 81]));
  fulladder u_fa_082 (.i_a(s_fa[38]), .i_b(c_fa[58]), .i_cin(s_fa[59]), .o_sum(s_fa[ 82]), .o_cout(c_fa[ 82]));
  fulladder u_fa_083 (.i_a(s_fa[40]), .i_b(c_fa[59]), .i_cin(s_fa[60]), .o_sum(s_fa[ 83]), .o_cout(c_fa[ 83]));
  fulladder u_fa_084 (.i_a(s_fa[42]), .i_b(c_fa[60]), .i_cin(s_fa[61]), .o_sum(s_fa[ 84]), .o_cout(c_fa[ 84]));
  fulladder u_fa_085 (.i_a(s_ha[8]), .i_b(c_fa[61]), .i_cin(s_fa[62]), .o_sum(s_fa[ 85]), .o_cout(c_fa[ 85]));
  fulladder u_fa_086 (.i_a(s_fa[44]), .i_b(c_fa[62]), .i_cin(s_fa[63]), .o_sum(s_fa[ 86]), .o_cout(c_fa[ 86]));
  fulladder u_fa_087 (.i_a(s_ha[9]), .i_b(c_fa[63]), .i_cin(s_fa[64]), .o_sum(s_fa[ 87]), .o_cout(c_fa[ 87]));
  fulladder u_fa_088 (.i_a(c_ha[9]), .i_b(c_fa[64]), .i_cin(s_fa[65]), .o_sum(s_fa[ 88]), .o_cout(c_fa[ 88]));
  fulladder u_fa_089 (.i_a(i_k_const[6]), .i_b(c_fa[65]), .i_cin(s_ha[11]), .o_sum(s_fa[ 89]), .o_cout(c_fa[ 89]));
  fulladder u_fa_090 (.i_a(i_pp[118]), .i_b(i_pp7[14]), .i_cin(c_ha[11]), .o_sum(s_fa[ 90]), .o_cout(c_fa[ 90]));
  halfadder u_ha_013 (.i_a(i_pp7[15]), .i_b(i_k_const[7]), .o_sum(s_ha[13]), .o_carry(c_ha[13]));
//============================================================================================================//

endmodule
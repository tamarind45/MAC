module brentkung_32b (
  input  logic [31:0] i_a,
  input  logic [31:0] i_b,
  output logic [31:0] o_sum,
  output logic        o_cout,
  output logic        o_ovf
);

//====================================DECLARATION==============================================================//

  logic [31:0] p;
  logic [31:0] g;
  logic [25:0] g_bc;
  logic [25:0] p_bc;
  logic [30:0] g_gc;

//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//

  assign p         = i_a ^ i_b;
  assign g         = i_a & i_b;
  assign o_sum[0]  = p[0];
  assign o_sum[ 1] = p[ 1] ^ g[0];
  assign o_sum[ 2] = p[ 2] ^ g_gc[0];
  assign o_sum[ 3] = p[ 3] ^ g_gc[16];
  assign o_sum[ 4] = p[ 4] ^ g_gc[1];
  assign o_sum[ 5] = p[ 5] ^ g_gc[17];
  assign o_sum[ 6] = p[ 6] ^ g_gc[9];
  assign o_sum[ 7] = p[ 7] ^ g_gc[18];
  assign o_sum[ 8] = p[ 8] ^ g_gc[2];
  assign o_sum[ 9] = p[ 9] ^ g_gc[19];
  assign o_sum[10] = p[10] ^ g_gc[10];
  assign o_sum[11] = p[11] ^ g_gc[20];
  assign o_sum[12] = p[12] ^ g_gc[6];
  assign o_sum[13] = p[13] ^ g_gc[21];
  assign o_sum[14] = p[14] ^ g_gc[11];
  assign o_sum[15] = p[15] ^ g_gc[22];
  assign o_sum[16] = p[16] ^ g_gc[3];
  assign o_sum[17] = p[17] ^ g_gc[23];
  assign o_sum[18] = p[18] ^ g_gc[12];
  assign o_sum[19] = p[19] ^ g_gc[24];
  assign o_sum[20] = p[20] ^ g_gc[7];
  assign o_sum[21] = p[21] ^ g_gc[25];
  assign o_sum[22] = p[22] ^ g_gc[13];
  assign o_sum[23] = p[23] ^ g_gc[26];
  assign o_sum[24] = p[24] ^ g_gc[5];
  assign o_sum[25] = p[25] ^ g_gc[27];
  assign o_sum[26] = p[26] ^ g_gc[14];
  assign o_sum[27] = p[27] ^ g_gc[28];
  assign o_sum[28] = p[28] ^ g_gc[8];
  assign o_sum[29] = p[29] ^ g_gc[29];
  assign o_sum[30] = p[30] ^ g_gc[15];
  assign o_sum[31] = p[31] ^ g_gc[30];
  assign o_cout    = g_gc[4];
  assign o_ovf     = g_gc[30] ^ g_gc[4]; // tràn có dấu = carry vào MSB xor carry ra khỏi MSB

//============================================================================================================//

//==========================================MODULE============================================================//

  // --- Up-sweep step 1 ---
  greycell  u_gc_00 (.i_g_hi(g[1]), .i_p_hi(p[1]), .i_g_lo(g[0]), .o_g(g_gc[ 0]));
  blackcell u_bc_00 (.i_g_hi(g[3]), .i_p_hi(p[3]), .i_g_lo(g[2]), .i_p_lo(p[2]), .o_g(g_bc[ 0]), .o_p(p_bc[ 0]));
  blackcell u_bc_01 (.i_g_hi(g[5]), .i_p_hi(p[5]), .i_g_lo(g[4]), .i_p_lo(p[4]), .o_g(g_bc[ 1]), .o_p(p_bc[ 1]));
  blackcell u_bc_02 (.i_g_hi(g[7]), .i_p_hi(p[7]), .i_g_lo(g[6]), .i_p_lo(p[6]), .o_g(g_bc[ 2]), .o_p(p_bc[ 2]));
  blackcell u_bc_03 (.i_g_hi(g[9]), .i_p_hi(p[9]), .i_g_lo(g[8]), .i_p_lo(p[8]), .o_g(g_bc[ 3]), .o_p(p_bc[ 3]));
  blackcell u_bc_04 (.i_g_hi(g[11]), .i_p_hi(p[11]), .i_g_lo(g[10]), .i_p_lo(p[10]), .o_g(g_bc[ 4]), .o_p(p_bc[ 4]));
  blackcell u_bc_05 (.i_g_hi(g[13]), .i_p_hi(p[13]), .i_g_lo(g[12]), .i_p_lo(p[12]), .o_g(g_bc[ 5]), .o_p(p_bc[ 5]));
  blackcell u_bc_06 (.i_g_hi(g[15]), .i_p_hi(p[15]), .i_g_lo(g[14]), .i_p_lo(p[14]), .o_g(g_bc[ 6]), .o_p(p_bc[ 6]));
  blackcell u_bc_07 (.i_g_hi(g[17]), .i_p_hi(p[17]), .i_g_lo(g[16]), .i_p_lo(p[16]), .o_g(g_bc[ 7]), .o_p(p_bc[ 7]));
  blackcell u_bc_08 (.i_g_hi(g[19]), .i_p_hi(p[19]), .i_g_lo(g[18]), .i_p_lo(p[18]), .o_g(g_bc[ 8]), .o_p(p_bc[ 8]));
  blackcell u_bc_09 (.i_g_hi(g[21]), .i_p_hi(p[21]), .i_g_lo(g[20]), .i_p_lo(p[20]), .o_g(g_bc[ 9]), .o_p(p_bc[ 9]));
  blackcell u_bc_10 (.i_g_hi(g[23]), .i_p_hi(p[23]), .i_g_lo(g[22]), .i_p_lo(p[22]), .o_g(g_bc[10]), .o_p(p_bc[10]));
  blackcell u_bc_11 (.i_g_hi(g[25]), .i_p_hi(p[25]), .i_g_lo(g[24]), .i_p_lo(p[24]), .o_g(g_bc[11]), .o_p(p_bc[11]));
  blackcell u_bc_12 (.i_g_hi(g[27]), .i_p_hi(p[27]), .i_g_lo(g[26]), .i_p_lo(p[26]), .o_g(g_bc[12]), .o_p(p_bc[12]));
  blackcell u_bc_13 (.i_g_hi(g[29]), .i_p_hi(p[29]), .i_g_lo(g[28]), .i_p_lo(p[28]), .o_g(g_bc[13]), .o_p(p_bc[13]));
  blackcell u_bc_14 (.i_g_hi(g[31]), .i_p_hi(p[31]), .i_g_lo(g[30]), .i_p_lo(p[30]), .o_g(g_bc[14]), .o_p(p_bc[14]));

  // --- Up-sweep step 2 ---
  greycell  u_gc_01 (.i_g_hi(g_bc[0]), .i_p_hi(p_bc[0]), .i_g_lo(g_gc[0]), .o_g(g_gc[ 1]));
  blackcell u_bc_15 (.i_g_hi(g_bc[2]), .i_p_hi(p_bc[2]), .i_g_lo(g_bc[1]), .i_p_lo(p_bc[1]), .o_g(g_bc[15]), .o_p(p_bc[15]));
  blackcell u_bc_16 (.i_g_hi(g_bc[4]), .i_p_hi(p_bc[4]), .i_g_lo(g_bc[3]), .i_p_lo(p_bc[3]), .o_g(g_bc[16]), .o_p(p_bc[16]));
  blackcell u_bc_17 (.i_g_hi(g_bc[6]), .i_p_hi(p_bc[6]), .i_g_lo(g_bc[5]), .i_p_lo(p_bc[5]), .o_g(g_bc[17]), .o_p(p_bc[17]));
  blackcell u_bc_18 (.i_g_hi(g_bc[8]), .i_p_hi(p_bc[8]), .i_g_lo(g_bc[7]), .i_p_lo(p_bc[7]), .o_g(g_bc[18]), .o_p(p_bc[18]));
  blackcell u_bc_19 (.i_g_hi(g_bc[10]), .i_p_hi(p_bc[10]), .i_g_lo(g_bc[9]), .i_p_lo(p_bc[9]), .o_g(g_bc[19]), .o_p(p_bc[19]));
  blackcell u_bc_20 (.i_g_hi(g_bc[12]), .i_p_hi(p_bc[12]), .i_g_lo(g_bc[11]), .i_p_lo(p_bc[11]), .o_g(g_bc[20]), .o_p(p_bc[20]));
  blackcell u_bc_21 (.i_g_hi(g_bc[14]), .i_p_hi(p_bc[14]), .i_g_lo(g_bc[13]), .i_p_lo(p_bc[13]), .o_g(g_bc[21]), .o_p(p_bc[21]));

  // --- Up-sweep step 4 ---
  greycell  u_gc_02 (.i_g_hi(g_bc[15]), .i_p_hi(p_bc[15]), .i_g_lo(g_gc[1]), .o_g(g_gc[ 2]));
  blackcell u_bc_22 (.i_g_hi(g_bc[17]), .i_p_hi(p_bc[17]), .i_g_lo(g_bc[16]), .i_p_lo(p_bc[16]), .o_g(g_bc[22]), .o_p(p_bc[22]));
  blackcell u_bc_23 (.i_g_hi(g_bc[19]), .i_p_hi(p_bc[19]), .i_g_lo(g_bc[18]), .i_p_lo(p_bc[18]), .o_g(g_bc[23]), .o_p(p_bc[23]));
  blackcell u_bc_24 (.i_g_hi(g_bc[21]), .i_p_hi(p_bc[21]), .i_g_lo(g_bc[20]), .i_p_lo(p_bc[20]), .o_g(g_bc[24]), .o_p(p_bc[24]));

  // --- Up-sweep step 8 ---
  greycell  u_gc_03 (.i_g_hi(g_bc[22]), .i_p_hi(p_bc[22]), .i_g_lo(g_gc[2]), .o_g(g_gc[ 3]));
  blackcell u_bc_25 (.i_g_hi(g_bc[24]), .i_p_hi(p_bc[24]), .i_g_lo(g_bc[23]), .i_p_lo(p_bc[23]), .o_g(g_bc[25]), .o_p(p_bc[25]));

  // --- Up-sweep step 16 ---
  greycell  u_gc_04 (.i_g_hi(g_bc[25]), .i_p_hi(p_bc[25]), .i_g_lo(g_gc[3]), .o_g(g_gc[ 4]));

  // --- Down-sweep step 16 ---

  // --- Down-sweep step 8 ---
  greycell  u_gc_05 (.i_g_hi(g_bc[23]), .i_p_hi(p_bc[23]), .i_g_lo(g_gc[3]), .o_g(g_gc[ 5]));

  // --- Down-sweep step 4 ---
  greycell  u_gc_06 (.i_g_hi(g_bc[16]), .i_p_hi(p_bc[16]), .i_g_lo(g_gc[2]), .o_g(g_gc[ 6]));
  greycell  u_gc_07 (.i_g_hi(g_bc[18]), .i_p_hi(p_bc[18]), .i_g_lo(g_gc[3]), .o_g(g_gc[ 7]));
  greycell  u_gc_08 (.i_g_hi(g_bc[20]), .i_p_hi(p_bc[20]), .i_g_lo(g_gc[5]), .o_g(g_gc[ 8]));

  // --- Down-sweep step 2 ---
  greycell  u_gc_09 (.i_g_hi(g_bc[1]), .i_p_hi(p_bc[1]), .i_g_lo(g_gc[1]), .o_g(g_gc[ 9]));
  greycell  u_gc_10 (.i_g_hi(g_bc[3]), .i_p_hi(p_bc[3]), .i_g_lo(g_gc[2]), .o_g(g_gc[10]));
  greycell  u_gc_11 (.i_g_hi(g_bc[5]), .i_p_hi(p_bc[5]), .i_g_lo(g_gc[6]), .o_g(g_gc[11]));
  greycell  u_gc_12 (.i_g_hi(g_bc[7]), .i_p_hi(p_bc[7]), .i_g_lo(g_gc[3]), .o_g(g_gc[12]));
  greycell  u_gc_13 (.i_g_hi(g_bc[9]), .i_p_hi(p_bc[9]), .i_g_lo(g_gc[7]), .o_g(g_gc[13]));
  greycell  u_gc_14 (.i_g_hi(g_bc[11]), .i_p_hi(p_bc[11]), .i_g_lo(g_gc[5]), .o_g(g_gc[14]));
  greycell  u_gc_15 (.i_g_hi(g_bc[13]), .i_p_hi(p_bc[13]), .i_g_lo(g_gc[8]), .o_g(g_gc[15]));

  // --- Down-sweep step 1 ---
  greycell  u_gc_16 (.i_g_hi(g[2]), .i_p_hi(p[2]), .i_g_lo(g_gc[0]), .o_g(g_gc[16]));
  greycell  u_gc_17 (.i_g_hi(g[4]), .i_p_hi(p[4]), .i_g_lo(g_gc[1]), .o_g(g_gc[17]));
  greycell  u_gc_18 (.i_g_hi(g[6]), .i_p_hi(p[6]), .i_g_lo(g_gc[9]), .o_g(g_gc[18]));
  greycell  u_gc_19 (.i_g_hi(g[8]), .i_p_hi(p[8]), .i_g_lo(g_gc[2]), .o_g(g_gc[19]));
  greycell  u_gc_20 (.i_g_hi(g[10]), .i_p_hi(p[10]), .i_g_lo(g_gc[10]), .o_g(g_gc[20]));
  greycell  u_gc_21 (.i_g_hi(g[12]), .i_p_hi(p[12]), .i_g_lo(g_gc[6]), .o_g(g_gc[21]));
  greycell  u_gc_22 (.i_g_hi(g[14]), .i_p_hi(p[14]), .i_g_lo(g_gc[11]), .o_g(g_gc[22]));
  greycell  u_gc_23 (.i_g_hi(g[16]), .i_p_hi(p[16]), .i_g_lo(g_gc[3]), .o_g(g_gc[23]));
  greycell  u_gc_24 (.i_g_hi(g[18]), .i_p_hi(p[18]), .i_g_lo(g_gc[12]), .o_g(g_gc[24]));
  greycell  u_gc_25 (.i_g_hi(g[20]), .i_p_hi(p[20]), .i_g_lo(g_gc[7]), .o_g(g_gc[25]));
  greycell  u_gc_26 (.i_g_hi(g[22]), .i_p_hi(p[22]), .i_g_lo(g_gc[13]), .o_g(g_gc[26]));
  greycell  u_gc_27 (.i_g_hi(g[24]), .i_p_hi(p[24]), .i_g_lo(g_gc[5]), .o_g(g_gc[27]));
  greycell  u_gc_28 (.i_g_hi(g[26]), .i_p_hi(p[26]), .i_g_lo(g_gc[14]), .o_g(g_gc[28]));
  greycell  u_gc_29 (.i_g_hi(g[28]), .i_p_hi(p[28]), .i_g_lo(g_gc[8]), .o_g(g_gc[29]));
  greycell  u_gc_30 (.i_g_hi(g[30]), .i_p_hi(p[30]), .i_g_lo(g_gc[15]), .o_g(g_gc[30]));
//============================================================================================================//

endmodule
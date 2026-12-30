`timescale 1ns/1ps

module tb_mac;

//====================================DECLARATION==============================================================//

  logic        clk_i;
  logic        rst_ni;
  logic [15:0] op_adat_i;
  logic [15:0] op_bdat_i;
  logic        op_vld_i;
  logic        op_clr_i;
  wire  [31:0] mac_dat_o;
  wire         mac_vld_o;
  wire         mac_ovf_o;

  // Mô hình tham chiếu
  longint signed acc_m;
  logic          ovf_m;
  logic [31:0]   held_dat;
  logic          held_ovf;

  // Pipeline kỳ vọng (L = 3)
  logic        ev1, ev2, ev3;
  logic [31:0] ed1, ed2, ed3;
  logic        eo1, eo2, eo3;

  longint signed sum_m;
  logic          ovf_now_m;
  logic          in_rst;
  logic          rel_next;   // nhả reset ngay cùng lúc lái cặp đầu tiên

  integer cycle, errors, n_valid, n_ovf_res, n_clr, n_cycles, seed;

//============================================================================================================//

//==========================================MODULE============================================================//

  mac dut (.*);

//============================================================================================================//

//====================================CLOCK===================================================================//

  initial clk_i = 1'b0;
  always #5 clk_i = ~clk_i;

//============================================================================================================//

//====================================TASKS===================================================================//

  function automatic logic [15:0] rnd16(input integer kind);
    logic [15:0] r;
    begin
      r = $urandom;
      case (kind)
        1:       rnd16 = r & $urandom & $urandom;
        2:       rnd16 = r | $urandom | $urandom;
        3:       rnd16 = ($urandom % 2) ? 16'h8000 : 16'h7FFF;   // giá trị biên, dễ gây tràn
        default: rnd16 = r;
      endcase
    end
  endfunction

  // Kiểm tra ngõ ra so với kỳ vọng (gọi ở negedge)
  task check;
    begin
      if (in_rst) begin
        if ({mac_dat_o, mac_vld_o, mac_ovf_o} !== 34'd0) begin
          errors = errors + 1;
          $display("[FAIL] cycle %0d: output khác 0 khi reset", cycle);
        end
      end else begin
        if (mac_vld_o !== ev3) begin
          errors = errors + 1;
          if (errors <= 20) $display("[FAIL] cycle %0d: mac_vld_o=%b expected=%b", cycle, mac_vld_o, ev3);
        end
        if (ev3) begin
          held_dat = ed3;
          held_ovf = eo3;
        end
        if (mac_dat_o !== held_dat || mac_ovf_o !== held_ovf) begin
          errors = errors + 1;
          if (errors <= 20) $display("[FAIL] cycle %0d: dat=%h ovf=%b expected dat=%h ovf=%b (vld=%b)", cycle, mac_dat_o, mac_ovf_o, held_dat, held_ovf, ev3);
        end
      end
    end
  endtask

  // Cập nhật mô hình theo input vừa lái (một cặp valid)
  task model_update;
    begin
      sum_m     = (op_clr_i ? 64'sd0 : acc_m) + $signed(op_adat_i) * $signed(op_bdat_i);
      ovf_now_m = (sum_m > 64'sd2147483647) || (sum_m < -64'sd2147483648);
      acc_m     = $signed(sum_m[31:0]);
      ovf_m     = op_clr_i ? ovf_now_m : (ovf_m | ovf_now_m);
      ed1       = acc_m[31:0];
      eo1       = ovf_m;
    end
  endtask

  // Một chu kỳ: kiểm tra, dịch pipeline, lái input mới
  task step(input logic vld, input logic clr, input logic [15:0] a, input logic [15:0] b);
    begin
      @(negedge clk_i);
      check();
      cycle = cycle + 1;
      ev3 = ev2; ed3 = ed2; eo3 = eo2;
      ev2 = ev1; ed2 = ed1; eo2 = eo1;
      op_vld_i  = vld;
      op_clr_i  = clr;
      op_adat_i = a;
      op_bdat_i = b;
      ev1 = vld;
      if (rel_next) begin
        rst_ni   = 1'b1;
        in_rst   = 1'b0;
        rel_next = 1'b0;
      end
      if (vld) begin
        model_update();
        n_valid = n_valid + 1;
        if (clr) n_clr = n_clr + 1;
      end
    end
  endtask

//============================================================================================================//

//====================================TEST SEQUENCE===========================================================//

  integer i, kind;
  logic   v, c;

  initial begin
    errors = 0; cycle = 0; n_valid = 0; n_ovf_res = 0; n_clr = 0;
    n_cycles = 200000; seed = 1;
    if ($value$plusargs("N=%d", n_cycles)) ;
    if ($value$plusargs("SEED=%d", seed))  ;
    i = $urandom(seed);

    acc_m = 0; ovf_m = 0; held_dat = 0; held_ovf = 0;
    ev1 = 0; ev2 = 0; ev3 = 0; ed1 = 0; ed2 = 0; ed3 = 0; eo1 = 0; eo2 = 0; eo3 = 0;
    op_vld_i = 0; op_clr_i = 0; op_adat_i = 0; op_bdat_i = 0;
    rst_ni = 0; in_rst = 1; rel_next = 0;

    // ---- Reset ban đầu
    repeat (3) step(0, 0, 0, 0);
    // Nhả reset (đồng bộ clk) và gửi luôn cặp hợp lệ đầu tiên ở chính chu kỳ đó: MAC không được làm mất
    rel_next = 1;
    step(1, 1, 16'd3, 16'd4);             // Y = 12

    // ---- 1. Trường hợp có hướng: clr, tích lũy, hold khi invalid, tràn dương/âm
    step(1, 0, 16'd5,   16'd6);           // Y = 42
    step(0, 0, 16'd9,   16'd9);           // invalid: bị bỏ qua
    step(0, 1, 16'd7,   16'd7);
    step(1, 0, 16'hFFFF, 16'd10);         // -10
    step(1, 1, 16'h8000, 16'h8000);       // 2^30, khởi tạo tổng mới
    step(1, 0, 16'h8000, 16'h8000);       // 2^31 -> tràn dương
    step(1, 0, 16'd1, 16'd1);             // cờ phải giữ 1
    step(0, 0, 0, 0);
    step(1, 1, 16'd2, 16'd2);             // clr: cờ về 0
    step(1, 1, 16'h8000, 16'h7FFF);       // -2^30 + ...
    step(1, 0, 16'h8000, 16'h7FFF);
    step(1, 0, 16'h8000, 16'h7FFF);       // tràn âm
    step(1, 0, 16'h8000, 16'h7FFF);
    repeat (3) step(0, 0, 0, 0);

    // ---- 2. Ngẫu nhiên: valid thưa/dày, clr ngẫu nhiên, nhiều loại operand
    for (i = 0; i < n_cycles; i = i + 1) begin
      kind = $urandom % 8;
      v = (kind < 5) ? ($urandom % 4 != 0) : ($urandom % 4 == 0);
      c = ($urandom % 8 == 0);
      step(v, c, rnd16(($urandom % 5 == 0) ? 3 : ($urandom % 3)), rnd16(($urandom % 5 == 0) ? 3 : ($urandom % 3)));
      if (i % 20000 == 19999) begin
        // Reset bất đồng bộ giữa chừng
        #2 rst_ni = 0; in_rst = 1;
        #1 check();
        acc_m = 0; ovf_m = 0; held_dat = 0; held_ovf = 0;
        ev1 = 0; ev2 = 0; ev3 = 0; eo1 = 0; eo2 = 0; eo3 = 0; ed1 = 0; ed2 = 0; ed3 = 0;
        repeat (2) step(0, 0, 0, 0);
        rel_next = 1;
        step(1, 1, rnd16(0), rnd16(0));   // gửi ngay khi nhả reset
      end
    end
    repeat (4) step(0, 0, 0, 0);

    $display("--------------------------------------------------------------------");
    $display("[INFO] cycles=%0d valid pairs=%0d clr pairs=%0d", cycle, n_valid, n_clr);
    if (errors == 0) $display("[PASS] mac: %0d cycles, 0 errors", cycle);
    else             $display("[FAIL] mac: %0d cycles, %0d errors", cycle, errors);
    $display("--------------------------------------------------------------------");
    $finish;
  end

//============================================================================================================//

endmodule
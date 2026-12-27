`default_nettype none

// Lab L3: reset bug hidden by 2-state types - fixed version

// Counter declared with bit (2-state)
module cnt_bit (input  bit clk, rst_n, inc,
                output bit [2:0] cnt,
                output bit busy);
  always_ff @(posedge clk or negedge rst_n)
     if (!rst_n) begin busy <= 1'b0; cnt <= '0; end
  else begin
    busy <= inc;
    if (inc) cnt <= cnt + 3'd1;
  end

endmodule

// The same counter declared with logic (4-state)
module cnt_logic (input  logic clk, rst_n, inc,
                  output logic [2:0] cnt,
                  output logic busy);
always_ff @(posedge clk or negedge rst_n)
     if (!rst_n) begin busy <= 1'b0; cnt <= '0; end
  else begin
    busy <= inc;
    if (inc) cnt <= cnt + 3'd1;
  end
endmodule

// One testbench drives both counters with the same signals
module tb;
  logic clk = 0, rst_n = 0, inc = 0;
  wire [2:0] cnt_b;
  wire busy_b; 
  logic [2:0] cnt_l;
  logic busy_l;
  
  cnt_bit dut1 (.clk(clk), .rst_n(rst_n), .inc(inc), .cnt(cnt_b), .busy(busy_b));   
  cnt_logic dut2 (.clk(clk), .rst_n(rst_n), .inc(inc), .cnt(cnt_l), .busy(busy_l));
  
  always #10 clk=~clk;
	
  initial begin
	rst_n = 0;
	@(negedge clk);
	@(negedge clk);  rst_n = 1;
	@(negedge clk) inc =1;
	@(negedge clk) inc =0;
	@(negedge clk) inc =1;
	@(negedge clk) inc =0;
	@(negedge clk) inc =1;
	@(negedge clk) inc =0;
	
	 if (cnt_b !== 3'd3) $display("cnt_bit:   cnt=%b  FAIL", cnt_b);
   	 else                $display("cnt_bit:   cnt=%b  PASS", cnt_b);
	 if (cnt_l !== 3'd3) $display("cnt_logic:   cnt=%b  FAIL", cnt_l);
    	 else                $display("cnt_logic:   cnt=%b  PASS", cnt_l);
	
    $finish;
  end
endmodule

`default_nettype wire

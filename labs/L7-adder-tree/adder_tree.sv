`default_nettype none
module adder_tree #(parameter int N = 8, parameter int W = 8 , localparam L = $clog2(N), localparam  OW = W + L) ( input logic [N-1:0][W-1:0] in, output logic [OW-1:0] sum);

  for (genvar i=0; i<=L; i++) begin: g_lvl
    logic [(N>>i)-1:0][OW-1:0]s;
     for (genvar j=0; j<(N>>i); j++) begin: g_blk
      if(i==0) begin : genif
        assign s[j]= OW'(in[j]); end
      else begin : genif
        assign s[j]=g_lvl[i-1].s[2*j]+g_lvl[i-1].s[(2*j)+1];
      end
    end
    end
  assign sum = g_lvl[L].s[0];
endmodule

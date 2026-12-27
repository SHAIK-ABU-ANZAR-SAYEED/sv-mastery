module tb;

localparam int N=8,W=8;
localparam int N1=4,W1=16;
logic [N-1:0][W-1:0] in;
logic [(W + $clog2(N))-1:0] sum;
logic [N1-1:0][W1-1:0] in1;
logic [(W1 + $clog2(N1))-1:0] sum1;

int errors=0;


adder_tree #(.N(N),.W(W)) dut (.in(in),.sum(sum));
adder_tree #(.N(N1),.W(W1)) dut1 (.in(in1),.sum(sum1));

task automatic check();

int exp_s=0;

for(int k=0; k<N; k++) begin
exp_s+=int'(in[k]);
end 
if(exp_s!==32'(sum)) begin
$display ("Expected exp_s:%0d and Dut_Sum: %0d",exp_s,sum);
errors++;
end
endtask

task automatic check1();
int exp_s=0;

for(int k=0; k<N1; k++) begin
exp_s+=int'(in1[k]);
end 
if(exp_s!==32'(sum1)) begin
$display ("Expected exp_s:%0d and Dut_Sum1: %0d",exp_s,sum1);
errors++;
end
endtask


initial begin
in='0; 
in1='0; #1;
check(); check1();
#1;
in='1; 
in1='1; #1;
check(); check1();
repeat(1000) begin
for (int k=0; k<N; k++) begin
in[k] = W'($urandom); end
for (int l=0; l<N1; l++) begin
in1[l] = W1'($urandom); end
#1;
check(); check1();
end
if (errors==0) $display("Passed and errors=0");
else $display("Failed and errors=%0d",errors);
$finish;
end
endmodule

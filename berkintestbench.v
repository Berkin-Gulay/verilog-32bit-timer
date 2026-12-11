`timescale 1ns / 1ps
module simulasyon(
 );
reg[31:0] TIM_PRE;
reg[31:0] TIM_CLR;
reg[31:0] TIM_ARE;
reg[31:0] TIM_MOD;
reg[31:0] TIM_EVC;
reg[31:0] TIM_ENA;
reg clk;
reg rst_n;
wire [31:0] TIM_CNT;
wire [31:0] TIM_EVN;

timermodul test (
.TIM_PRE (TIM_PRE),
.TIM_CLR (TIM_CLR),
.TIM_ARE (TIM_ARE),
.TIM_MOD (TIM_MOD),
.TIM_EVC (TIM_EVC),
.TIM_ENA (TIM_ENA),
.clk (clk),
.rst_n (rst_n),
.TIM_CNT (TIM_CNT),
.TIM_EVN (TIM_EVN)
);
initial clk = 1'b0;
always #5 clk = ~clk;

initial begin
rst_n = 1'b0; //reset başlangıçta 0 olsun 
TIM_MOD = 32'd1; // 0 olursa aşağı 1 olursa yukarı sayıcak yukarı saysın 
TIM_EVC = 32'd0;// event clear yapmak istediğimizde 0.biti 1 olucak şimdilik istemiyorum
TIM_ENA =32'd0;//enable 0. biti 0 ise sayaç değerini koruyacak değerini korusun şu an
TIM_CLR =32'b0;//sayacı sıfırlamak istersek 0.biti 1 yapardık ama kalsın şu an
TIM_ARE =32'd10;//sayaç 10 olunca 0'lanıp eventi 1 arttırmasını bekliyoruz
TIM_PRE =32'b0;//içeri tanımladığım gizli naz registerıyla birlikte artacak
repeat(2)@(negedge clk);
rst_n=1'b1; // reset kilidi açılır...

@(negedge clk);
TIM_ENA = 32'd1; // enable ile saymayı başlatırız
repeat(25)@(negedge clk); //en azından 2 tam tur görebilmek için

@(negedge clk);
TIM_MOD = 32'd0; // aşağı sayabildiğini görmek için
repeat(25)@(negedge clk);

@(negedge clk);
TIM_MOD = 32'd1;
TIM_PRE = 32'd1;
repeat (16) @(negedge clk);

@(negedge clk);
TIM_ENA = 32'd0; // sayaç dursun
repeat (3) @(negedge clk);
TIM_CLR = 32'd1;  // enable 0 iken ve clear 1 iken sayaç sıfırlanmalı bunu görmeliyiz
@(negedge clk);
TIM_CLR = 32'd0;

@(negedge clk);
TIM_EVC = 32'd1; // event clear 1 yaptık evn 0landığını görmemiz lazım
@(negedge clk);
TIM_EVC = 32'd0;

repeat (3) @(negedge clk);
$stop;
end

endmodule

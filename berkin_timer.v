module timermodul(
input [31:0] TIM_PRE,
input [31:0] TIM_ARE,
input [31:0] TIM_CLR,
input [31:0] TIM_ENA,
input [31:0] TIM_MOD,
input [31:0] TIM_EVC,
output reg [31:0] TIM_CNT,
output reg [31:0] TIM_EVN,
input clk,
input rst_n
);
reg [31:0] naz;
always @(posedge clk)begin
if (rst_n == 1'b0)begin // reset gelince outputlar 0
naz<=32'b0;
TIM_CNT<=32'b0;
TIM_EVN<=32'b0;
end

else begin //reset 0 değilse kod işlemeye başlar
   if(TIM_CLR[0] == 1'b1)begin // dışta önce bir clear kontrolü eğer clear 1 yapıldıysa sayaç sıfırlanmalı öncelik önemli
   naz<= 32'b0;
   TIM_CNT<= 32'b0;
   end
   
   else if (TIM_ENA[0] == 1'b1) begin  //  sayaç sıfırlanmadıysa ve enable 1 ise kod normal çalışmasına devam edecek
   if (naz < TIM_PRE) begin //gizli tanımladığımız naz registerı tim pre inputuna kadar 1'er 1'er artar
   naz <= naz + 32'd1;
   end
   else begin //nihayet naz registerı tim pre değerine eşit veya ondan büyük olursa nazı sıfırlayıp iç işlemlere geçeriz
   naz <= 32'b0;
    if (TIM_MOD[0] == 1'b1) begin
     if (TIM_ARE <= TIM_CNT) begin // eğer sayaç bizim input olarak girdiğimiz are değerine ulaşırsa sayacı sıfırlayıp event registerını 1 artırırız
     TIM_CNT <= 32'b0;
     TIM_EVN <= TIM_EVN + 32'd1;
     end
     else begin
     TIM_CNT <= TIM_CNT + 32'd1; //her mod içerisinde kontrolleri yapıyorum
    end
    end
    else begin 
   if (TIM_CNT == 32'd0) begin 
     TIM_CNT <= TIM_ARE;
     TIM_EVN <= TIM_EVN + 32'd1;
        end
        else begin 
        TIM_CNT <= TIM_CNT - 32'd1;// 0.bit 1 değil o yüzden aşağı sayıyoruz
       end
       end
       end
       end
if (TIM_EVC[0] == 1'b1) begin
TIM_EVN <= 32'b0;
end
end
end
endmodule
module Behavioural(a , b , s , CLK , equal , greater , smaller);
reg [5:0] A,B;
input s,CLK;
reg Equal ,Greater,Smaller;
output reg equal,greater,smaller;
input [5:0]a,b;
reg S;
always @(posedge CLK)begin
        A <= a;
        B <= b;
        S <= s;
    end

	always@(A or B or S)begin
	if(S == 0)begin
		if(A > B)begin 
			Greater =1;
			Smaller=0;
			Equal =0;
			end
		if(A == B)begin
			Equal = 1;
			Smaller=0;
			Greater=0;
			end
		if(A < B)begin
			Smaller = 1;
			Greater=0;
			Equal=0;
			end
	end
	else begin
		if (A[5] == B[5])begin
			if(A[5] == 1)begin
			if(A[4:0] < B[4:0])begin 
			Greater =1;
			Smaller=0;
			Equal =0;
			end
			if(A[4:0] > B[4:0])begin
			Smaller = 1;
			Greater=0;
			Equal=0; 
			end
			if(A[4:0] == B[4:0])begin
			Equal = 1;
			Smaller=0;
			Greater=0;
			end
			end
			if(A[5] == 0)begin
			if(A[4:0] > B[4:0])begin 
			Greater =1;
			Smaller=0;
			Equal =0;
			end
			if(A[4:0] < B[4:0])begin
			Smaller = 1;
			Greater=0;
			Equal=0; 
			end
			if(A[4:0] == B[4:0])begin
			Equal = 1;
			Smaller=0;
			Greater=0;
			end
			end
			
			
		end
		if(A[5] > B[5])begin 
			Greater =0;
			Smaller=1;
			Equal =0;
			end
		if(A[5] < B[5]) begin 
			Greater =1;
			Smaller=0;
			Equal =0;
			end
    end
end
always @(posedge CLK)begin
        greater <= Greater;
        smaller <= Smaller;
        equal <= Equal;
    end
endmodule

module unsigned_Method(A , B ,Greater,Equal,Smaller);
input [5:0] A,B;
output Equal ,Greater,Smaller;
wire [5:0]X;
wire [5:0]n,s,w;
wire [5:0]q1,q2;
wire N1,N2;

genvar i;

xnor #6ns (X[5],A[5],B[5]);
xnor #6ns (X[4],A[4],B[4]);
xnor #6ns (X[3],A[3],B[3]);
xnor #6ns (X[2],A[2],B[2]);
xnor #6ns (X[1],A[1],B[1]);
xnor #6ns (X[0],A[0],B[0]);
not #1ns (N1,B[5]);
not #1ns (N2,A[5]);
and #4ns (n[5],A[5],N1);
and #4ns (s[5],N2,B[5]);
or #5ns (w[5],X[5],0);
generate
for( i=4 ; i >= 0 ; i--)
and #4ns (w[i],w[i+1],X[i]);
endgenerate

generate
for(i=4 ; i >= 0 ; i--)	begin
not #1ns(q1[i],B[i]);
not #1ns(q2[i],A[i]);
and #4ns (n[i],w[i+1],A[i],q1[i]);
and #4ns (s[i],w[i+1],q2[i],B[i]); 
end
endgenerate

or #5ns(Greater,n[5],n[4],n[3],n[2],n[1],n[0]);
or #5ns(Smaller,s[5],s[4],s[3],s[2],s[1],s[0]);
and #4ns(Equal,X[5],X[4],X[3],X[2],X[1],X[0]);
endmodule

module signed_Method(A , B ,Greater,Equal,Smaller);
input [5:0] A,B;
output Equal ,Greater,Smaller;
wire [5:0]X;
wire [5:0]n,w,N,W,m,N1,N2;
wire [4:0]s,S;
wire Q1,Q2;

genvar i;

xnor #6ns(X[5],A[5],B[5]);
xnor #6ns(X[4],A[4],B[4]);
xnor #6ns(X[3],A[3],B[3]);
xnor #6ns(X[2],A[2],B[2]);
xnor #6ns(X[1],A[1],B[1]);
xnor #6ns(X[0],A[0],B[0]);
not #1ns(Q1,A[5]);
not #1ns(Q2,B[5]);
not #1ns(N1[5],A[5]);
and #4ns(n[5],Q1,B[5]);
and #4ns(N[5],A[5],Q2);
or #5ns(m[5],X[5],0);
generate
for( i=4 ; i >= 0 ; i--)
and #4ns(m[i],m[i+1],X[i]);
endgenerate

generate
for(i=4 ; i >= 0 ; i--)	begin
not #1ns(N1[i],A[i]);
not #1ns(N2[i],B[i]);
and #4ns(n[i],N1[5],m[i+1],A[i],N2[i]);
and #4ns(s[i],A[5],m[i+1],N1[i],B[i]);
and #4ns(N[i],N1[5],m[i+1],N1[i],B[i]);
and #4ns(S[i],A[5],m[i+1],A[i],N2[i]);
end				 
endgenerate
or #5ns(w[0],s[0],n[0]);
or #5ns(w[1],s[1],n[1]);
or #5ns(w[2],s[2],n[2]);
or #5ns(w[3],s[3],n[3]);
or #5ns(w[4],s[4],n[4]);
or #5ns(W[0],S[0],N[0]);
or #5ns(W[1],S[1],N[1]);
or #5ns(W[2],S[2],N[2]);
or #5ns(W[3],S[3],N[3]);
or #5ns(W[4],S[4],N[4]);
assign w[5]=n[5];
assign W[5]=N[5];
or #5ns(Greater,w[5],w[4],w[3],w[2],w[1],w[0]);
or #5ns(Smaller,W[5],W[4],W[3],W[2],W[1],W[0]);
and #4ns(Equal,X[5],X[4],X[3],X[2],X[1],X[0]); 

endmodule

module MUX(a, b, s, Y);
    input a, b, s;
    output Y;
    wire s_bar;   // Wire for not select
    wire and_a;   // Wire for AND output with a and s_bar
    wire and_b;   // Wire for AND output with b and s

    // NOT Gate
    not #1ns(s_bar, s);

    // AND Gates
    and #4ns(and_a, a, s_bar);  // and_a = a AND (NOT s)
    and #4ns(and_b, b, s);      // and_b = b AND s

    // OR Gate
    or #8ns(Y, and_a, and_b);   // Y = and_a OR and_b
endmodule  
	
module Structurally(A,B,S,CLK,Greater,Equal,Smaller);
input [5:0]A,B;
input S,CLK;
reg [5:0] a,b;
reg s;
wire G_unsigned,E_unsigned,S_unsigned,G_signed,E_signed,S_signed;
wire greater_MUX,equal_MUX,smaller_MUX;
output Greater,Equal,Smaller;

always @(posedge CLK)begin
        a <= A;
        b <= B;
        s <= S;
    end

signed_Method z3(a,b,G_signed,E_signed,S_signed);
unsigned_Method z5(a,b,G_unsigned,E_unsigned,S_unsigned);

MUX MG(G_unsigned,G_signed,s,greater_MUX);
MUX ME(E_unsigned,E_signed,s,equal_MUX);
MUX MS(S_unsigned,S_signed,s,smaller_MUX);

outputReg O(Greater,Equal,Smaller,CLK,greater_MUX,equal_MUX,smaller_MUX);
endmodule

module outputReg(greater,Equal,Smaller,CLK,GREATER,EQUAL,SMALLER);
input CLK;
input GREATER,EQUAL,SMALLER;
output greater,Equal,Smaller;
D_FF D(greater,GREATER,CLK);
D_FF D1(Equal,EQUAL,CLK);
D_FF D2(Smaller,SMALLER,CLK);
endmodule

module D_FF(Q, D, CLK);
    output reg Q;
    input D, CLK;
    always @(posedge CLK) begin
          Q = D; 
    end
endmodule

module D_FF_input(Q, D, CLK);
    output reg [5:0]Q;
    input [5:0]D;
	input CLK;
    always @(posedge CLK) begin
          Q = D; 
    end
endmodule

module Test;
reg [5:0] a,b;
reg clk , s;
wire G , L, E;
wire G_Behavioral , L_Behavioral, EQ_Behavioral;
integer flag = 1;
Structurally U5(a,b,s,clk,G,E,L);
Behavioural U6(a,b,s,clk,EQ_Behavioral,G_Behavioral, L_Behavioral);
    initial 	 
        begin
            a = 0;
            b = 0;
            clk = 0;
            s = 0;
            repeat (8192) begin
                #24ns clk = ~clk;
            end
        if (flag == 1 )
            $display("\n**\nPASS\n**");
        else 
            $display("\n**\nFAILED Comparator, please check and try again\n**\n");
            #1ns $finish;
        end
    always @(posedge clk) begin
    #24ns; 

    $display("Time:%0d | a= %b, b= %b, sel: %b ",$time, a, b, s,);

    #1ns {a, b, s} = {a, b, s} + 1;
  end
  always @(posedge clk)begin
      if({G_Behavioral, L_Behavioral, EQ_Behavioral} != {G, L, E})begin
        flag = 0;
        $display("FAIL Structural at Time: %d, A: %d, B: %d, G: %b, EQ: %b, L: %b, Sel: %b", $time, a, b, G, E, L, s);
        $display("Behavioral Time at: %d, A: %d, B: %d, G: %b, EQ: %b, L: %b. Sel: %b\n", $time, a, b, G_Behavioral, EQ_Behavioral, L_Behavioral, s);
      end
        $display("Structural: %d, A: %d, B: %d, G: %b, EQ: %b, L: %b", $time, a, b, G, E, L);
        $display("Behavioral: %d, A: %d, B: %d, G: %b, EQ: %b, L: %b\n**", $time, a, b, G_Behavioral, EQ_Behavioral, L_Behavioral);
  end

endmodule
	
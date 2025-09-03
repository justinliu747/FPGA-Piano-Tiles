
/*
*   Displays a pattern, which is read from a small memory, at (x,y) on the VGA output.
*   To set coordinates, first place the desired value of y onto SW[6:0] and press KEY[1].
*   Next, place the desired value of x onto SW[7:0] and then press KEY[2]. The (x,y)
*   coordinates are displayed (in hexadecimal) on (HEX3-2,HEX1-0). Finally, press KEY[3]
*   to draw the pattern at location (x,y).
*/





module drawBg(CLOCK_50, KEY, currentState,
				  
				  //states for tile spawn
				  tileState,
				  
				  //outputs for tileposition
				  Y1,
				  Y2,
				  Y3,
				  Y4,
				  
				  
				  //keyboard
				  pressedKey, wasPressed,
				  
				  gameOver,
				  

				  VGA_R, VGA_G, VGA_B, VGA_HS, VGA_VS, VGA_BLANK_N, VGA_SYNC_N, VGA_CLK);
	
	input CLOCK_50;	
	input [3:0] KEY;
	input [1:0] currentState;
	input [2:0] tileState;
	input [7:0] pressedKey;
	input wasPressed;
	input gameOver;
	//draw pos for tiles
	wire [8:0] X1;
	assign X1 = 43;
	output reg [7:0] Y1;
	
	
	wire [8:0] X2;
	assign X2 = 110;
	output reg [7:0] Y2;
	
	
	wire [8:0] X3;
	assign X3 = 174;
	output reg [7:0] Y3;
	
	
	wire [8:0] X4;
	assign X4 = 240;
	output reg [7:0] Y4;

		
//	input draw;
	
	output [7:0] VGA_R;
	output [7:0] VGA_G;
	output [7:0] VGA_B;
	output VGA_HS;
	output VGA_VS;
	output VGA_BLANK_N;
	output VGA_SYNC_N;
	output VGA_CLK;	
	
	
	 localparam KEY_D = 8'h23; 
	 localparam KEY_F = 8'h2B; 
	 localparam KEY_J = 8'h3B; 
	 localparam KEY_K = 8'h42; 
		
	
	
	
	
	//timing for tile drop
	
	////////////////////////
	//wire for bg
	////////////////////////
	
	
	
	//9/8 bit for LR UD xy counter, goes from 0-319 and 239-0
	wire [8:0] X;           // starting x location of object
	wire [7:0] Y;           // starting y location of object
	
	
	
	//8 bit for Object xy counter, only goes from 0-255 and 191-0
    wire [7:0] XC;
	 wire [7:0] YC;      // used to access object memory
    wire Ex, Ey;
	 
	 
	 
	//9/8 bit for Vga display, from 0-319 and 239-0
	wire [8:0] VGA_X;       // x location of each object pixel
	wire [7:0] VGA_Y;       // y location of each object pixel
	wire [2:0] VGA_COLOR;   // color of each object pixel
	

	assign X = 31;
	assign Y = 23;
	
	reg resetBg;
	
		  
    // column counter, outputs xc for regn u5
    count U3 (CLOCK_50, KEY[0], Ex, XC);    
        defparam U3.n = 8;
		  defparam U3.max = 255;
		  
		  
    // enable XC when VGA plotting starts
    regn U5 (1'b1, KEY[0], fps60clk, CLOCK_50, Ex);
        defparam U5.n = 1;
		  
		  
	 // row counter	  
    count U4 (CLOCK_50, KEY[0], Ey, YC);    
        defparam U4.n = 8;
		  defparam U4.max = 191;
		  
		  
    // enable YC at the end of each object row
    assign Ey = (XC == 8'd255);
	 

    // read a pixel color from object memory
    gamescreen U6 ({YC,XC}, CLOCK_50, VGA_COLOR);
	 
		  
	 ////////////////////////
	 ///////////////////////
	 
	 
	 
	 ///TILES
	
	///////////////////////
	//LANE ONE TILE
	///////////////////////
	
	//8 bit for Object xy counter, only goes from 0-255 and 191-0
    wire [5:0] XC1;
	 wire [5:0] YC1;      // used to access object memory
    wire Ex1, Ey1;
	 
	 
	 
	wire [2:0] VGA_COLOR_tile;   // color of each object pixel
		 
		  
		  
    // column counter, outputs xc for regn u5
    count U11 (CLOCK_50, KEY[0], Ex1, XC1);    
        defparam U11.n = 5;
		  defparam U11.max = 31;
		  
		  
    // enable XC when VGA plotting starts
    regn U12 (1'b1, KEY[0], fps60clk, CLOCK_50, Ex1);
        defparam U12.n = 1;
		  
		  
	 // row counter	  
    count U13 (CLOCK_50, KEY[0], Ey1, YC1);    
        defparam U13.n = 5;
		  defparam U13.max = 31;
		  
		  
    // enable YC at the end of each object row
    assign Ey1 = (XC1 == 8'd31);
	 

    // read a pixel color from object memory
    tile U14 ({YC1,XC1}, CLOCK_50, VGA_COLOR_tile);
	 
	 
	 
	 
	 
	 
	 
	 ////////////////
	 //LANE 2 TILE
	 ///////////////
	 
	 
	 wire [5:0] XC2;
	 wire [5:0] YC2;      // used to access object memory
    wire Ex2, Ey2;
	 
		 
		  
		  
    // column counter, outputs xc for regn u5
    count U15 (CLOCK_50, KEY[0], Ex2, XC2);    
        defparam U15.n = 5;
		  defparam U15.max = 31;
		  
		  
    // enable XC when VGA plotting starts
    regn U16 (1'b1, KEY[0], fps60clk, CLOCK_50, Ex2);
        defparam U16.n = 1;
		  
		  
	 // row counter	  
    count U17 (CLOCK_50, KEY[0], Ey2, YC2);    
        defparam U17.n = 5;
		  defparam U17.max = 31;
		  
		  
    // enable YC at the end of each object row
    assign Ey2 = (XC2 == 8'd31);
	 
	 
		  
	///////////
	////////////
	
	
	
	
	
	
	
	 ////////////////
	 //LANE 3 TILE
	 ///////////////
	 
	 
	 wire [5:0] XC3;
	 wire [5:0] YC3;      // used to access object memory
    wire Ex3, Ey3;
	 
		 
		  
		  
    // column counter, outputs xc for regn u5
    count U18 (CLOCK_50, KEY[0], Ex3, XC3);    
        defparam U18.n = 5;
		  defparam U18.max = 31;
		  
		  
    // enable XC when VGA plotting starts
    regn U19 (1'b1, KEY[0], fps60clk, CLOCK_50, Ex3);
        defparam U19.n = 1;
		  
		  
	 // row counter	  
    count U20 (CLOCK_50, KEY[0], Ey3, YC3);    
        defparam U20.n = 5;
		  defparam U20.max = 31;
		  
		  
    // enable YC at the end of each object row
    assign Ey3 = (XC3 == 8'd31);
	 
	 
		  
	///////////
	////////////
	
	
	
	
	
	
	
	
	 ////////////////
	 //LANE 4 TILE
	 ///////////////
	 
	 
	 wire [5:0] XC4;
	 wire [5:0] YC4;      // used to access object memory
    wire Ex4, Ey4;
	 
		 
		  
		  
    // column counter, outputs xc for regn u5
    count U21 (CLOCK_50, KEY[0], Ex4, XC4);    
        defparam U21.n = 5;
		  defparam U21.max = 31;
		  
		  
    // enable XC when VGA plotting starts
    regn U22 (1'b1, KEY[0], fps60clk, CLOCK_50, Ex4);
        defparam U22.n = 1;
		  
		  
	 // row counter	  
    count U23 (CLOCK_50, KEY[0], Ey4, YC4);    
        defparam U23.n = 5;
		  defparam U23.max = 31;
		  
		  
    // enable YC at the end of each object row
    assign Ey4 = (XC4 == 8'd31);
	 
	 
		  
		  
		  
		  
	///////////////////////////////////////
	//Title screen
	///////////////////////////////////////
	
	
	 //8 bit for Object xy counter, only goes from 0-255 and 191-0
    wire [7:0] XCm;
	 wire [7:0] YCm;      // used to access object memory
    wire Exm, Eym;
	 
	 
	 
	wire [2:0] VGA_COLOR_title;   // color of each object pixel
		 
		  
		  
    // column counter, outputs xc for regn u5
    count U24 (CLOCK_50, KEY[0], Exm, XCm);    
        defparam U24.n = 8;
		  defparam U24.max = 255;
		  
		  
    // enable XC when VGA plotting starts
    regn U25 (1'b1, KEY[0], fps60clk, CLOCK_50, Exm);
        defparam U25.n = 1;
		  
		  
	 // row counter	  
    count U26 (CLOCK_50, KEY[0], Eym, YCm);    
        defparam U26.n = 8;
		  defparam U26.max = 191;
		  
		  
    // enable YC at the end of each object row
    assign Eym = (XCm == 8'd255);
	 

    // read a pixel color from object memory
    title U27 ({YCm,XCm}, CLOCK_50, VGA_COLOR_title);
	 
	///////////////////////////////////////
	
	
	
	
	
	
	///////////////////////////////////////
	//Game over screen
	///////////////////////////////////////

	wire [7:0] XCo;
	wire [7:0] YCo;      // used to access object memory
	wire Exo, Eyo;

	 
	wire [2:0] VGA_COLOR_end;   // color of each object pixel
		 
		  
		  
    // column counter, outputs xc for regn u5
    count U28 (CLOCK_50, KEY[0], Exo, XCo);    
        defparam U28.n = 8;
		  defparam U28.max = 255;
		  
		  
    // enable XC when VGA plotting starts
    regn U29 (1'b1, KEY[0], fps60clk, CLOCK_50, Exo);
        defparam U29.n = 1;
		  
		  
	 // row counter	  
    count U30 (CLOCK_50, KEY[0], Eyo, YCo);    
        defparam U30.n = 8;
		  defparam U30.max = 191;
		  
		  
    // enable YC at the end of each object row
    assign Eyo = (XCo == 8'd255);
	 

    // read a pixel color from object memory
    gameover U31 ({YCo,XCo}, CLOCK_50, VGA_COLOR_end);
	 
	 ///////////////////////////////////////
	 
	 
	 
	 
	
	
	reg fps60clk;
	
	//not actually 60fps

	localparam DIV_COUNT = 100000;  // division factor

    
    reg [19:0] counter;  

    always @(posedge CLOCK_50 or negedge KEY[0] ) begin
        if (!KEY[0]) 
		  begin
            counter <= 0;
            fps60clk <= 0;
        end 
		  else
		  begin
		  
		 
			if (counter == DIV_COUNT) begin
				 counter <= 0;
				 fps60clk <= ~fps60clk;  
			end else begin
				 counter <= counter + 1;
			end
		  end
    end
	 
	 
	 
	 
	 reg state1;
	 reg state2;
	 reg state3;
	 reg state4;
	 
	 
	 
	 
	 

	
	 always @(posedge fps60clk) begin
    
	 
	 case (tileState)
        0: state1 <= 1;
        1: state2 <= 1;
        2: state3 <= 1;
        3: state4 <= 1;
		  
		  default
		  begin
			state1 <= 0;
			state2 <= 0;
			state3 <= 0;
			state4 <= 0;
		  end
    endcase
	 
	 //reset all y value to top of screen
	 if (gameOver)
	 begin
		Y1 <=0;
		Y2 <=0;
		Y3 <=0;
	   Y4 <=0;
	end
	
	
	//moving tiles back up to y 0
	else
	begin
	
		  if (Y1 + 31 == 216) begin
			  Y1 <= 0;
			  state1 <= 0;
		 end else begin
			  Y1 <= Y1 + state1; 
		 end

		 if (Y2 + 31 == 216) begin
			  Y2 <= 0;
			  state2 <= 0;
		 end else begin
			  Y2 <= Y2 + state2; 
		 end

		 if (Y3 + 31 == 216) begin
			  Y3 <= 0;
			  state3 <= 0;
		 end else begin
			  Y3 <= Y3 + state3; 
		 end

		 if (Y4 + 31 == 216) begin
			  Y4 <= 0;
			  state4 <= 0;
		 end else begin
			  Y4 <= Y4 + state4; 
		 end
	end
end

	
	 
	
	
	
	
	
	
	
	regn U32 (X + XC, KEY[0], 1'b1, CLOCK_50, VGA_X);
        defparam U32.n = 9;
   regn U33 (Y + YC , KEY[0], 1'b1, CLOCK_50, VGA_Y);
        defparam U33.n = 8;
		  
		  
		  
		  
		  
	
	reg [2:0] finalcolour;
		
		
always @(posedge CLOCK_50)
begin

	 
	
	
	case (currentState)
		//menu
		
		2'b00: finalcolour <= VGA_COLOR_title;
		//game
		2'b01: finalcolour <= (((VGA_X <= X1 + 31 && VGA_X >= X1) && (VGA_Y <= Y1 + 31 && VGA_Y >= Y1))||
									 ((VGA_X <= X2 + 31 && VGA_X >= X2) && (VGA_Y <= Y2 + 31 && VGA_Y >= Y2))||
									 ((VGA_X <= X3 + 31 && VGA_X >= X3) && (VGA_Y <= Y3 + 31 && VGA_Y >= Y3))||
									 ((VGA_X <= X4 + 31 && VGA_X >= X4) && (VGA_Y <= Y4 + 31 && VGA_Y >= Y4))) ? VGA_COLOR_tile : VGA_COLOR;
		//end
		2'b10: finalcolour = VGA_COLOR_end;
		
	endcase
end

		  
    assign plot = (1);

	 assign clear = ~KEY[0];
	 
	
	 

    // connect to VGA controller
    vga_adapter VGA (
			.resetn(1),
			.clock(CLOCK_50),
			.colour(finalcolour),
			.x(VGA_X),
			.y(VGA_Y),
			.plot(plot),
			.VGA_R(VGA_R),
			.VGA_G(VGA_G),
			.VGA_B(VGA_B),
			.VGA_HS(VGA_HS),
			.VGA_VS(VGA_VS),
			.VGA_BLANK_N(VGA_BLANK_N),
			.VGA_SYNC_N(VGA_SYNC_N),
			.VGA_CLK(VGA_CLK));
		defparam VGA.RESOLUTION = "320x240";
		defparam VGA.MONOCHROME = "FALSE";
		defparam VGA.BITS_PER_COLOUR_CHANNEL = 1;
		defparam VGA.BACKGROUND_IMAGE = "border.mif";
endmodule



module regn(R, Resetn, E, Clock, Q);
	 //gets overridden by defparam
    parameter n = 8;
    input [n-1:0] R;
    input Resetn, E, Clock;
    output reg [n-1:0] Q;

    always @(posedge Clock)
        if (!Resetn)
            Q <= 0;
        else if (E)
            Q <= R;
endmodule


module count (Clock, Resetn, E, Q);
    parameter n = 8;
	 parameter max = 191;
    input Clock, Resetn, E;
    output reg [n-1:0] Q;
	 
	 
    always @ (posedge Clock)
        if (Resetn == 0)
		  begin
            Q <= 0;
			end
			
        else if (Q == max)
		  begin
                Q <= 0;
			end
			
			else if (E)
		  begin
                Q <= Q + 1;
			end
			
endmodule



module main (CLOCK_50, KEY, HEX0, HEX1,

				 
				 AUD_ADCDAT, AUD_BCLK, AUD_ADCLRCK, AUD_DACLRCK, FPGA_I2C_SDAT, AUD_XCK, AUD_DACDAT, FPGA_I2C_SCLK,

					
				 //kb wires
				 PS2_CLK, PS2_DAT, 
				 
				 
				 //vga wires
				 VGA_R, VGA_G, VGA_B, VGA_HS, VGA_VS, VGA_BLANK_N, VGA_SYNC_N, VGA_CLK);


	input CLOCK_50;
	input [3:0] KEY;	
	output [6:0] HEX0, HEX1;
	
	//kbwires
	inout PS2_CLK;
	inout PS2_DAT;
	wire [7:0] pressedKey;
	wire wasPressed;
	
	
	//vga wires
	output [7:0] VGA_R;
	output [7:0] VGA_G;
	output [7:0] VGA_B;
	output VGA_HS;
	output VGA_VS;
	output VGA_BLANK_N;
	output VGA_SYNC_N;
	output VGA_CLK;
	
	
	//audio wires
	input	AUD_ADCDAT;
	inout	AUD_BCLK;
	inout	AUD_ADCLRCK;
	inout	AUD_DACLRCK;
	inout	FPGA_I2C_SDAT;
	output AUD_XCK;
	output AUD_DACDAT;
	output FPGA_I2C_SCLK;


	
	
	
	
	
	//fsm states
	reg [1:0] currentState;
	wire  [1:0] nextState;
	wire  gameOver;
	
	
	
	//state parameters
	parameter Menu = 2'b00, //start screen, if gameState = 1, next state = game, is gameState = 0, next state = menu
				 Game = 2'b01, //game screen, if gameState = 1, next state = game, if gameState = 0, next state = end
				 End = 2'b10; //end screen, if gameState=1, next state = menu , if gameState = 0, next state = end
	
	
	//kb parameters
	parameter kD = 8'h23; 
   parameter kF = 8'h2B;
   parameter kJ = 8'h3B; 
   parameter kK = 8'h42; 
	parameter kESC = 8'h76; 
	parameter kSpace = 8'h29;
	

	
	

	kb kb_input (
    .CLOCK_50(CLOCK_50),  // Connect CLOCK_50 to the module
    .PS2_CLK(PS2_CLK),    // Connect PS2_CLK
    .PS2_DAT(PS2_DAT),    // Connect PS2_DAT
    .pressedKey(pressedKey), // Get pressedKey output
	 .wasPressed(wasPressed)
	);	 
	
	Audio song(
	// Inputs
	.CLOCK_50(CLOCK_50),
	.KEY(KEY),
	.wasPressed(wasPressed),
	.pressedKey(pressedKey),
	.gameover(gameOver),
	.currentState(currentState),
	.y1(y1),
	.y2(y2),
	.y3(y3),
	.y4(y4),
	
	
	.AUD_ADCDAT(AUD_ADCDAT),

	// Bidirectihonals
	.AUD_BCLK(AUD_BCLK),
	.AUD_ADCLRCK(AUD_ADCLRCK),
	.AUD_DACLRCK(AUD_DACLRCK),

	.FPGA_I2C_SDAT(FPGA_I2C_SDAT),

	// Outputs
	.AUD_XCK(AUD_XCK),
	.AUD_DACDAT(AUD_DACDAT),

	.FPGA_I2C_SCLK(FPGA_I2C_SCLK)
);






	
	//////////////////	
	//updater for FSM
	//////////////////
	
	always @(posedge CLOCK_50)
	begin
		//reset if esc is pressed 
		if(pressedKey == kESC)
		begin
			currentState <=Menu;
		end
		
		else
		begin
			//prevState is for game rendering module, if the prevstate was Game, conitinue renders, if prevState was Menu, reset render
			currentState <= nextState;
		end
	end
	
	//////////////////
	//////////////////
	
	
	
	FSM gameState (currentState, gameOver, pressedKey, wasPressed, nextState);		
	
	
	
	score scoreCounter(pressedKey, CLOCK_50, wasPressed, y1, y2, y3, y4, currentState, HEX0, HEX1, gameOver);

	
	
	wire [7:0] y1, y2, y3, y4;
	
	drawBg gameScreen (
    .CLOCK_50(CLOCK_50),
    .KEY(KEY),
    .currentState(currentState),
	 .tileState(tileState),
	 .Y1(y1),
	 .Y2(y2),
	 .Y3(y3),
	 .Y4(y4),
	 .pressedKey(pressedKey),
	 .wasPressed(wasPressed),
	 .gameOver(gameOver),
    .VGA_R(VGA_R),
    .VGA_G(VGA_G),
    .VGA_B(VGA_B),
    .VGA_HS(VGA_HS),
    .VGA_VS(VGA_VS),
    .VGA_BLANK_N(VGA_BLANK_N),
    .VGA_SYNC_N(VGA_SYNC_N),
    .VGA_CLK(VGA_CLK)
	);
	
//	drawgBg uiScreens (CLOCK_50, KEY, currentState,
//				VGA_R, VGA_G, VGA_B,
//				VGA_HS, VGA_VS, VGA_BLANK_N, VGA_SYNC_N, VGA_CLK)
//				
//				
	
	
	 reg [1:0] stateStorage [0:25];  // array for note lengths
	 
	 reg [31:0] noteLen [0:25];  // array for note lengths
	  
	 
	 
	initial begin
        // "random lanes" 
		stateStorage[0] = 0;
		stateStorage[1] = 2;
		stateStorage[2] = 3;
		stateStorage[3] = 1;
		stateStorage[4] = 2;
		stateStorage[5] = 0;
		stateStorage[6] = 3;
		stateStorage[7] = 1;
		stateStorage[8] = 2;
		stateStorage[9] = 3;
		stateStorage[10] = 1;
		stateStorage[11] = 0;
		stateStorage[12] = 2;
		stateStorage[13] = 3;
		stateStorage[14] = 1;
		stateStorage[15] = 0;
		stateStorage[16] = 2;
		stateStorage[17] = 3;
		stateStorage[18] = 1;
		stateStorage[19] = 0;
		stateStorage[20] = 3;
		stateStorage[21] = 2;
		stateStorage[22] = 1;
		stateStorage[23] = 3;
		stateStorage[24] = 0;
		stateStorage[25] = 2;
		
		
		noteLen[0] = 24999999; // quarter note 
		noteLen[1] = 24999999;
		noteLen[2] = 24999999;
		noteLen[3] = 24999999;
		noteLen[4] = 24999999;
		noteLen[5] = 24999999;
		noteLen[6] = 49999999; // half note 
		noteLen[7] = 24999999;
		noteLen[8] = 24999999;
		noteLen[9] = 49999999;
		noteLen[10] = 24999999;
		noteLen[11] = 24999999;
		noteLen[12] = 49999999;
		noteLen[13] = 24999999;
		noteLen[14] = 24999999;
		noteLen[15] = 24999999;
		noteLen[16] = 24999999;
		noteLen[17] = 24999999;
		noteLen[18] = 24999999;
		noteLen[19] = 24999999;
		noteLen[20] = 24999999;
		noteLen[21] = 24999999;
		noteLen[22] = 24999999;
		noteLen[23] = 24999999;
		noteLen[24] = 24999999;
		noteLen[25] = 79999999; // whole note 
	end
		 
		 
	reg [2:0] tileState;
	reg [5:0] i;
	reg [26:0] lengthCount;


	always @(posedge CLOCK_50)
	begin
		
		if(gameOver)
		begin
		tileState<=5;
		i<=0;
		lengthCount <=0;
		end
		
		
		else if(i < 25) 
		begin
		
		tileState <= stateStorage[i];
			
			
		//note timer
			if (lengthCount == noteLen[i])
			begin
				lengthCount <= 0;
				//increment to next state if current note duration is over
				i <= i+1;
			end
			
		
			else
			begin
				lengthCount <= lengthCount + 1;
			end
		end
	end
		 
endmodule

	





module FSM(currentState, gameOver, pressedKey, wasPressed, nextState);
	input [1:0] currentState;
	input gameOver;
	input [7:0]pressedKey;
	input wasPressed;
	output reg [1:0] nextState;
	
	parameter Menu = 2'b00, //start screen, if gameState = 1, next state = game, is gameState = 0, next state = menu
				 Game = 2'b01, //game screen, if gameState = 1, next state = game, if gameState = 0, next state = end
				 End = 2'b10; //end screen, if gameState=1, next state = menu , if gameState = 0, next state = end
	
	//kb parameters
	parameter kD = 8'h23; 
   parameter kF = 8'h2B;
   parameter kJ = 8'h3B; 
   parameter kK = 8'h42; 
	parameter kESC = 8'h76; 
	parameter kSpace = 8'h29;
	parameter kEnter = 8'h5A;
	
//whenever inputs change, run				
	always @(currentState, gameOver, pressedKey)
	begin
		
		case (currentState)
			
				Menu: if (pressedKey == kSpace && wasPressed) nextState = Game;
					else nextState = Menu;
				
				Game: if (!gameOver && (pressedKey != kESC)) nextState = Game;
					else nextState = End;
				
				End: if (pressedKey == kEnter && wasPressed) nextState = Menu;
					else nextState = End;
					
				default: nextState = Menu;
			
		endcase
	end
endmodule
			


			
module score (
    input wire [7:0] pressedKey,
    input wire CLOCK_50,
    input wire received_data_en,
    input wire [7:0] y1, y2, y3, y4,
    input wire [1:0] currentState,
    output wire [6:0] HEX0, HEX1,
    output reg gameover
);

    reg [7:0] counter;
    reg [3:0] hit_tiles;
    wire system_reset;

    // Key definitions
    localparam KEY_D = 8'h23;
    localparam KEY_F = 8'h2B;
    localparam KEY_J = 8'h3B;
    localparam KEY_K = 8'h42;
    localparam KEY_ESC = 8'h76;
    localparam KEY_SPACE = 8'h29;
    localparam KEY_ENTER = 8'h5A;

    // State definitions
    localparam menuS = 2'b00;
    localparam gameS = 2'b01;
    localparam endS = 2'b10;

    reg reset;

    initial begin
        reset = 1'b0;
        gameover = 1'b1;
        counter = 8'b0;
        hit_tiles = 4'b0;
    end

    always @(posedge CLOCK_50) begin
        if (currentState == menuS && pressedKey == KEY_SPACE && received_data_en) begin
            gameover <= 0;
            reset <= 0;
            counter <= 8'b0;
            hit_tiles <= 4'b0;
        end
        else if (currentState == gameS && pressedKey == KEY_ESC) begin
            gameover <= 1;
            reset <= 0;
        end
			
			
			
			//tile will always touch the bottom, just a matter of if it was clicked before or not
			//if tile has not been hit AND y position has touched bottom, then game over
        else if (currentState == gameS && !gameover && (
            ((y1 + 31 >= 216) && !hit_tiles[0]) ||
            ((y2 + 31 >= 216) && !hit_tiles[1]) ||
            ((y3 + 31 >= 216) && !hit_tiles[2]) ||
            ((y4 + 31 >= 216) && !hit_tiles[3])
        )) 
		  begin
            gameover <= 1;
            reset <= 1;
        end
		  
		  
        else if (received_data_en && currentState == gameS && !gameover) begin
            if (pressedKey == KEY_D && y1 + 32 > 183 && !hit_tiles[0]) begin
                hit_tiles[0] <= 1;
                if (counter == 8'd99)
                    counter <= 8'b0;
                else
                    counter <= counter + 1'b1;
            end
            else if (pressedKey == KEY_F && y2 + 32 > 183 && !hit_tiles[1]) begin
                hit_tiles[1] <= 1;
                if (counter == 8'd99)
                    counter <= 8'b0;
                else
                    counter <= counter + 1'b1;
            end
            else if (pressedKey == KEY_J && y3 + 32 > 183 && !hit_tiles[2]) begin
                hit_tiles[2] <= 1;
                if (counter == 8'd99)
                    counter <= 8'b0;
                else
                    counter <= counter + 1'b1;
            end
            else if (pressedKey == KEY_K && y4 + 32 > 183 && !hit_tiles[3]) begin
                hit_tiles[3] <= 1;
                if (counter == 8'd99)
                    counter <= 8'b0;
                else
                    counter <= counter + 1'b1;
            end
        end
			
			
			
			//
        if (y1 < 32) hit_tiles[0] <= 0;
        if (y2 < 32) hit_tiles[1] <= 0;
        if (y3 < 32) hit_tiles[2] <= 0;
        if (y4 < 32) hit_tiles[3] <= 0;
    end

    wire [3:0] tens_digit = counter / 10;
    wire [3:0] ones_digit = counter % 10;

    DecTo7Seg display_tens (
        .counter(tens_digit),
        .seg(HEX1)
    );

    DecTo7Seg display_ones (
        .counter(ones_digit),
        .seg(HEX0)
    );

endmodule
			
			
			
		


module DecTo7Seg (
    input [3:0] counter,      
    output reg [6:0] seg      
);

    always @(*) begin
        case (counter)
            4'd0: seg = 7'b1000000;  
            4'd1: seg = 7'b1111001;  
            4'd2: seg = 7'b0100100;  
            4'd3: seg = 7'b0110000;  
            4'd4: seg = 7'b0011001;  
            4'd5: seg = 7'b0010010;  
            4'd6: seg = 7'b0000010;  
            4'd7: seg = 7'b1111000;  
            4'd8: seg = 7'b0000000; 
            4'd9: seg = 7'b0010000; 
            default: seg = 7'b1111111; 
        endcase
    end

endmodule
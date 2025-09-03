
module Audio (
	// Inputs
	CLOCK_50,
	KEY,
	
	wasPressed,
	pressedKey,
	gameover,
	currentState,
	
	y1,y2,y3,y4,

	AUD_ADCDAT,

	// Bidirectihonals
	AUD_BCLK,
	AUD_ADCLRCK,
	AUD_DACLRCK,

	FPGA_I2C_SDAT,

	// Outputs
	AUD_XCK,
	AUD_DACDAT,

	FPGA_I2C_SCLK
);

/*****************************************************************************
 *                           Parameter Declarations                          *
 *****************************************************************************/


/*****************************************************************************
 *                             Port Declarations                             *
 *****************************************************************************/
// Inputs
input				CLOCK_50;
input		[3:0]	KEY;

input wasPressed;
input [7:0] pressedKey;
input gameover;
input [1:0] currentState;
input [7:0] y1,y2,y3,y4;

input				AUD_ADCDAT;

// Bidirectionals
inout				AUD_BCLK;
inout				AUD_ADCLRCK;
inout				AUD_DACLRCK;

inout				FPGA_I2C_SDAT;

// Outputs
output				AUD_XCK;
output				AUD_DACDAT;

output				FPGA_I2C_SCLK;


/*****************************************************************************
 *                 Internal Wires and Registers Declarations                 *
 *****************************************************************************/
// Internal Wires
wire				audio_in_available;
wire		[31:0]	left_channel_audio_in;
wire		[31:0]	right_channel_audio_in;
wire				read_audio_in;

wire				audio_out_allowed;
wire		[31:0]	left_channel_audio_out;
wire		[31:0]	right_channel_audio_out;
wire				write_audio_out;

// Internal Registers

reg [18:0] delay_cnt;
reg [18:0] delay;

reg snd;

// State Machine Registers

/*****************************************************************************
 *                         Finite State Machine(s)                           *
 *****************************************************************************/


 parameter clock = 50000000;
 
 //// freq of notes:
 
 
// parameter  e = 329;  // Define frequencies as integers
// parameter  d = 294;
// parameter  c = 261;
// parameter  g = 392;



reg [31:0] freq [0:25];  // Array for frequencies
 
 
 
 
    // Initialize the frequencies and note lengths
    initial begin
        // freq 
        freq[0] = 329;  // e
        freq[1] = 294;  // d
        freq[2] = 261;  // c
        freq[3] = 294;  // d
        freq[4] = 329;  // e
        freq[5] = 329;  // e
        freq[6] = 329;  // e
        freq[7] = 294;  // d
        freq[8] = 294;  // d
        freq[9] = 294;  // d
        freq[10] = 329; // e
        freq[11] = 392; // g
        freq[12] = 392; // g
        freq[13] = 329; // e
        freq[14] = 294; // d
        freq[15] = 261; // c
        freq[16] = 294; // d
        freq[17] = 329; // e
        freq[18] = 329; // e
        freq[19] = 329; // e
        freq[20] = 329; // e
        freq[21] = 294; // d
        freq[22] = 294; // d
        freq[23] = 329; // e
        freq[24] = 294; // d
        freq[25] = 261; // c
    end
 
 //duration clock
 always @(posedge CLOCK_50)
 begin
	
  end
  
		
	
/*****************************************************************************
 *                             Sequential Logic                              *
 *****************************************************************************/

localparam KEY_D = 8'h23;
localparam KEY_F = 8'h2B;
localparam KEY_J = 8'h3B;
localparam KEY_K = 8'h42;
 
 
reg isPlaying;			
reg [5:0] i;		
reg [26:0] lengthCount;


initial
	begin
	isPlaying = 0;
	i = 0;
	lengthCount = 0;
	end
	
	
always @(posedge CLOCK_50)
begin

	if (gameover)
	i <= 0; 
	
	
	else if(i < 25) 
	begin
	
	if (wasPressed && currentState == 1 && !gameover) 
	begin
 
		if (!isPlaying && (pressedKey == KEY_D && y1 + 32 > 183 ) ||
			 (pressedKey == KEY_F && y2 + 32 > 183 ) ||
			 (pressedKey == KEY_J && y3 + 32 > 183 ) ||
			 (pressedKey == KEY_K && y4 + 32 > 183 )) 
		begin
			isPlaying <= 1;
			delay <= clock/(2*freq[i]);
		end
	end
		
		
	if (isPlaying)
	begin
		if (lengthCount == 5000000)
		begin
			lengthCount <= 0;
			isPlaying <= 0;
			i <= i+1;		
		end
		
		
		else
			lengthCount <= lengthCount + 1;
		end
	end	
		
end
	
	
	
	
//freq creator
always @(posedge CLOCK_50)
	if(delay_cnt == delay) 
	begin
		delay_cnt <= 0;
		snd <= !snd;
	end 
	
	else 
	delay_cnt <= delay_cnt + 1;

	
/*****************************************************************************
 *                            Combinational Logic                            *
 *****************************************************************************/


wire [31:0] sound = (!isPlaying) ? 0 : snd ? 32'd10000000 : -32'd10000000;


assign read_audio_in			= audio_in_available & audio_out_allowed;

assign left_channel_audio_out	= left_channel_audio_in+sound;
assign right_channel_audio_out	= right_channel_audio_in+sound;
assign write_audio_out			= audio_in_available & audio_out_allowed;

/*****************************************************************************
 *                              Internal Modules                             *
 *****************************************************************************/

Audio_Controller Audio_Controller (
	// Inputs
	.CLOCK_50						(CLOCK_50),
	.reset						(~KEY[0]),

	.clear_audio_in_memory		(),
	.read_audio_in				(read_audio_in),
	
	.clear_audio_out_memory		(),
	.left_channel_audio_out		(left_channel_audio_out),
	.right_channel_audio_out	(right_channel_audio_out),
	.write_audio_out			(write_audio_out),

	.AUD_ADCDAT					(AUD_ADCDAT),

	// Bidirectionals
	.AUD_BCLK					(AUD_BCLK),
	.AUD_ADCLRCK				(AUD_ADCLRCK),
	.AUD_DACLRCK				(AUD_DACLRCK),


	// Outputs
	.audio_in_available			(audio_in_available),
	.left_channel_audio_in		(left_channel_audio_in),
	.right_channel_audio_in		(right_channel_audio_in),

	.audio_out_allowed			(audio_out_allowed),

	.AUD_XCK					(AUD_XCK),
	.AUD_DACDAT					(AUD_DACDAT)

);

avconf #(.USE_MIC_INPUT(1)) avc (
	.FPGA_I2C_SCLK					(FPGA_I2C_SCLK),
	.FPGA_I2C_SDAT					(FPGA_I2C_SDAT),
	.CLOCK_50					(CLOCK_50),
	.reset						(~KEY[0])
);

endmodule


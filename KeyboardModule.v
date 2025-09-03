module kb (CLOCK_50, PS2_CLK, PS2_DAT, pressedKey, wasPressed);
	 input CLOCK_50;
    inout PS2_CLK;
    inout PS2_DAT;
	 output reg [7:0] pressedKey;
	 output reg wasPressed;
	 
	
	
	/////////////////////////////
	//Wires for ps2_controller
	/////////////////////////////
	
	 //actual data
    wire [7:0] received_data;

	 //if data was sent from kb
    wire received_data_en;
	 
	 //not needed
    wire command_was_sent;
    wire error_communication_timed_out;

	 
	 /////////////////////////////
	 
	 
	 /////////////////////////////
	 //key codes for dfjk
	 /////////////////////////////
	 
	 
	 /////////////////////////////
	 
	 
	 
	 
	 /////////////////////////////
    // Instantiate PS2_Controller
	 /////////////////////////////
	 
    PS2_Controller PS2_Controller_inst (
        .CLOCK_50(CLOCK_50),                           
        .reset(reset),
		  
        .the_command(8'h00),                          
        .send_command(1'b0),  
		  
        .PS2_CLK(PS2_CLK),
        .PS2_DAT(PS2_DAT),
		  
        .command_was_sent(command_was_sent),
        .error_communication_timed_out(error_communication_timed_out),
		  
        .received_data(received_data),
        .received_data_en(received_data_en)
    );
	 
	 /////////////////////////////
	 
	 
	 
	 /////////////////////////////
	 //checking for any new inputs on posedge of slowclock
	 /////////////////////////////
	 
	 
	 ///slow clock wires
	 
		
		
	 always @(posedge CLOCK_50) 
	 begin
			wasPressed <= received_data_en;
        if  (received_data_en == 1'b1) 
		  begin
            pressedKey <= received_data;
		 end
    end
	

endmodule


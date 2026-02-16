`timescale 1ns / 1ps

module tb_clahe_core;

    // Parameters
    parameter DATA_WIDTH = 10;
    parameter CLK_PERIOD = 6.734; // 148.5 MHz

    // Signals
    reg clk;
    reg rst_n;
    reg [DATA_WIDTH-1:0] s_axis_tdata;
    reg s_axis_tvalid;
    reg s_axis_tlast;
    wire s_axis_tready;
    
    wire [DATA_WIDTH-1:0] m_axis_tdata;
    wire m_axis_tvalid;
    wire m_axis_tlast;
    reg m_axis_tready;

    // DUT Instantiation
    clahe_core #(
        .DATA_WIDTH(DATA_WIDTH)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tvalid(s_axis_tvalid),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tready(s_axis_tready),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tvalid(m_axis_tvalid),
        .m_axis_tlast(m_axis_tlast),
        .m_axis_tready(m_axis_tready)
    );

    // Clock Generation
    initial begin
        clk = 0;
        forever #(CLK_PERIOD/2) clk = ~clk;
    end

    // Stimulus
    initial begin
        // Initialize Inputs
        rst_n = 0;
        s_axis_tdata = 0;
        s_axis_tvalid = 0;
        s_axis_tlast = 0;
        m_axis_tready = 1;

        // Reset Pulse
        #100;
        rst_n = 1;
        #100;

        // Send a few pixels
        @(posedge clk);
        s_axis_tvalid = 1;
        s_axis_tdata = 10'd512; // Grey
        @(posedge clk);
        s_axis_tdata = 10'd100; // Dark
        @(posedge clk);
        s_axis_tdata = 10'd900; // Bright
        s_axis_tlast = 1;
        @(posedge clk);
        s_axis_tvalid = 0;
        s_axis_tlast = 0;

        #1000;
        $finish;
    end

    // Monitor
    initial begin
        $monitor("Time=%t | IN=%d (Valid=%b) | OUT=%d (Valid=%b)", 
                 $time, s_axis_tdata, s_axis_tvalid, m_axis_tdata, m_axis_tvalid);
    end

endmodule

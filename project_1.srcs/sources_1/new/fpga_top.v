module fpga_top (
    input  wire [7:0]  sw,
    output wire [15:0] led
);

    wire [6:0] encoded_code;
    wire [6:0] received_code;
    wire [2:0] syndrome;
    wire [6:0] corrected_code;
    wire [3:0] data_out;
    wire       error_detected;
    wire       parity_bit;
    wire       parity_error;
    wire [3:0] parity_data_out;

    parity_hamming_top dut (
        .data_in(sw[3:0]),
        .inject_error(sw[4]),
        .error_position(sw[7:5]),
        .encoded_code(encoded_code),
        .received_code(received_code),
        .syndrome(syndrome),
        .corrected_code(corrected_code),
        .data_out(data_out),
        .error_detected(error_detected),
        .parity_bit(parity_bit),
        .parity_error(parity_error)
    );

    // LEDs display recovered data, error status, syndrome,
    // corrected Hamming codeword, and parity-check status.
    assign led[3:0]   = data_out;
    assign led[4]     = error_detected;
    assign led[7:5]   = syndrome;
    assign led[14:8]  = corrected_code;
    assign led[15]    = parity_error;

endmodule

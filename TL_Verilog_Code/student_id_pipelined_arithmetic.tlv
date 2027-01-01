\m5_TLV_version 1d: tl-x.org
\m5

\SV
   m5_makerchip_module

\TLV

   |calc
      @0
         $a[7:0] = 8'd50;
         $b[7:0] = 8'd4;
         $c[7:0] = 8'd11;

         // Alternate-cycle input valid
         $valid_in = !*reset && !(*cyc_cnt[0]);

      @1
         // Stage 1: Addition
         $sum[8:0] = $a + $b;
         $valid_s1 = $valid_in;

      @2
         // Stage 2: Multiplication
         $out[9:0] = $sum * $c;
         $valid_out = $valid_s1;

   *passed = *cyc_cnt > 20;
   *failed = 1'b0;

\SV
   endmodule

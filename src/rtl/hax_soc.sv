module hax_soc #(
  parameter bit          X_EXT = 1'b0,
  parameter int unsigned X_NUM_RS = 2,
  parameter int unsigned X_ID_WIDTH = 4,
  parameter int unsigned X_MEM_WIDTH = 32,
  parameter int unsigned X_RDATA_WIDTH = 32,
  parameter int unsigned X_RFREG_WIDTH = 32
) (
  `include "hax_soc_signals.svh"
);
  cv32e40x_if_xif #(
    .X_NUM_RS      (X_NUM_RS),
    .X_ID_WIDTH    (X_ID_WIDTH),
    .X_MEM_WIDTH   (X_MEM_WIDTH)
  ) xif_if ();

  cv32e40x_core #(
      // .LIB                        (            0 ),
      // .RV32                       (        RV32I ),
      // .A_EXT                      (       A_NONE ),
      // .B_EXT                      (       B_NONE ),
      // .M_EXT                      (            M ),
      // .X_EXT                      (            0 ),
      // .X_NUM_RS                   (            2 ),
      // .X_ID_WIDTH                 (            4 ),
      // .X_MEM_WIDTH                (           32 ),
      // .X_RFR_WIDTH                (           32 ),
      // .X_RFW_WIDTH                (           32 ),
      // .X_MISA                     (        32'h0 ),
      // .X_ECS_XS                   (         2'b0 ),
      // .DEBUG                      (            1 ),
      // .DM_REGION_START            ( 32'hF0000000 ),
      // .DM_REGION_END              ( 32'hF0003FFF ),
      // .DBG_NUM_TRIGGERS           (            1 ),
      // .NUM_MHPMCOUNTERS           (            1 ),
      // .PMA_NUM_REGIONS            (            1 ),
      // .PMA_CFG                    (              ),
      // .CLIC                       (            0 ),
      // .CLIC_ID_WIDTH              (            5 )
  ) u_core (
      // Clock and reset
      .clk_i                    (clk),
      .rst_ni                   (rst_n),
      .scan_cg_en_i             (),

      // Configuration
      .boot_addr_i              (),
      .mtvec_addr_i             (),
      .dm_halt_addr_i           (),
      .dm_exception_addr_i      (),
      .mhartid_i                (),
      .mimpid_patch_i           (),

      // Instruction memory interface
      .instr_req_o              (),
      .instr_gnt_i              (),
      .instr_addr_o             (),
      .instr_memtype_o          (),
      .instr_prot_o             (),
      .instr_dbg_o              (),
      .instr_rvalid_i           (),
      .instr_rdata_i            (),
      .instr_err_i              (),

      // Data memory interface
      .data_req_o               (),
      .data_gnt_i               (),
      .data_addr_o              (),
      .data_atop_o              (),
      .data_be_o                (),
      .data_memtype_o           (),
      .data_prot_o              (),
      .data_dbg_o               (),
      .data_wdata_o             (),
      .data_we_o                (),
      .data_rvalid_i            (),
      .data_rdata_i             (),
      .data_err_i               (),
      .data_exokay_i            (),

      // Cycle, Time
      .mcycle_o                 (),
      .time_i                   (),

      // eXtension interface
      .xif_compressed_if        (xif_if),
      .xif_issue_if             (xif_if),
      .xif_commit_if            (xif_if),
      .xif_mem_if               (xif_if),
      .xif_mem_result_if        (xif_if),
      .xif_result_if            (xif_if),

      // Interrupt interface
      .irq_i                    (),

      .clic_irq_i               (),
      .clic_irq_id_i            (),
      .clic_irq_level_i         (),
      .clic_irq_priv_i          (),
      .clic_irq_shv_i           (),

      // Fencei flush handshake
      .fencei_flush_req_o       (),
      .fencei_flush_ack_i       (),

      // Debug interface
      .debug_req_i              (),
      .debug_havereset_o        (),
      .debug_running_o          (),
      .debug_halted_o           (),
      .debug_pc_valid_o         (),
      .debug_pc_o               (),

      // Special control signals
      .fetch_enable_i           (),
      .core_sleep_o             (),
      .wu_wfe_i                 ()
  );

endmodule : hax_soc

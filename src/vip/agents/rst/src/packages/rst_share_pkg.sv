package rst_share_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  typedef enum {
    RST_ACTIVE_HIGH,
    RST_ACTIVE_LOW
  } rst_mode_e;

  typedef enum {
    RST_ASYNC,
    RST_SYNC
  } rst_sync_mode_e;

  typedef enum {
    RST_ASSERT,
    RST_DEASSERT,
    RST_PULSE
  } rst_cmd_e;

  `include "rst_seq_item.sv"
endpackage : rst_share_pkg

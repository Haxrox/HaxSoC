package hax_log_pkg;
  `include "hax_log_include.sv"

  parameter string ID_NO_VIF = "NO_VIF";
  parameter string ID_NO_CFG = "NO_CFG";

  parameter string MSG_NO_VIF = "%s vif not found for %s";
  parameter string MSG_NO_CFG = "%s cfg not found for %s";

  parameter string MSG_BAD_CMD = "Invalid %s : %s";
  parameter string MSG_BAD_MODE = "Invalid %s : %s";
endpackage : hax_log_pkg

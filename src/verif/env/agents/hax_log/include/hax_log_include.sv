`ifndef HAX_LOG_INCLUDE_SV
`define HAX_LOG_INCLUDE_SV

`define ERROR_NO_VIF(PARENT, VIF) \
  `uvm_error(hax_log_pkg::ID_NO_VIF, $sformatf(hax_log_pkg::MSG_NO_VIF, $typename(VIF), PARENT.get_type_name()))

`define ERROR_NO_CFG(PARENT, CFG) \
  `uvm_error(hax_log_pkg::ID_NO_CFG, $sformatf(hax_log_pkg::MSG_NO_CFG, $typename(CFG), PARENT.get_type_name()))

`endif

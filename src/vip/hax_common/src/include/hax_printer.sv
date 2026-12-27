class hax_printer #(type T = uvm_sequence_item) extends uvm_subscriber #(T);
  `uvm_component_utils(hax_printer #(T))

  uvm_verbosity verbosity = UVM_MEDIUM;

  extern function hax_printer::new(string name = "hax_printer", uvm_component parent = null);
  extern function void hax_printer::write(T t);
endclass : hax_printer

function hax_printer::new(string name = "hax_printer", uvm_component parent = null);
  super.new(name, parent);
endfunction : new

function void hax_printer::write(T t);
  if (t == null) begin
    `uvm_warning(get_type_name(), "Received null transaction");
    return;
  end

  `uvm_info(get_type_name(), $sformatf("%s Transaction:\n%s", t.get_type_name(), t.sprint()), verbosity);
endfunction : write

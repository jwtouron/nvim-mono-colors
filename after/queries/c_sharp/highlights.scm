; extends
; Where types and constructors are defined: the usual queries capture these like any use
; Priority 126 is above semantic tokens
([
  (class_declaration name: (identifier) @type.definition)
  (interface_declaration name: (identifier) @type.definition)
  (struct_declaration name: (identifier) @type.definition)
  (record_declaration name: (identifier) @type.definition)
  (enum_declaration name: (identifier) @type.definition)
  (delegate_declaration name: (identifier) @type.definition)
] (#set! priority 126))
((constructor_declaration name: (identifier) @function.method) (#set! priority 126))

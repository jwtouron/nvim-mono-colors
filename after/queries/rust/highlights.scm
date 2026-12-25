; extends
; Where types and constructors are defined: the usual queries capture these like any use
; Priority 126 is above semantic tokens
(struct_item name: (type_identifier) @type.definition)
(enum_item name: (type_identifier) @type.definition)
(trait_item name: (type_identifier) @type.definition)
(type_item name: (type_identifier) @type.definition)
((macro_definition name: (identifier) @function) (#set! priority 126))

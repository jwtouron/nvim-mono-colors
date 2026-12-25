; extends
; Where types and constructors are defined: the usual queries capture these like any use
(class_declaration name: (type_identifier) @type.definition)
(abstract_class_declaration name: (type_identifier) @type.definition)
(interface_declaration name: (type_identifier) @type.definition)
(type_alias_declaration name: (type_identifier) @type.definition)
(enum_declaration name: (identifier) @type.definition)
((method_definition name: (property_identifier) @function.method) (#eq? @function.method "constructor"))

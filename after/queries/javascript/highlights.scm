; extends
; Where types and constructors are defined: the usual queries capture these like any use
(class_declaration name: (identifier) @type.definition)
((method_definition name: (property_identifier) @function.method) (#eq? @function.method "constructor"))

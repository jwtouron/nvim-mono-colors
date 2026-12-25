; extends
; Where types and constructors are defined: the usual queries capture these like any use
(class_definition name: (identifier) @type.definition)
((class_definition body: (block (function_definition name: (identifier) @function.method))) (#any-of? @function.method "__init__" "__new__"))

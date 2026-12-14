(package_clause (package_identifier) @name) @namespace

(function_declaration name: (identifier) @name) @definition.function
(method_declaration
  receiver: (parameter_list
    (parameter_declaration
      type: [
        (type_identifier) @owner
        (pointer_type (type_identifier) @owner)
        (generic_type type: (type_identifier) @owner)
        (pointer_type (generic_type type: (type_identifier) @owner))
      ]))
  name: (field_identifier) @name) @definition.method
(type_spec name: (type_identifier) @name type: (interface_type)) @definition.interface
(type_spec name: (type_identifier) @name) @definition.type
(type_alias name: (type_identifier) @name) @definition.type
; An embedded field: the struct gets its methods, found through it the way
; a class's are found through its base, the shallowest first.
(type_spec
  name: (type_identifier) @owner
  type: (struct_type
    (field_declaration_list
      (field_declaration
        !name
        type: [
          (type_identifier) @name
          (pointer_type (type_identifier) @name)
          (qualified_type name: (type_identifier) @name)
          (pointer_type (qualified_type name: (type_identifier) @name))
          (generic_type type: (type_identifier) @name)
        ]) @relation.inherits)))
; Without the field: `name:` matches only the first name of `const a, b = 1, 2`
(source_file (const_declaration (const_spec (identifier) @name) @definition.constant))
(source_file (var_declaration (var_spec name: (identifier) @name) @definition.constant))
(source_file (var_declaration (var_spec_list (var_spec name: (identifier) @name) @definition.constant)))

(call_expression function: (identifier) @name) @reference.call
(call_expression
  function: (selector_expression operand: (identifier) @owner field: (field_identifier) @name)) @reference.call
(call_expression
  function: (selector_expression operand: (_) @receiver field: (field_identifier) @name)) @reference.call
(composite_literal type: (type_identifier) @name) @reference.call
(composite_literal
  type: (qualified_type package: (package_identifier) @owner name: (type_identifier) @name)) @reference.call

(import_spec name: (package_identifier) @alias path: (interpreted_string_literal) @path) @import
(import_spec path: (interpreted_string_literal) @path) @import

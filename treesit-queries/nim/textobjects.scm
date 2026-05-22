(proc_declaration
  body: (_) @function.inner) @function.outer
(func_declaration
  body: (_) @function.inner) @function.outer
(iterator_declaration
  body: (_) @function.inner) @function.outer
(converter_declaration
  body: (_) @function.inner) @function.outer
(method_declaration
  body: (_) @function.inner) @function.outer
(template_declaration
  body: (_) @function.inner) @function.outer
(macro_declaration
  body: (_) @function.inner) @function.outer

(type_declaration (_) @class.inner) @class.outer

(parameter_declaration
  (symbol_declaration_list) @parameter.inner) @parameter.outer

[
  (comment)
  (block_comment)
  (documentation_comment)
  (block_documentation_comment)
] @comment.inner

[
  (comment)+
  (block_comment)
  (documentation_comment)+
  (block_documentation_comment)+
] @comment.outer

;;;; ported from queries/nim/textobjects.scm
;;;; captures added: conditional.inner, conditional.outer, loop.inner, loop.outer, call.inner, call.outer, block.inner, block.outer, assignment.inner, assignment.outer, assignment.lhs, assignment.rhs, return.inner, return.outer, statement.outer, number.inner

[
  (if)
  (when)
  (conditional_declaration)
  (case)
  (variant_declaration)
  (elif_branch)
  (else_branch)
  (of_branch)
] @conditional.outer

(if
  condition: (_) @conditional.inner)

(if
  consequence: (statement_list) @conditional.inner)

(when
  condition: (_) @conditional.inner)

(when
  consequence: (statement_list) @conditional.inner)

(conditional_declaration
  condition: (_) @conditional.inner)

(conditional_declaration
  consequence: (field_declaration_list) @conditional.inner)

(elif_branch
  condition: (_) @conditional.inner)

(elif_branch
  consequence: [
    (statement_list)
    (field_declaration_list)
  ] @conditional.inner)

(else_branch
  consequence: [
    (statement_list)
    (field_declaration_list)
  ] @conditional.inner)

(case
  value: (_) @conditional.inner)

(variant_declaration
  (variant_discriminator_declaration) @conditional.inner)

(of_branch
  values: (expression_list) @conditional.inner)

(of_branch
  consequence: [
    (statement_list)
    (field_declaration_list)
  ] @conditional.inner)

[
  (for)
  (while)
] @loop.outer

(for
  left: (_) @loop.inner
  right: (_) @loop.inner)

(for
  body: (statement_list) @loop.inner)

(while
  condition: (_) @loop.inner)

(while
  body: (statement_list) @loop.inner)

(call
  (argument_list) @call.inner) @call.outer

(case
  ":"
  _+ @block.inner) @block.outer

(object_declaration
  (field_declaration_list) @block.inner) @block.outer

(tuple_type
  (field_declaration_list
    .
    "["
    _+ @block.inner
    "]" .)) @block.outer

(enum_declaration
  .
  "enum"
  _+ @block.inner) @block.outer

(using_section
  .
  "using"
  _+ @block.inner) @block.outer

(const_section
  .
  "const"
  _+ @block.inner) @block.outer

(let_section
  .
  "let"
  _+ @block.inner) @block.outer

(var_section
  .
  "var"
  _+ @block.inner) @block.outer

(type_section
  .
  "type"
  _+ @block.inner)

(_
  (statement_list) @block.inner) @block.outer

(variable_declaration
  (symbol_declaration_list) @assignment.lhs
  type: (type_expression)? @assignment.lhs
  value: (_) @assignment.rhs @assignment.inner) @assignment.outer

(type_declaration
  (type_symbol_declaration) @assignment.lhs
  .
  "="
  .
  (_) @assignment.rhs @assignment.inner) @assignment.outer

(assignment
  left: (_) @assignment.lhs
  right: (_) @assignment.rhs @assignment.inner) @assignment.outer

(colon_expression
  left: (_) @assignment.lhs
  right: (_) @assignment.rhs @assignment.inner) @assignment.outer

(equal_expression
  left: (_) @assignment.lhs
  right: (_) @assignment.rhs @assignment.inner) @assignment.outer

(field_declaration
  (symbol_declaration_list) @assignment.lhs
  type: (type_expression)? @assignment.lhs
  value: (_)? @assignment.rhs @assignment.inner) @assignment.outer

(enum_field_declaration
  (symbol_declaration) @assignment.lhs
  "="?
  value: (_)? @assignment.rhs @assignment.inner) @assignment.outer

(return_statement
  (_) @return.inner) @return.outer

[
  (import_statement)
  (import_from_statement)
  (export_statement)
  (include_statement)
  (discard_statement)
  (return_statement)
  (raise_statement)
  (yield_statement)
  (break_statement)
  (continue_statement)
  (assembly_statement)
  (bind_statement)
  (mixin_statement)
  (pragma_statement)
  (while)
  (static_statement)
  (defer)
  (proc_declaration)
  (func_declaration)
  (method_declaration)
  (iterator_declaration)
  (macro_declaration)
  (template_declaration)
  (converter_declaration)
  (using_section)
  (const_section)
  (let_section)
  (var_section)
  (type_section)
  (block)
  (if)
  (when)
  (case)
  (try)
  (for)
  (assignment)
] @statement.outer

[
  (integer_literal)
  (float_literal)
] @number.inner

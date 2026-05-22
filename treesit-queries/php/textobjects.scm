(class_declaration
  body: (_) @class.inner) @class.outer

(interface_declaration
  body: (_) @class.inner) @class.outer

(trait_declaration
  body: (_) @class.inner) @class.outer

(enum_declaration
  body: (_) @class.inner) @class.outer

(function_definition
  body: (_) @function.inner) @function.outer

(method_declaration
  body: (_) @function.inner) @function.outer

(arrow_function 
  body: (_) @function.inner) @function.outer
  
(anonymous_function_creation_expression
  body: (_) @function.inner) @function.outer

(anonymous_function_use_clause
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(formal_parameters
  ([
    (simple_parameter)
    (variadic_parameter)
    (property_promotion_parameter)
  ] @parameter.inner . ","? @parameter.outer) @parameter.outer)

(arguments
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(comment) @comment.inner

(comment)+ @comment.outer

(array_creation_expression
  (array_element_initializer
    (_) @entry.inner
  ) @entry.outer @entry.movement)

(list_literal
  (_) @entry.inner @entry.outer @entry.movement)

[
  (enum_case)
] @entry.outer @entry.movement

;;;; ported from queries/php/textobjects.scm
;;;; captures added: loop.inner, loop.outer, conditional.inner, conditional.outer, block.inner, block.outer, call.inner, call.outer, statement.outer

; loops
(for_statement
  (compound_statement
    .
    "{"
    _+ @loop.inner
    "}"))

(for_statement) @loop.outer

(foreach_statement
  body: (compound_statement
    .
    "{"
    _+ @loop.inner
    "}"))

(foreach_statement) @loop.outer

(while_statement
  body: (compound_statement
    .
    "{"
    _+ @loop.inner
    "}"))

(while_statement) @loop.outer

(do_statement
  body: (compound_statement
    .
    "{"
    _+ @loop.inner
    "}"))

(do_statement) @loop.outer

; conditionals
(switch_statement
  body: (switch_block
    .
    "{"
    _+ @conditional.inner
    "}"))

(switch_statement) @conditional.outer

(if_statement
  body: (compound_statement
    .
    "{"
    _+ @conditional.inner
    "}"))

(if_statement) @conditional.outer

(else_clause
  body: (compound_statement
    .
    "{"
    _+ @conditional.inner
    "}"))

(else_if_clause
  body: (compound_statement
    .
    "{"
    _+ @conditional.inner
    "}"))

; blocks
(_
  (switch_block) @block.inner) @block.outer

; call
(function_call_expression) @call.outer

(member_call_expression) @call.outer

(nullsafe_member_call_expression) @call.outer

(scoped_call_expression) @call.outer

(function_call_expression
  arguments: (arguments
    .
    "("
    _+ @call.inner
    ")"))

(member_call_expression
  arguments: (arguments
    .
    "("
    _+ @call.inner
    ")"))

(nullsafe_member_call_expression
  arguments: (arguments
    .
    "("
    _+ @call.inner
    ")"))

(scoped_call_expression
  arguments: (arguments
    .
    "("
    _+ @call.inner
    ")"))

; statement
[
  (expression_statement)
  (declare_statement)
  (return_statement)
  (namespace_use_declaration)
  (namespace_definition)
  (if_statement)
  (empty_statement)
  (switch_statement)
  (while_statement)
  (do_statement)
  (for_statement)
  (foreach_statement)
  (goto_statement)
  (continue_statement)
  (break_statement)
  (try_statement)
  (echo_statement)
  (unset_statement)
  (const_declaration)
  (function_definition)
  (class_declaration)
  (interface_declaration)
  (trait_declaration)
  (enum_declaration)
  (global_declaration)
  (function_static_declaration)
] @statement.outer

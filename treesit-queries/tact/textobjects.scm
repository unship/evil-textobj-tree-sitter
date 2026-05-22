; function.inside & around
; ------------------------

(static_function
  body: (_) @function.inner) @function.outer

(init_function
  body: (_) @function.inner) @function.outer

(bounced_function
  body: (_) @function.inner) @function.outer

(receive_function
  body: (_) @function.inner) @function.outer

(external_function
  body: (_) @function.inner) @function.outer

(function
  body: (_) @function.inner) @function.outer

; class.inside & around
; ---------------------

(struct
  body: (_) @class.inner) @class.outer

(message
  body: (_) @class.inner) @class.outer

(contract
  body: (_) @class.inner) @class.outer

; NOTE: Marked as @definition.interface in tags, as it's semantically correct
(trait
  body: (_) @class.inner) @class.outer

; parameter.inside & around
; -------------------------

(parameter_list
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(argument_list
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(instance_argument_list
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

; comment.inside
; --------------

(comment) @comment.inner

; comment.around
; --------------

(comment)+ @comment.outer

;;;; ported from queries/tact/textobjects.scm
;;;; captures added: attribute.inner, attribute.outer, loop.inner, loop.outer, conditional.inner, conditional.outer, block.inner, block.outer, call.inner, call.outer, return.inner, return.outer, number.inner, assignment.inner, assignment.outer, assignment.lhs, assignment.rhs

("@name"
  "("
  func_name: (func_identifier) @attribute.inner
  ")") @attribute.outer

(contract_attributes
  ("@interface"
    "("
    (string) @attribute.inner
    ")") @attribute.outer)

(trait_attributes
  ("@interface"
    "("
    (string) @attribute.inner
    ")") @attribute.outer)

(trait_attributes
  ("@interface"
    "("
    (string) @attribute.inner
    ")") @attribute.outer)

(while_statement) @loop.outer

(while_statement
  body: (block_statement
    .
    "{"
    _+ @loop.inner
    "}"))

(repeat_statement) @loop.outer

(repeat_statement
  body: (block_statement
    .
    "{"
    _+ @loop.inner
    "}"))

(do_until_statement) @loop.outer

(do_until_statement
  body: (block_statement
    .
    "{"
    _+ @loop.inner
    "}"))

(foreach_statement) @loop.outer

(foreach_statement
  body: (block_statement
    .
    "{"
    _+ @loop.inner
    "}"))

(if_statement) @conditional.outer

(if_statement
  consequence: (block_statement
    .
    "{"
    _+ @conditional.inner
    "}"))

(if_statement
  alternative: (else_clause
    (block_statement
      .
      "{"
      _+ @conditional.inner
      "}")))

(_
  (block_statement) @block.inner) @block.outer

(method_call_expression) @call.outer

(method_call_expression
  arguments: (argument_list
    .
    "("
    _+ @call.inner
    ")"))

(static_call_expression) @call.outer

(static_call_expression
  arguments: (argument_list
    .
    "("
    _+ @call.inner
    ")"))

(instance_expression) @call.outer

(instance_expression
  arguments: (instance_argument_list
    .
    "{"
    _+ @call.inner
    "}"))

(initOf
  name: (identifier) @call.outer
  arguments: (argument_list
    .
    "("
    _+ @call.inner
    ")") @call.outer)

(return_statement
  (_) @return.inner) @return.outer

(integer) @number.inner

(let_statement
  name: (_) @assignment.lhs
  value: (_) @assignment.inner @assignment.rhs) @assignment.outer

(storage_variable
  name: (_) @assignment.lhs
  value: (_) @assignment.inner @assignment.rhs) @assignment.outer

(global_constant
  name: (_) @assignment.lhs
  value: (_) @assignment.inner @assignment.rhs) @assignment.outer

(storage_constant
  name: (_) @assignment.lhs
  value: (_) @assignment.inner @assignment.rhs) @assignment.outer

(field
  name: (_) @assignment.lhs
  value: (_) @assignment.inner @assignment.rhs) @assignment.outer

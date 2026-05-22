(class_definition
  body: (_) @class.inner) @class.outer

(mixin_declaration
  (class_body) @class.inner) @class.outer

(extension_declaration
  (extension_body) @class.inner) @class.outer

(enum_declaration
  body: (_) @class.inner) @class.outer

(type_alias) @class.outer

(_
  (
    [
      (getter_signature)
      (setter_signature)
      (function_signature)
      (method_signature)
      (constructor_signature)
    ]
    .
    (function_body) @function.inner @function.outer
  )  @function.outer
)

(declaration
  [
    (constant_constructor_signature)
    (constructor_signature)
    (factory_constructor_signature)
    (redirecting_factory_constructor_signature)
    (getter_signature)
    (setter_signature)
    (operator_signature)
    (function_signature)
  ]
) @function.outer

(lambda_expression
    body: (_) @function.inner
) @function.outer

(function_expression
    body: (_) @function.inner
) @function.outer

[
  (comment)
  (documentation_comment)
] @comment.inner

(comment)+ @comment.outer

(documentation_comment)+ @comment.outer

(formal_parameter_list
  (
    (formal_parameter) @parameter.inner . ","? @parameter.outer
  ) @parameter.outer
)

(optional_formal_parameters
  (
    (formal_parameter) @parameter.inner . ","? @parameter.outer
  ) @parameter.outer
)

(arguments
  (
    [
      (argument) @parameter.inner
      (named_argument (label) . (_)* @parameter.inner)
    ]
    . ","? @parameter.outer
  ) @parameter.outer
)

(type_arguments
  (
    ((_) . ("." . (_) @parameter.inner @parameter.outer)?) @parameter.inner
    . ","? @parameter.outer
  ) @parameter.outer
)

(expression_statement
  ((identifier) @_name (#any-of? @_name "test" "testWidgets"))
  .
  (selector (argument_part (arguments . (_) . (argument) @test.inner)))
) @test.outer

;;;; ported from queries/dart/textobjects.scm
;;;; captures added: @call.outer @call.inner @block.outer @conditional.inner @conditional.outer @loop.inner @loop.outer @statement.outer

; call
((identifier) @call.outer
  .
  (selector
    (argument_part) @call.outer))

((identifier)
  .
  (selector
    (argument_part
      (arguments
        .
        "("
        _+ @call.inner
        ")"))))

; block
(block) @block.outer

; conditional
(if_statement
  [
    condition: (_)
    consequence: (_)
    alternative: (_)?
  ] @conditional.inner) @conditional.outer

(switch_statement
  body: (switch_block) @conditional.inner) @conditional.outer

(conditional_expression
  [
    consequence: (_)
    alternative: (_)
  ] @conditional.inner) @conditional.outer

; loop
(for_statement
  body: (block) @loop.inner) @loop.outer

(while_statement
  body: (block) @loop.inner) @loop.outer

(do_statement
  body: (block) @loop.inner) @loop.outer

; statement
[
  (break_statement)
  (do_statement)
  (expression_statement)
  (for_statement)
  (if_statement)
  (return_statement)
  (switch_statement)
  (while_statement)
  (assert_statement)
  ;(labeled_statement)
  (yield_statement)
  (yield_each_statement)
  (continue_statement)
  (try_statement)
] @statement.outer


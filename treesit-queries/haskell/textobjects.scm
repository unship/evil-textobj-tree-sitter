(comment) @comment.inner
(comment)+ @comment.outer

(newtype
	(newtype_constructor
		(_) @class.inner)) @class.outer
(data_type
	constructors: (_) @class.inner) @class.outer
(decl/function
	(match expression:(_) @function.inner)) @function.outer
(lambda
	expression:(_) @function.inner) @function.outer

(decl/function
	patterns: (patterns
		(_) @parameter.inner))

(expression/lambda
	patterns: (patterns
	(_) @parameter.inner))

(decl/function
	(infix
		(pattern) @parameter.inner))

;;;; ported from queries/haskell/textobjects.scm
;;;; captures added: call.inner, call.outer, conditional.outer, loop.inner, loop.outer, parameter.outer

(apply
  .
  function: (_)
  _+ @call.inner) @call.outer

(expression/conditional) @conditional.outer

; e.g. forM [1..10] $ \i -> do...
(infix
  (apply
    (name) @_name
    (#eq? @_name "for"))
  (operator) @_op
  (#eq? @_op "$")
  (lambda
    (_)
    (_) @loop.inner)) @loop.outer

; e.g. func x
(function
  (patterns
    (_) @parameter.outer))

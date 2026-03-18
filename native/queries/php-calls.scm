; =============================================================
; Tree-sitter query for extracting function calls from PHP
; =============================================================

; Direct function calls: foo(), bar(1, 2)
(function_call_expression
  function: (name) @callee.name) @call

; Qualified function calls: App\Helpers\foo()
(function_call_expression
  function: (qualified_name
    (name) @callee.name)) @call

; Method calls: $obj->method(), $this->foo()
(member_call_expression
  name: (name) @callee.name) @call

; Nullsafe method calls: $obj?->method()
(nullsafe_member_call_expression
  name: (name) @callee.name) @call

; Static method calls: ClassName::method()
(scoped_call_expression
  name: (name) @callee.name) @call

; Constructor: new Foo()
(object_creation_expression
  (name) @callee.name) @constructor

; Constructor with qualified name: new App\Models\User()
(object_creation_expression
  (qualified_name
    (name) @callee.name)) @constructor

; Use imports: use App\Models\User;
(namespace_use_clause
  (qualified_name
    (name) @import.name)) @import

; Use imports (simple name): use SomeClass;
(namespace_use_clause
  (name) @import.name) @import

# Pure-Janet JetBrains-style language intelligence for swift.

(def- swift-keywords ["actor" "as" "associatedtype" "async" "await" "break" "case" "catch" "class" "continue" "default" "defer" "deinit" "do" "else" "enum" "extension" "fallthrough" "false" "fileprivate" "for" "func" "guard" "if" "import" "in" "init" "inout" "internal" "is" "let" "nil" "open" "operator" "private" "protocol" "public" "repeat" "rethrows" "return" "self" "Self" "static" "struct" "subscript" "super" "switch" "throw" "throws" "true" "try" "typealias" "var" "where" "while"])
(def- swift-stdlib ["print" "Array" "Dictionary" "Set" "Optional" "Result" "Task" "MainActor" "Codable" "Identifiable"])
(def- swift-symbol-rules [["func " "function"] ["public func " "function"] ["private func " "function"] ["struct " "struct"] ["class " "class"] ["enum " "enum"] ["protocol " "interface"] ["actor " "class"]])
(def- swift-import-prefixes ["import "])

(lang-intel/define "swift"
  {:keywords swift-keywords
    :completions (janet-intel/context-completions "swift" swift-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 4}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "swift" buf path text swift-symbol-rules swift-import-prefixes))
    :hover (janet-intel/hover-with-ast "swift")
    :inspections [(janet-intel/todo-inspection "swift")
                  (janet-intel/trailing-ws-inspection "swift")]
    :intentions [(janet-intel/flip-eq-intention "swift")
                 (janet-intel/doc-comment-intention "swift" "///")]})

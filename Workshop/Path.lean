import Workshop.Questionnaire

-- Paths going out from a given node
inductive PathFrom : (q: Questionnaire α) → Type 1 where
  | empty: {q: Questionnaire α} → PathFrom q
  | prepend: {answer: Type}
           → (next: answer → Questionnaire α)
           → (a: answer)
           → PathFrom (next a)
           → PathFrom (Questionnaire.question next)

-- Paths going into a given node
inductive PathTo {q: Questionnaire α} : (subQ: Questionnaire α) → Type 1 where
  | empty: PathTo q
  | append: {answer: Type}
          → (next: answer → Questionnaire α)
          → (a: answer)
          → PathTo (Questionnaire.question next)
          → PathTo (next a)

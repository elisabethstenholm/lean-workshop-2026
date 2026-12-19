import Workshop.Questionnaire

-- Paths going out from a given node
inductive PathFrom : (q: Questionnaire) → Type 1 where
  | empty: {q: Questionnaire} → PathFrom q
  | prepend: (questionData: QuestionData)
           → (next: questionData.answerType → Questionnaire)
           → (a: questionData.answerType)
           → PathFrom (next a)
           → PathFrom (Questionnaire.question questionData next)

-- Paths going into a given node
inductive PathTo {q: Questionnaire} : (subQ: Questionnaire) → Type 1 where
  | empty: PathTo q
  | append: (questionData: QuestionData)
          → (next: questionData.answerType → Questionnaire)
          → (a: questionData.answerType)
          → PathTo (Questionnaire.question questionData next)
          → PathTo (next a)

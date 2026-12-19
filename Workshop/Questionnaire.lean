structure QuestionData where
  answerType: Type
  toAnswer?: String → Option answerType
  question: String

inductive Questionnaire where
  | question (questionData: QuestionData) (next: questionData.answerType → Questionnaire)
  | done (verdict: String)

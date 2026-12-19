inductive Questionnaire (completeAnswer: Type) where
  | question {answer: Type} (next: answer → Questionnaire completeAnswer)
  | finished (answer: completeAnswer)
open Questionnaire

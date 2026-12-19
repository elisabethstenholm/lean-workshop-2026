import Workshop.Questionnaire
import Example.HowManyUnderstood

private
def questionData: QuestionData :=
  { answerType := Nat
    toAnswer? := String.toNat?
    question := "How many talks have you attended today?" }

private
def next (n: Nat) : Questionnaire :=
  if n == 0 then .done "So much for learning..." else howManyUnderstood n

def howManyTalks : Questionnaire :=
  .question questionData next

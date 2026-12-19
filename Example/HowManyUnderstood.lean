import Workshop.Questionnaire

def String.toFin? (n: Nat) (s: String) : Option (Fin n) := do
  let k ← String.toNat? s
  if p : k < n then some ⟨k, p⟩ else none

private
def questionData (n: Nat) : QuestionData :=
  { answerType := Fin (n + 1)
    toAnswer? := String.toFin? (n + 1)
    question := "How many did you understand?" }

private
def next (k: Fin n) : Questionnaire :=
  if k.val == 0
    then .done "Is the problem you, or the talks..?"
    else .done "You are on fire today 🔥"

def howManyUnderstood (n: Nat) : Questionnaire :=
  .question (questionData n) next

import Workshop.Questionnaire

private
def toAnswer? (s: String) : Option Bool :=
  match s with
  | "yes" | "y" => some true
  | "no" | "n" => some false
  | _ => none

private
def questionData : QuestionData :=
  { answerType := Bool
    toAnswer? := toAnswer?
    question := "Is your boss in the room?" }

private
def next (b: Bool) : Questionnaire :=
  if b then .done "Act natural." else .done "Phew, that was close!"

def bossInRoom : Questionnaire :=
  .question questionData next

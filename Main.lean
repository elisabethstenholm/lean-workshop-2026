import Workshop.Questionnaire
import Example.ConferenceCheck

def getLine : IO String := do
  let stdin ← IO.getStdin
  let line ← stdin.getLine
  return line.trimAsciiEnd.toString

partial def runQuestion (questionData: QuestionData) : IO questionData.answerType := do
  let _ ← IO.println questionData.question
  let line ← getLine
  match questionData.toAnswer? line with
  | Option.some answer => return answer
  | Option.none => do
      let _ ← IO.println "Not a valid answer. Try again!"
      runQuestion questionData

def runQuestionnaire (q : Questionnaire) : IO String :=
  match q with
  | .done verdict => return verdict
  | .question questionData next => do
      let answer ← runQuestion questionData
      runQuestionnaire (next answer)

def main : IO Unit := do
  let verdict ← runQuestionnaire conferenceCheck
  IO.println verdict

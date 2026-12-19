import Workshop.Questionnaire
import Example.BossInRoom
import Example.HowManyTalks

private
inductive Reason where
  | learning
  | food
  | escapingWork
open Reason

private
def toReason? (s: String) : Option Reason :=
  match s with
  | "learning" | "for learning" => some learning
  | "food" | "for the food" => some food
  | "escape" | "escape work" | "to escape work" | "escaping work" => some escapingWork
  | _ => none

private
def questionData : QuestionData :=
  { answerType := Reason
    toAnswer? := toReason?
    question := "Why are you at the conference: for learning, for the food or to escape work?" }

private
def next (reason: Reason) : Questionnaire :=
  match reason with
  | learning => howManyTalks
  | food => .done "We are all really just here for the food 🍔"
  | escapingWork => bossInRoom

def conferenceCheck : Questionnaire :=
  .question questionData next

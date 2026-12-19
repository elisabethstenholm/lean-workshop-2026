import Workshop.Questionnaire
import Workshop.Path

def Zipper (q: Questionnaire) : Type 1 :=
  (subQ: Questionnaire) × PathTo (q := q) subQ × PathFrom subQ

def forward (z: Zipper q) : Zipper q :=
  match z with
  | ⟨subQ, pathTo, .empty⟩ => ⟨subQ, pathTo, .empty⟩
  | ⟨.question questionData next, pathTo, .prepend _ _ a pathFrom⟩ =>
    ⟨next a, .append questionData next a pathTo, pathFrom⟩

def backward (z: Zipper q) : Zipper q :=
  match z with
  | ⟨_, .empty, pathFrom⟩ => ⟨_, .empty, pathFrom⟩
  | ⟨_, .append questionData next a pathTo, pathFrom⟩ =>
    ⟨.question questionData next, pathTo, .prepend questionData next a pathFrom⟩

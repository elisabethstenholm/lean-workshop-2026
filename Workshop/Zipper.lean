import Workshop.Questionnaire
import Workshop.Path

def Zipper (q: Questionnaire α) : Type 1 :=
  (subQ: Questionnaire α) × PathTo (q := q) subQ × PathFrom subQ

def forward (z: Zipper q) : Zipper q :=
  match z with
  | ⟨subQ, pathTo, .empty⟩ => ⟨subQ, pathTo, .empty⟩
  | ⟨.question next, pathTo, .prepend _ a pathFrom⟩ =>
    ⟨next a, .append next a pathTo, pathFrom⟩

def backward (z: Zipper q) : Zipper q :=
  match z with
  | ⟨_, .empty, pathFrom⟩ => ⟨_, .empty, pathFrom⟩
  | ⟨_, .append next a pathTo, pathFrom⟩ =>
    ⟨.question next, pathTo, .prepend next a pathFrom⟩

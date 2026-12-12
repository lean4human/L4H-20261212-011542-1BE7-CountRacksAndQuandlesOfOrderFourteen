import Mathlib

def wishpool_target_prop : Prop :=
  let Point := Fin 14
  let Table := Point → Point → Point
  let isRack (op : Table) : Prop :=
    (∀ x, Function.Bijective (op x)) ∧
      ∀ x y z, op x (op y z) = op (op x y) (op x z)
  let isIdempotent (op : Table) : Prop := ∀ x, op x x = x
  let classes (property : Table → Prop) : Type :=
    Quot (fun a b : { op : Table // property op } =>
      ∃ e : Equiv.Perm Point, ∀ x y, e (a.val x y) = b.val (e x) (e y))
  let points := List.finRange 14
  let injectiveOnPoints (f : Point → Point) : Bool :=
    points.all (fun x =>
      points.all (fun y => if f x = f y then decide (x = y) else true))
  let rackTable (op : Table) : Bool :=
    points.all (fun x => injectiveOnPoints (op x)) &&
      points.all (fun x => points.all (fun y => points.all (fun z =>
        decide (op x (op y z) = op (op x y) (op x z)))))
  let idempotentTable (op : Table) : Bool :=
    points.all (fun x => decide (op x x = x))
  let fixedTable (f : Point → Point) (op : Table) : Bool :=
    points.all (fun x => points.all (fun y =>
      decide (f (op x y) = op (f x) (f y))))
  let permutations :=
    (Finset.univ : Finset (Point → Point)).filter (fun f => injectiveOnPoints f = true)
  let tables : Finset Table := Finset.univ
  let orbitCount (property : Table → Bool) : ℕ :=
    (permutations.sum (fun f =>
      (tables.filter (fun op => (property op && fixedTable f op) = true)).card)) /
      Nat.factorial 14
  Nat.card (classes isRack) = orbitCount rackTable ∧
    Nat.card (classes (fun op => isRack op ∧ isIdempotent op)) =
      orbitCount (fun op => rackTable op && idempotentTable op)

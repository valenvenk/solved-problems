import Frames
namespace HirschPrism

structure Plane where
  hor : Vec
  height : Int
  level : Int

def side (h : Plane) (p : Point) : Int :=
  dot h.hor p.vec + (if p.upper then h.height else -h.height) - h.level

/-- Integer affine plane for any five labels in order of decreasing height. -/
def choosePlane (a b c d e : Point) : Plane :=
  if a.upper == e.upper then
    ⟨⟨0,0,0,0⟩,1,if a.upper then 1 else -1⟩
  else
    let diff (p : Point) := sub p.vec (if p.upper then a.vec else e.vec)
    let n := normal (diff b) (diff c) (diff d)
    let u := dot n a.vec
    let l := dot n e.vec
    ⟨⟨2*n.x,2*n.y,2*n.z,2*n.w⟩,l-u,u+l⟩

def tightMask (p : Nat → Point) (n : Nat) (h : Plane) : Nat :=
  (List.range n).foldl (fun m j => if side h (p j) == 0 then m + 2^j else m) 0

/-- A checked plane either cuts through the hull or has the same on-plane labels
as a listed mask; in both cases it is proper. -/
def covers (p : Nat → Point) (n : Nat) (masks : List Nat) (xs : List Nat) : Bool :=
  match xs with
  | [a,b,c,d,e] =>
    let h := choosePlane (p a) (p b) (p c) (p d) (p e)
    [a,b,c,d,e].all (fun i => side h (p i) == 0) &&
    (let pos := (List.range n).any (fun i => decide (0 < side h (p i)))
     let neg := (List.range n).any (fun i => decide (side h (p i) < 0))
     (pos && neg || ((pos || neg) &&
       let m := tightMask p n h
       masks.contains m && (List.range n).all (fun j => m.testBit j == (side h (p j) == 0)))))
  | _ => false

/-- Enumerate fixed-size subsequences, checking each leaf independently. -/
def eachChoice (test : List Nat → Bool) : Nat → List Nat → List Nat → Bool
  | 0, _, revPrefix => test revPrefix.reverse
  | k+1, [], _ => true
  | k+1, x::xs, revPrefix =>
    eachChoice test k xs (x::revPrefix) && eachChoice test (k+1) xs revPrefix

end HirschPrism

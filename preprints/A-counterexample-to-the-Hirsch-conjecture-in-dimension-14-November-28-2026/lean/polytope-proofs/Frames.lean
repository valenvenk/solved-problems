namespace HirschPrism

structure Vec where
  x : Int
  y : Int
  z : Int
  w : Int
  deriving DecidableEq, Inhabited

def sub (a b : Vec) : Vec := ⟨a.x-b.x, a.y-b.y, a.z-b.z, a.w-b.w⟩

def dot (a b : Vec) : Int := a.x*b.x + a.y*b.y + a.z*b.z + a.w*b.w

/-- Signed maximal minors of the three horizontal differences. -/
def normal (a b c : Vec) : Vec :=
  let xy := b.x*c.y - b.y*c.x
  let xz := b.x*c.z - b.z*c.x
  let xw := b.x*c.w - b.w*c.x
  let yz := b.y*c.z - b.z*c.y
  let yw := b.y*c.w - b.w*c.y
  let zw := b.z*c.w - b.w*c.z
  ⟨a.y*zw-a.z*yw+a.w*yz, -(a.x*zw-a.z*xw+a.w*xz),
   a.x*yw-a.y*xw+a.w*xy, -(a.x*yz-a.y*xz+a.z*xy)⟩

structure Point where
  vec : Vec
  upper : Bool
  deriving Inhabited

abbrev Points := List Point

/-- Starting at bit 1, sample all points on the hyperplane with horizontal
normal n and a separate offset at each of the two heights. Reject immediately
as soon as any two samples are on opposite sides. -/
def scan (n : Vec) (high low : Int) : Points → Nat → Nat → Int → Option Nat
  | [], _, mask, side => if side == 0 then none else some mask
  | p :: ps, bit, mask, side =>
    let value := dot n p.vec - (if p.upper then high else low)
    if value == 0 then scan n high low ps (2*bit) (mask+bit) side
    else if side*value < 0 then none
    else scan n high low ps (2*bit) mask value

/-- Four independent differences in a horizontal base witness a base facet. -/
def heightMask (pts : Points) (b : Bool) : Nat :=
  (pts.zipIdx.filter (fun (p,_) => p.upper == b)).foldl (fun m (_,i) => m+2^i) 0

/-- Points are ordered upper base first. Five distinct points in one base
span its hyperplane precisely when their four differences have nonzero
determinant. In a mixed frame, take the first point of each height as its
origin; the remaining three horizontal differences determine the normal. -/
def frame (pts : Points) (a b c d e : Point) : Option Nat :=
  if a.upper == e.upper then
    if dot (normal (sub b.vec a.vec) (sub c.vec a.vec) (sub d.vec a.vec)) (sub e.vec a.vec) == 0 then
      none
    else some (heightMask pts a.upper)
  else
    let base := a.vec
    let low := e.vec
    let diff (p : Point) := sub p.vec (if p.upper then base else low)
    let n := normal (diff b) (diff c) (diff d)
    if n == ⟨0,0,0,0⟩ then none
    else scan n (dot n base) (dot n low) pts 1 0 0

def pairsAfter (xs : List α) (f : α → List α → List β) : List β :=
  match xs with
  | [] => []
  | x :: rest => f x rest ++ pairsAfter rest f

def insertMask (a : Nat) : List Nat → List Nat
  | [] => [a]
  | b :: bs => if a < b then a :: b :: bs else if a == b then b :: bs else b :: insertMask a bs

def sortedMasks (xs : List Nat) : List Nat := xs.foldr insertMask []

def byPair (pts : Points) (i j : Nat) : List Nat :=
  let rest := pts.drop (j+1)
  let a := pts[i]!
  let b := pts[j]!
  let values := pairsAfter rest fun c cs =>
    pairsAfter cs fun d ds => ds.filterMap fun e => frame pts a b c d e
  sortedMasks values

def rangeAfter (i n : Nat) : List Nat := List.range' (i+1) (n-(i+1))

/-- Every increasing pair of initial indices and all increasing triples in its tail. -/
def facets (pts : Points) : List Nat :=
  sortedMasks ((List.range pts.length).flatMap fun i =>
    (rangeAfter i pts.length).flatMap fun j => byPair pts i j)

end HirschPrism

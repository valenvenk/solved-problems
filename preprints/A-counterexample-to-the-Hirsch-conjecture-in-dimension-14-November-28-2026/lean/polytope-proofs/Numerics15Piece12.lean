import Numerics15Base
import Fast
import WordFile
open Columns Packed
namespace Numerics15
set_option maxRecDepth 10000
set_option maxHeartbeats 0
noncomputable def b576Words : Array Nat := word_file% "Words15/b576.bin"
noncomputable def b576 : Data 15 := ⟨fun k => b576Words[3+k.val]!, b576Words[0]!, b576Words[1]!, fun r => b576Words[18+r.val]!⟩
theorem b576OK : Valid A b576 := to_valid (wide := b576Words[2]!) (by decide) (by decide +kernel)
noncomputable def b577Words : Array Nat := word_file% "Words15/b577.bin"
noncomputable def b577 : Data 15 := ⟨fun k => b577Words[3+k.val]!, b577Words[0]!, b577Words[1]!, fun r => b577Words[18+r.val]!⟩
theorem b577OK : Valid A b577 := to_valid (wide := b577Words[2]!) (by decide) (by decide +kernel)
noncomputable def b578Words : Array Nat := word_file% "Words15/b578.bin"
noncomputable def b578 : Data 15 := ⟨fun k => b578Words[3+k.val]!, b578Words[0]!, b578Words[1]!, fun r => b578Words[18+r.val]!⟩
theorem b578OK : Valid A b578 := to_valid (wide := b578Words[2]!) (by decide) (by decide +kernel)
noncomputable def b579Words : Array Nat := word_file% "Words15/b579.bin"
noncomputable def b579 : Data 15 := ⟨fun k => b579Words[3+k.val]!, b579Words[0]!, b579Words[1]!, fun r => b579Words[18+r.val]!⟩
theorem b579OK : Valid A b579 := to_valid (wide := b579Words[2]!) (by decide) (by decide +kernel)
noncomputable def b580Words : Array Nat := word_file% "Words15/b580.bin"
noncomputable def b580 : Data 15 := ⟨fun k => b580Words[3+k.val]!, b580Words[0]!, b580Words[1]!, fun r => b580Words[18+r.val]!⟩
theorem b580OK : Valid A b580 := to_valid (wide := b580Words[2]!) (by decide) (by decide +kernel)
noncomputable def b581Words : Array Nat := word_file% "Words15/b581.bin"
noncomputable def b581 : Data 15 := ⟨fun k => b581Words[3+k.val]!, b581Words[0]!, b581Words[1]!, fun r => b581Words[18+r.val]!⟩
theorem b581OK : Valid A b581 := to_valid (wide := b581Words[2]!) (by decide) (by decide +kernel)
noncomputable def b582Words : Array Nat := word_file% "Words15/b582.bin"
noncomputable def b582 : Data 15 := ⟨fun k => b582Words[3+k.val]!, b582Words[0]!, b582Words[1]!, fun r => b582Words[18+r.val]!⟩
theorem b582OK : Valid A b582 := to_valid (wide := b582Words[2]!) (by decide) (by decide +kernel)
noncomputable def b583Words : Array Nat := word_file% "Words15/b583.bin"
noncomputable def b583 : Data 15 := ⟨fun k => b583Words[3+k.val]!, b583Words[0]!, b583Words[1]!, fun r => b583Words[18+r.val]!⟩
theorem b583OK : Valid A b583 := to_valid (wide := b583Words[2]!) (by decide) (by decide +kernel)
noncomputable def b584Words : Array Nat := word_file% "Words15/b584.bin"
noncomputable def b584 : Data 15 := ⟨fun k => b584Words[3+k.val]!, b584Words[0]!, b584Words[1]!, fun r => b584Words[18+r.val]!⟩
theorem b584OK : Valid A b584 := to_valid (wide := b584Words[2]!) (by decide) (by decide +kernel)
noncomputable def b585Words : Array Nat := word_file% "Words15/b585.bin"
noncomputable def b585 : Data 15 := ⟨fun k => b585Words[3+k.val]!, b585Words[0]!, b585Words[1]!, fun r => b585Words[18+r.val]!⟩
theorem b585OK : Valid A b585 := to_valid (wide := b585Words[2]!) (by decide) (by decide +kernel)
noncomputable def b586Words : Array Nat := word_file% "Words15/b586.bin"
noncomputable def b586 : Data 15 := ⟨fun k => b586Words[3+k.val]!, b586Words[0]!, b586Words[1]!, fun r => b586Words[18+r.val]!⟩
theorem b586OK : Valid A b586 := to_valid (wide := b586Words[2]!) (by decide) (by decide +kernel)
noncomputable def b587Words : Array Nat := word_file% "Words15/b587.bin"
noncomputable def b587 : Data 15 := ⟨fun k => b587Words[3+k.val]!, b587Words[0]!, b587Words[1]!, fun r => b587Words[18+r.val]!⟩
theorem b587OK : Valid A b587 := to_valid (wide := b587Words[2]!) (by decide) (by decide +kernel)
noncomputable def b588Words : Array Nat := word_file% "Words15/b588.bin"
noncomputable def b588 : Data 15 := ⟨fun k => b588Words[3+k.val]!, b588Words[0]!, b588Words[1]!, fun r => b588Words[18+r.val]!⟩
theorem b588OK : Valid A b588 := to_valid (wide := b588Words[2]!) (by decide) (by decide +kernel)
noncomputable def b589Words : Array Nat := word_file% "Words15/b589.bin"
noncomputable def b589 : Data 15 := ⟨fun k => b589Words[3+k.val]!, b589Words[0]!, b589Words[1]!, fun r => b589Words[18+r.val]!⟩
theorem b589OK : Valid A b589 := to_valid (wide := b589Words[2]!) (by decide) (by decide +kernel)
noncomputable def b590Words : Array Nat := word_file% "Words15/b590.bin"
noncomputable def b590 : Data 15 := ⟨fun k => b590Words[3+k.val]!, b590Words[0]!, b590Words[1]!, fun r => b590Words[18+r.val]!⟩
theorem b590OK : Valid A b590 := to_valid (wide := b590Words[2]!) (by decide) (by decide +kernel)
noncomputable def b591Words : Array Nat := word_file% "Words15/b591.bin"
noncomputable def b591 : Data 15 := ⟨fun k => b591Words[3+k.val]!, b591Words[0]!, b591Words[1]!, fun r => b591Words[18+r.val]!⟩
theorem b591OK : Valid A b591 := to_valid (wide := b591Words[2]!) (by decide) (by decide +kernel)
noncomputable def b592Words : Array Nat := word_file% "Words15/b592.bin"
noncomputable def b592 : Data 15 := ⟨fun k => b592Words[3+k.val]!, b592Words[0]!, b592Words[1]!, fun r => b592Words[18+r.val]!⟩
theorem b592OK : Valid A b592 := to_valid (wide := b592Words[2]!) (by decide) (by decide +kernel)
noncomputable def b593Words : Array Nat := word_file% "Words15/b593.bin"
noncomputable def b593 : Data 15 := ⟨fun k => b593Words[3+k.val]!, b593Words[0]!, b593Words[1]!, fun r => b593Words[18+r.val]!⟩
theorem b593OK : Valid A b593 := to_valid (wide := b593Words[2]!) (by decide) (by decide +kernel)
noncomputable def b594Words : Array Nat := word_file% "Words15/b594.bin"
noncomputable def b594 : Data 15 := ⟨fun k => b594Words[3+k.val]!, b594Words[0]!, b594Words[1]!, fun r => b594Words[18+r.val]!⟩
theorem b594OK : Valid A b594 := to_valid (wide := b594Words[2]!) (by decide) (by decide +kernel)
noncomputable def b595Words : Array Nat := word_file% "Words15/b595.bin"
noncomputable def b595 : Data 15 := ⟨fun k => b595Words[3+k.val]!, b595Words[0]!, b595Words[1]!, fun r => b595Words[18+r.val]!⟩
theorem b595OK : Valid A b595 := to_valid (wide := b595Words[2]!) (by decide) (by decide +kernel)
noncomputable def b596Words : Array Nat := word_file% "Words15/b596.bin"
noncomputable def b596 : Data 15 := ⟨fun k => b596Words[3+k.val]!, b596Words[0]!, b596Words[1]!, fun r => b596Words[18+r.val]!⟩
theorem b596OK : Valid A b596 := to_valid (wide := b596Words[2]!) (by decide) (by decide +kernel)
noncomputable def b597Words : Array Nat := word_file% "Words15/b597.bin"
noncomputable def b597 : Data 15 := ⟨fun k => b597Words[3+k.val]!, b597Words[0]!, b597Words[1]!, fun r => b597Words[18+r.val]!⟩
theorem b597OK : Valid A b597 := to_valid (wide := b597Words[2]!) (by decide) (by decide +kernel)
noncomputable def b598Words : Array Nat := word_file% "Words15/b598.bin"
noncomputable def b598 : Data 15 := ⟨fun k => b598Words[3+k.val]!, b598Words[0]!, b598Words[1]!, fun r => b598Words[18+r.val]!⟩
theorem b598OK : Valid A b598 := to_valid (wide := b598Words[2]!) (by decide) (by decide +kernel)
noncomputable def b599Words : Array Nat := word_file% "Words15/b599.bin"
noncomputable def b599 : Data 15 := ⟨fun k => b599Words[3+k.val]!, b599Words[0]!, b599Words[1]!, fun r => b599Words[18+r.val]!⟩
theorem b599OK : Valid A b599 := to_valid (wide := b599Words[2]!) (by decide) (by decide +kernel)
noncomputable def b600Words : Array Nat := word_file% "Words15/b600.bin"
noncomputable def b600 : Data 15 := ⟨fun k => b600Words[3+k.val]!, b600Words[0]!, b600Words[1]!, fun r => b600Words[18+r.val]!⟩
theorem b600OK : Valid A b600 := to_valid (wide := b600Words[2]!) (by decide) (by decide +kernel)
noncomputable def b601Words : Array Nat := word_file% "Words15/b601.bin"
noncomputable def b601 : Data 15 := ⟨fun k => b601Words[3+k.val]!, b601Words[0]!, b601Words[1]!, fun r => b601Words[18+r.val]!⟩
theorem b601OK : Valid A b601 := to_valid (wide := b601Words[2]!) (by decide) (by decide +kernel)
noncomputable def b602Words : Array Nat := word_file% "Words15/b602.bin"
noncomputable def b602 : Data 15 := ⟨fun k => b602Words[3+k.val]!, b602Words[0]!, b602Words[1]!, fun r => b602Words[18+r.val]!⟩
theorem b602OK : Valid A b602 := to_valid (wide := b602Words[2]!) (by decide) (by decide +kernel)
noncomputable def b603Words : Array Nat := word_file% "Words15/b603.bin"
noncomputable def b603 : Data 15 := ⟨fun k => b603Words[3+k.val]!, b603Words[0]!, b603Words[1]!, fun r => b603Words[18+r.val]!⟩
theorem b603OK : Valid A b603 := to_valid (wide := b603Words[2]!) (by decide) (by decide +kernel)
noncomputable def b604Words : Array Nat := word_file% "Words15/b604.bin"
noncomputable def b604 : Data 15 := ⟨fun k => b604Words[3+k.val]!, b604Words[0]!, b604Words[1]!, fun r => b604Words[18+r.val]!⟩
theorem b604OK : Valid A b604 := to_valid (wide := b604Words[2]!) (by decide) (by decide +kernel)
noncomputable def b605Words : Array Nat := word_file% "Words15/b605.bin"
noncomputable def b605 : Data 15 := ⟨fun k => b605Words[3+k.val]!, b605Words[0]!, b605Words[1]!, fun r => b605Words[18+r.val]!⟩
theorem b605OK : Valid A b605 := to_valid (wide := b605Words[2]!) (by decide) (by decide +kernel)
noncomputable def b606Words : Array Nat := word_file% "Words15/b606.bin"
noncomputable def b606 : Data 15 := ⟨fun k => b606Words[3+k.val]!, b606Words[0]!, b606Words[1]!, fun r => b606Words[18+r.val]!⟩
theorem b606OK : Valid A b606 := to_valid (wide := b606Words[2]!) (by decide) (by decide +kernel)
noncomputable def b607Words : Array Nat := word_file% "Words15/b607.bin"
noncomputable def b607 : Data 15 := ⟨fun k => b607Words[3+k.val]!, b607Words[0]!, b607Words[1]!, fun r => b607Words[18+r.val]!⟩
theorem b607OK : Valid A b607 := to_valid (wide := b607Words[2]!) (by decide) (by decide +kernel)
noncomputable def b608Words : Array Nat := word_file% "Words15/b608.bin"
noncomputable def b608 : Data 15 := ⟨fun k => b608Words[3+k.val]!, b608Words[0]!, b608Words[1]!, fun r => b608Words[18+r.val]!⟩
theorem b608OK : Valid A b608 := to_valid (wide := b608Words[2]!) (by decide) (by decide +kernel)
noncomputable def b609Words : Array Nat := word_file% "Words15/b609.bin"
noncomputable def b609 : Data 15 := ⟨fun k => b609Words[3+k.val]!, b609Words[0]!, b609Words[1]!, fun r => b609Words[18+r.val]!⟩
theorem b609OK : Valid A b609 := to_valid (wide := b609Words[2]!) (by decide) (by decide +kernel)
noncomputable def b610Words : Array Nat := word_file% "Words15/b610.bin"
noncomputable def b610 : Data 15 := ⟨fun k => b610Words[3+k.val]!, b610Words[0]!, b610Words[1]!, fun r => b610Words[18+r.val]!⟩
theorem b610OK : Valid A b610 := to_valid (wide := b610Words[2]!) (by decide) (by decide +kernel)
noncomputable def b611Words : Array Nat := word_file% "Words15/b611.bin"
noncomputable def b611 : Data 15 := ⟨fun k => b611Words[3+k.val]!, b611Words[0]!, b611Words[1]!, fun r => b611Words[18+r.val]!⟩
theorem b611OK : Valid A b611 := to_valid (wide := b611Words[2]!) (by decide) (by decide +kernel)
noncomputable def b612Words : Array Nat := word_file% "Words15/b612.bin"
noncomputable def b612 : Data 15 := ⟨fun k => b612Words[3+k.val]!, b612Words[0]!, b612Words[1]!, fun r => b612Words[18+r.val]!⟩
theorem b612OK : Valid A b612 := to_valid (wide := b612Words[2]!) (by decide) (by decide +kernel)
noncomputable def b613Words : Array Nat := word_file% "Words15/b613.bin"
noncomputable def b613 : Data 15 := ⟨fun k => b613Words[3+k.val]!, b613Words[0]!, b613Words[1]!, fun r => b613Words[18+r.val]!⟩
theorem b613OK : Valid A b613 := to_valid (wide := b613Words[2]!) (by decide) (by decide +kernel)
noncomputable def b614Words : Array Nat := word_file% "Words15/b614.bin"
noncomputable def b614 : Data 15 := ⟨fun k => b614Words[3+k.val]!, b614Words[0]!, b614Words[1]!, fun r => b614Words[18+r.val]!⟩
theorem b614OK : Valid A b614 := to_valid (wide := b614Words[2]!) (by decide) (by decide +kernel)
noncomputable def b615Words : Array Nat := word_file% "Words15/b615.bin"
noncomputable def b615 : Data 15 := ⟨fun k => b615Words[3+k.val]!, b615Words[0]!, b615Words[1]!, fun r => b615Words[18+r.val]!⟩
theorem b615OK : Valid A b615 := to_valid (wide := b615Words[2]!) (by decide) (by decide +kernel)
noncomputable def b616Words : Array Nat := word_file% "Words15/b616.bin"
noncomputable def b616 : Data 15 := ⟨fun k => b616Words[3+k.val]!, b616Words[0]!, b616Words[1]!, fun r => b616Words[18+r.val]!⟩
theorem b616OK : Valid A b616 := to_valid (wide := b616Words[2]!) (by decide) (by decide +kernel)
noncomputable def b617Words : Array Nat := word_file% "Words15/b617.bin"
noncomputable def b617 : Data 15 := ⟨fun k => b617Words[3+k.val]!, b617Words[0]!, b617Words[1]!, fun r => b617Words[18+r.val]!⟩
theorem b617OK : Valid A b617 := to_valid (wide := b617Words[2]!) (by decide) (by decide +kernel)
noncomputable def b618Words : Array Nat := word_file% "Words15/b618.bin"
noncomputable def b618 : Data 15 := ⟨fun k => b618Words[3+k.val]!, b618Words[0]!, b618Words[1]!, fun r => b618Words[18+r.val]!⟩
theorem b618OK : Valid A b618 := to_valid (wide := b618Words[2]!) (by decide) (by decide +kernel)
noncomputable def b619Words : Array Nat := word_file% "Words15/b619.bin"
noncomputable def b619 : Data 15 := ⟨fun k => b619Words[3+k.val]!, b619Words[0]!, b619Words[1]!, fun r => b619Words[18+r.val]!⟩
theorem b619OK : Valid A b619 := to_valid (wide := b619Words[2]!) (by decide) (by decide +kernel)
noncomputable def b620Words : Array Nat := word_file% "Words15/b620.bin"
noncomputable def b620 : Data 15 := ⟨fun k => b620Words[3+k.val]!, b620Words[0]!, b620Words[1]!, fun r => b620Words[18+r.val]!⟩
theorem b620OK : Valid A b620 := to_valid (wide := b620Words[2]!) (by decide) (by decide +kernel)
noncomputable def b621Words : Array Nat := word_file% "Words15/b621.bin"
noncomputable def b621 : Data 15 := ⟨fun k => b621Words[3+k.val]!, b621Words[0]!, b621Words[1]!, fun r => b621Words[18+r.val]!⟩
theorem b621OK : Valid A b621 := to_valid (wide := b621Words[2]!) (by decide) (by decide +kernel)
noncomputable def b622Words : Array Nat := word_file% "Words15/b622.bin"
noncomputable def b622 : Data 15 := ⟨fun k => b622Words[3+k.val]!, b622Words[0]!, b622Words[1]!, fun r => b622Words[18+r.val]!⟩
theorem b622OK : Valid A b622 := to_valid (wide := b622Words[2]!) (by decide) (by decide +kernel)
noncomputable def b623Words : Array Nat := word_file% "Words15/b623.bin"
noncomputable def b623 : Data 15 := ⟨fun k => b623Words[3+k.val]!, b623Words[0]!, b623Words[1]!, fun r => b623Words[18+r.val]!⟩
theorem b623OK : Valid A b623 := to_valid (wide := b623Words[2]!) (by decide) (by decide +kernel)
noncomputable def piece12 (i : Nat) : {b : Data 15 // Valid A b} := (if i < 600 then (if i < 588 then (if i < 582 then (if i < 579 then (if i < 577 then ⟨b576,b576OK⟩ else (if i < 578 then ⟨b577,b577OK⟩ else ⟨b578,b578OK⟩)) else (if i < 580 then ⟨b579,b579OK⟩ else (if i < 581 then ⟨b580,b580OK⟩ else ⟨b581,b581OK⟩))) else (if i < 585 then (if i < 583 then ⟨b582,b582OK⟩ else (if i < 584 then ⟨b583,b583OK⟩ else ⟨b584,b584OK⟩)) else (if i < 586 then ⟨b585,b585OK⟩ else (if i < 587 then ⟨b586,b586OK⟩ else ⟨b587,b587OK⟩)))) else (if i < 594 then (if i < 591 then (if i < 589 then ⟨b588,b588OK⟩ else (if i < 590 then ⟨b589,b589OK⟩ else ⟨b590,b590OK⟩)) else (if i < 592 then ⟨b591,b591OK⟩ else (if i < 593 then ⟨b592,b592OK⟩ else ⟨b593,b593OK⟩))) else (if i < 597 then (if i < 595 then ⟨b594,b594OK⟩ else (if i < 596 then ⟨b595,b595OK⟩ else ⟨b596,b596OK⟩)) else (if i < 598 then ⟨b597,b597OK⟩ else (if i < 599 then ⟨b598,b598OK⟩ else ⟨b599,b599OK⟩))))) else (if i < 612 then (if i < 606 then (if i < 603 then (if i < 601 then ⟨b600,b600OK⟩ else (if i < 602 then ⟨b601,b601OK⟩ else ⟨b602,b602OK⟩)) else (if i < 604 then ⟨b603,b603OK⟩ else (if i < 605 then ⟨b604,b604OK⟩ else ⟨b605,b605OK⟩))) else (if i < 609 then (if i < 607 then ⟨b606,b606OK⟩ else (if i < 608 then ⟨b607,b607OK⟩ else ⟨b608,b608OK⟩)) else (if i < 610 then ⟨b609,b609OK⟩ else (if i < 611 then ⟨b610,b610OK⟩ else ⟨b611,b611OK⟩)))) else (if i < 618 then (if i < 615 then (if i < 613 then ⟨b612,b612OK⟩ else (if i < 614 then ⟨b613,b613OK⟩ else ⟨b614,b614OK⟩)) else (if i < 616 then ⟨b615,b615OK⟩ else (if i < 617 then ⟨b616,b616OK⟩ else ⟨b617,b617OK⟩))) else (if i < 621 then (if i < 619 then ⟨b618,b618OK⟩ else (if i < 620 then ⟨b619,b619OK⟩ else ⟨b620,b620OK⟩)) else (if i < 622 then ⟨b621,b621OK⟩ else (if i < 623 then ⟨b622,b622OK⟩ else ⟨b623,b623OK⟩))))))
end Numerics15

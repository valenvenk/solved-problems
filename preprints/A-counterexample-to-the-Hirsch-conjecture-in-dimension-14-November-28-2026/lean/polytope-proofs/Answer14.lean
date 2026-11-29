import PackedGraph14Part0
import PackedGraph14Part1
import PackedGraph14Part2
import PackedGraph14Part3
import PackedGraph14Part4
import PackedGraph14Part5
import PackedGraph14Part6
import PackedGraph14Part7
import PackedGraph14Part8
import PackedGraph14Part9
import PackedGraph14Part10
import PackedGraph14Part11
import PackedGraph14Part12
import PackedGraph14Part13
import Combine14
namespace Answer14
open Inc Landmark PackedGraph14
theorem all_checked : Block (packedOK Compressed14.atV Data14.table z pairs) 0 27968 := (append (append (append r0_2048 (append r2048_2048 r4096_2048)) (append r6144_2048 (append r8192_2048 r10240_2048))) (append (append r12288_2048 (append r14336_2048 r16384_2048)) (append (append r18432_2048 r20480_2048) (append r22528_2048 (append r24576_2048 r26624_1344)))))
theorem original_checks (v : Nat) (hv : v<Data14.table.N) : coreOK Data14.table z v = true ∧ coverOK z pairs v = true := by
  apply unpack_ok (f := Compressed14.atV) _ _ _ hv
  · intro u hu; simpa only [Nat.zero_add] using all_checked u hu
  · exact fun u hu i hi => (Full14.facts u hu).dest_lt i hi
theorem core (v : Nat) (hv : v<Data14.table.N) : coreOK Data14.table z v = true := (original_checks v hv).1
theorem covered (v : Nat) (hv : v<Data14.table.N) : coverOK z pairs v = true := (original_checks v hv).2
#print axioms core
#print axioms covered
end Answer14

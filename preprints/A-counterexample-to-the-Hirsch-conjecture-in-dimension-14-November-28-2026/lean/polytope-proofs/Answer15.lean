import PackedGraph15Part0
import PackedGraph15Part1
import PackedGraph15Part2
import PackedGraph15Part3
import PackedGraph15Part4
import PackedGraph15Part5
import PackedGraph15Part6
import PackedGraph15Part7
import PackedGraph15Part8
import PackedGraph15Part9
import PackedGraph15Part10
import PackedGraph15Part11
import PackedGraph15Part12
import PackedGraph15Part13
import PackedGraph15Part14
import PackedGraph15Part15
import PackedGraph15Part16
import PackedGraph15Part17
import PackedGraph15Part18
import PackedGraph15Part19
import PackedGraph15Part20
import PackedGraph15Part21
import PackedGraph15Part22
import PackedGraph15Part23
import Combine15
namespace Answer15
open Inc Landmark PackedGraph15
theorem all_checked : Block (packedOK Compressed15.atV Data15.table z pairs) 0 49056 := (append (append (append (append r0_2048 r2048_2048) (append r4096_2048 (append r6144_2048 r8192_2048))) (append (append r10240_2048 (append r12288_2048 r14336_2048)) (append r16384_2048 (append r18432_2048 r20480_2048)))) (append (append (append r22528_2048 (append r24576_2048 r26624_2048)) (append r28672_2048 (append r30720_2048 r32768_2048))) (append (append r34816_2048 (append r36864_2048 r38912_2048)) (append r40960_2048 (append r43008_2048 (append r45056_2048 r47104_1952))))))
theorem original_checks (v : Nat) (hv : v<Data15.table.N) : coreOK Data15.table z v = true ∧ coverOK z pairs v = true := by
  apply unpack_ok (f := Compressed15.atV) _ _ _ hv
  · intro u hu; simpa only [Nat.zero_add] using all_checked u hu
  · exact fun u hu i hi => (Full15.facts u hu).dest_lt i hi
theorem core (v : Nat) (hv : v<Data15.table.N) : coreOK Data15.table z v = true := (original_checks v hv).1
theorem covered (v : Nat) (hv : v<Data15.table.N) : coverOK z pairs v = true := (original_checks v hv).2
#print axioms core
#print axioms covered
end Answer15

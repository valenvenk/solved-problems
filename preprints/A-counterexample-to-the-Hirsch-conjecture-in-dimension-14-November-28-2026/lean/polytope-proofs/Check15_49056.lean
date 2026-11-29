import Fast15Part0
import Fast15Part1
import Fast15Part2
import Fast15Part3
import Fast15Part4
import Fast15Part5
import Fast15Part6
import Fast15Part7
open Inc Data15
namespace D15Inc
theorem b0_49056 : Block table.ok 0 49056 :=
  Fast15.block (append (append (append (append (append (append (append Part0.b0_6144 Part1.b6144_6144) Part2.b12288_6144) Part3.b18432_6144) Part4.b24576_6144) Part5.b30720_6144) Part6.b36864_6144) Part7.b43008_6048)
#print axioms b0_49056
end D15Inc

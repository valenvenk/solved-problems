import Answer15Data
import Compressed15
import CompressedCheck
namespace PackedGraph15
open Inc Landmark Answer15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r40960_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 40960 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r41024_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 41024 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r40960_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 40960 128 := append r40960_64 r41024_64
theorem r41088_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 41088 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r41152_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 41152 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r41088_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 41088 128 := append r41088_64 r41152_64
theorem r40960_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 40960 256 := append r40960_128 r41088_128
theorem r41216_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 41216 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r41280_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 41280 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r41216_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 41216 128 := append r41216_64 r41280_64
theorem r41344_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 41344 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r41408_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 41408 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r41344_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 41344 128 := append r41344_64 r41408_64
theorem r41216_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 41216 256 := append r41216_128 r41344_128
theorem r40960_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 40960 512 := append r40960_256 r41216_256
theorem r41472_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 41472 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r41536_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 41536 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r41472_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 41472 128 := append r41472_64 r41536_64
theorem r41600_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 41600 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r41664_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 41664 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r41600_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 41600 128 := append r41600_64 r41664_64
theorem r41472_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 41472 256 := append r41472_128 r41600_128
theorem r41728_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 41728 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r41792_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 41792 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r41728_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 41728 128 := append r41728_64 r41792_64
theorem r41856_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 41856 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r41920_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 41920 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r41856_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 41856 128 := append r41856_64 r41920_64
theorem r41728_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 41728 256 := append r41728_128 r41856_128
theorem r41472_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 41472 512 := append r41472_256 r41728_256
theorem r40960_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 40960 1024 := append r40960_512 r41472_512
theorem r41984_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 41984 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r42048_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 42048 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r41984_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 41984 128 := append r41984_64 r42048_64
theorem r42112_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 42112 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r42176_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 42176 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r42112_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 42112 128 := append r42112_64 r42176_64
theorem r41984_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 41984 256 := append r41984_128 r42112_128
theorem r42240_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 42240 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r42304_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 42304 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r42240_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 42240 128 := append r42240_64 r42304_64
theorem r42368_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 42368 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r42432_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 42432 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r42368_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 42368 128 := append r42368_64 r42432_64
theorem r42240_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 42240 256 := append r42240_128 r42368_128
theorem r41984_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 41984 512 := append r41984_256 r42240_256
theorem r42496_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 42496 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r42560_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 42560 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r42496_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 42496 128 := append r42496_64 r42560_64
theorem r42624_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 42624 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r42688_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 42688 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r42624_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 42624 128 := append r42624_64 r42688_64
theorem r42496_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 42496 256 := append r42496_128 r42624_128
theorem r42752_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 42752 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r42816_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 42816 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r42752_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 42752 128 := append r42752_64 r42816_64
theorem r42880_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 42880 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r42944_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 42944 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r42880_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 42880 128 := append r42880_64 r42944_64
theorem r42752_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 42752 256 := append r42752_128 r42880_128
theorem r42496_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 42496 512 := append r42496_256 r42752_256
theorem r41984_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 41984 1024 := append r41984_512 r42496_512
theorem r40960_2048 : Block (packedOK Compressed15.atV Data15.table z pairs) 40960 2048 := append r40960_1024 r41984_1024
end PackedGraph15

import Answer15Data
import Compressed15
import CompressedCheck
namespace PackedGraph15
open Inc Landmark Answer15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r12288_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 12288 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r12352_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 12352 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r12288_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 12288 128 := append r12288_64 r12352_64
theorem r12416_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 12416 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r12480_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 12480 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r12416_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 12416 128 := append r12416_64 r12480_64
theorem r12288_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 12288 256 := append r12288_128 r12416_128
theorem r12544_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 12544 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r12608_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 12608 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r12544_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 12544 128 := append r12544_64 r12608_64
theorem r12672_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 12672 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r12736_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 12736 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r12672_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 12672 128 := append r12672_64 r12736_64
theorem r12544_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 12544 256 := append r12544_128 r12672_128
theorem r12288_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 12288 512 := append r12288_256 r12544_256
theorem r12800_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 12800 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r12864_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 12864 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r12800_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 12800 128 := append r12800_64 r12864_64
theorem r12928_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 12928 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r12992_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 12992 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r12928_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 12928 128 := append r12928_64 r12992_64
theorem r12800_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 12800 256 := append r12800_128 r12928_128
theorem r13056_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 13056 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r13120_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 13120 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r13056_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 13056 128 := append r13056_64 r13120_64
theorem r13184_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 13184 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r13248_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 13248 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r13184_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 13184 128 := append r13184_64 r13248_64
theorem r13056_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 13056 256 := append r13056_128 r13184_128
theorem r12800_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 12800 512 := append r12800_256 r13056_256
theorem r12288_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 12288 1024 := append r12288_512 r12800_512
theorem r13312_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 13312 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r13376_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 13376 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r13312_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 13312 128 := append r13312_64 r13376_64
theorem r13440_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 13440 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r13504_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 13504 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r13440_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 13440 128 := append r13440_64 r13504_64
theorem r13312_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 13312 256 := append r13312_128 r13440_128
theorem r13568_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 13568 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r13632_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 13632 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r13568_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 13568 128 := append r13568_64 r13632_64
theorem r13696_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 13696 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r13760_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 13760 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r13696_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 13696 128 := append r13696_64 r13760_64
theorem r13568_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 13568 256 := append r13568_128 r13696_128
theorem r13312_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 13312 512 := append r13312_256 r13568_256
theorem r13824_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 13824 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r13888_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 13888 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r13824_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 13824 128 := append r13824_64 r13888_64
theorem r13952_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 13952 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r14016_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 14016 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r13952_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 13952 128 := append r13952_64 r14016_64
theorem r13824_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 13824 256 := append r13824_128 r13952_128
theorem r14080_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 14080 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r14144_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 14144 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r14080_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 14080 128 := append r14080_64 r14144_64
theorem r14208_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 14208 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r14272_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 14272 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r14208_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 14208 128 := append r14208_64 r14272_64
theorem r14080_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 14080 256 := append r14080_128 r14208_128
theorem r13824_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 13824 512 := append r13824_256 r14080_256
theorem r13312_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 13312 1024 := append r13312_512 r13824_512
theorem r12288_2048 : Block (packedOK Compressed15.atV Data15.table z pairs) 12288 2048 := append r12288_1024 r13312_1024
end PackedGraph15

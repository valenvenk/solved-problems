import Answer15Data
import Compressed15
import CompressedCheck
namespace PackedGraph15
open Inc Landmark Answer15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r2048_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 2048 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r2112_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 2112 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r2048_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 2048 128 := append r2048_64 r2112_64
theorem r2176_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 2176 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r2240_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 2240 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r2176_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 2176 128 := append r2176_64 r2240_64
theorem r2048_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 2048 256 := append r2048_128 r2176_128
theorem r2304_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 2304 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r2368_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 2368 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r2304_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 2304 128 := append r2304_64 r2368_64
theorem r2432_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 2432 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r2496_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 2496 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r2432_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 2432 128 := append r2432_64 r2496_64
theorem r2304_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 2304 256 := append r2304_128 r2432_128
theorem r2048_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 2048 512 := append r2048_256 r2304_256
theorem r2560_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 2560 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r2624_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 2624 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r2560_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 2560 128 := append r2560_64 r2624_64
theorem r2688_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 2688 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r2752_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 2752 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r2688_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 2688 128 := append r2688_64 r2752_64
theorem r2560_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 2560 256 := append r2560_128 r2688_128
theorem r2816_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 2816 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r2880_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 2880 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r2816_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 2816 128 := append r2816_64 r2880_64
theorem r2944_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 2944 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r3008_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 3008 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r2944_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 2944 128 := append r2944_64 r3008_64
theorem r2816_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 2816 256 := append r2816_128 r2944_128
theorem r2560_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 2560 512 := append r2560_256 r2816_256
theorem r2048_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 2048 1024 := append r2048_512 r2560_512
theorem r3072_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 3072 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r3136_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 3136 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r3072_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 3072 128 := append r3072_64 r3136_64
theorem r3200_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 3200 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r3264_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 3264 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r3200_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 3200 128 := append r3200_64 r3264_64
theorem r3072_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 3072 256 := append r3072_128 r3200_128
theorem r3328_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 3328 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r3392_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 3392 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r3328_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 3328 128 := append r3328_64 r3392_64
theorem r3456_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 3456 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r3520_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 3520 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r3456_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 3456 128 := append r3456_64 r3520_64
theorem r3328_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 3328 256 := append r3328_128 r3456_128
theorem r3072_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 3072 512 := append r3072_256 r3328_256
theorem r3584_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 3584 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r3648_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 3648 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r3584_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 3584 128 := append r3584_64 r3648_64
theorem r3712_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 3712 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r3776_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 3776 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r3712_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 3712 128 := append r3712_64 r3776_64
theorem r3584_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 3584 256 := append r3584_128 r3712_128
theorem r3840_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 3840 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r3904_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 3904 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r3840_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 3840 128 := append r3840_64 r3904_64
theorem r3968_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 3968 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r4032_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 4032 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r3968_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 3968 128 := append r3968_64 r4032_64
theorem r3840_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 3840 256 := append r3840_128 r3968_128
theorem r3584_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 3584 512 := append r3584_256 r3840_256
theorem r3072_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 3072 1024 := append r3072_512 r3584_512
theorem r2048_2048 : Block (packedOK Compressed15.atV Data15.table z pairs) 2048 2048 := append r2048_1024 r3072_1024
end PackedGraph15

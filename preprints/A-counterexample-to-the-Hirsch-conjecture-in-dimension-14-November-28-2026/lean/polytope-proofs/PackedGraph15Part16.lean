import Answer15Data
import Compressed15
import CompressedCheck
namespace PackedGraph15
open Inc Landmark Answer15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r32768_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 32768 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r32832_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 32832 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r32768_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 32768 128 := append r32768_64 r32832_64
theorem r32896_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 32896 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r32960_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 32960 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r32896_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 32896 128 := append r32896_64 r32960_64
theorem r32768_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 32768 256 := append r32768_128 r32896_128
theorem r33024_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 33024 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r33088_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 33088 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r33024_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 33024 128 := append r33024_64 r33088_64
theorem r33152_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 33152 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r33216_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 33216 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r33152_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 33152 128 := append r33152_64 r33216_64
theorem r33024_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 33024 256 := append r33024_128 r33152_128
theorem r32768_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 32768 512 := append r32768_256 r33024_256
theorem r33280_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 33280 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r33344_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 33344 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r33280_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 33280 128 := append r33280_64 r33344_64
theorem r33408_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 33408 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r33472_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 33472 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r33408_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 33408 128 := append r33408_64 r33472_64
theorem r33280_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 33280 256 := append r33280_128 r33408_128
theorem r33536_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 33536 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r33600_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 33600 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r33536_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 33536 128 := append r33536_64 r33600_64
theorem r33664_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 33664 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r33728_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 33728 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r33664_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 33664 128 := append r33664_64 r33728_64
theorem r33536_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 33536 256 := append r33536_128 r33664_128
theorem r33280_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 33280 512 := append r33280_256 r33536_256
theorem r32768_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 32768 1024 := append r32768_512 r33280_512
theorem r33792_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 33792 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r33856_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 33856 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r33792_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 33792 128 := append r33792_64 r33856_64
theorem r33920_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 33920 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r33984_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 33984 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r33920_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 33920 128 := append r33920_64 r33984_64
theorem r33792_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 33792 256 := append r33792_128 r33920_128
theorem r34048_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 34048 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r34112_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 34112 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r34048_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 34048 128 := append r34048_64 r34112_64
theorem r34176_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 34176 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r34240_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 34240 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r34176_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 34176 128 := append r34176_64 r34240_64
theorem r34048_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 34048 256 := append r34048_128 r34176_128
theorem r33792_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 33792 512 := append r33792_256 r34048_256
theorem r34304_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 34304 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r34368_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 34368 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r34304_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 34304 128 := append r34304_64 r34368_64
theorem r34432_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 34432 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r34496_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 34496 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r34432_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 34432 128 := append r34432_64 r34496_64
theorem r34304_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 34304 256 := append r34304_128 r34432_128
theorem r34560_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 34560 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r34624_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 34624 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r34560_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 34560 128 := append r34560_64 r34624_64
theorem r34688_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 34688 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r34752_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 34752 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r34688_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 34688 128 := append r34688_64 r34752_64
theorem r34560_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 34560 256 := append r34560_128 r34688_128
theorem r34304_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 34304 512 := append r34304_256 r34560_256
theorem r33792_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 33792 1024 := append r33792_512 r34304_512
theorem r32768_2048 : Block (packedOK Compressed15.atV Data15.table z pairs) 32768 2048 := append r32768_1024 r33792_1024
end PackedGraph15

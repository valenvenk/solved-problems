import Answer14Data
import Compressed14
import CompressedCheck
namespace PackedGraph14
open Inc Landmark Answer14
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r16384_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 16384 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r16448_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 16448 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r16384_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 16384 128 := append r16384_64 r16448_64
theorem r16512_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 16512 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r16576_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 16576 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r16512_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 16512 128 := append r16512_64 r16576_64
theorem r16384_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 16384 256 := append r16384_128 r16512_128
theorem r16640_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 16640 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r16704_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 16704 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r16640_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 16640 128 := append r16640_64 r16704_64
theorem r16768_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 16768 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r16832_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 16832 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r16768_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 16768 128 := append r16768_64 r16832_64
theorem r16640_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 16640 256 := append r16640_128 r16768_128
theorem r16384_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 16384 512 := append r16384_256 r16640_256
theorem r16896_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 16896 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r16960_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 16960 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r16896_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 16896 128 := append r16896_64 r16960_64
theorem r17024_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 17024 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r17088_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 17088 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r17024_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 17024 128 := append r17024_64 r17088_64
theorem r16896_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 16896 256 := append r16896_128 r17024_128
theorem r17152_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 17152 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r17216_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 17216 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r17152_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 17152 128 := append r17152_64 r17216_64
theorem r17280_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 17280 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r17344_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 17344 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r17280_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 17280 128 := append r17280_64 r17344_64
theorem r17152_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 17152 256 := append r17152_128 r17280_128
theorem r16896_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 16896 512 := append r16896_256 r17152_256
theorem r16384_1024 : Block (packedOK Compressed14.atV Data14.table z pairs) 16384 1024 := append r16384_512 r16896_512
theorem r17408_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 17408 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r17472_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 17472 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r17408_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 17408 128 := append r17408_64 r17472_64
theorem r17536_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 17536 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r17600_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 17600 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r17536_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 17536 128 := append r17536_64 r17600_64
theorem r17408_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 17408 256 := append r17408_128 r17536_128
theorem r17664_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 17664 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r17728_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 17728 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r17664_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 17664 128 := append r17664_64 r17728_64
theorem r17792_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 17792 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r17856_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 17856 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r17792_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 17792 128 := append r17792_64 r17856_64
theorem r17664_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 17664 256 := append r17664_128 r17792_128
theorem r17408_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 17408 512 := append r17408_256 r17664_256
theorem r17920_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 17920 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r17984_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 17984 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r17920_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 17920 128 := append r17920_64 r17984_64
theorem r18048_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 18048 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r18112_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 18112 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r18048_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 18048 128 := append r18048_64 r18112_64
theorem r17920_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 17920 256 := append r17920_128 r18048_128
theorem r18176_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 18176 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r18240_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 18240 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r18176_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 18176 128 := append r18176_64 r18240_64
theorem r18304_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 18304 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r18368_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 18368 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r18304_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 18304 128 := append r18304_64 r18368_64
theorem r18176_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 18176 256 := append r18176_128 r18304_128
theorem r17920_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 17920 512 := append r17920_256 r18176_256
theorem r17408_1024 : Block (packedOK Compressed14.atV Data14.table z pairs) 17408 1024 := append r17408_512 r17920_512
theorem r16384_2048 : Block (packedOK Compressed14.atV Data14.table z pairs) 16384 2048 := append r16384_1024 r17408_1024
end PackedGraph14

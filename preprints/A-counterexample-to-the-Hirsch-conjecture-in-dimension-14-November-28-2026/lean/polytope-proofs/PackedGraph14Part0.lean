import Answer14Data
import Compressed14
import CompressedCheck
namespace PackedGraph14
open Inc Landmark Answer14
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r0_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 0 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r64_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 64 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r0_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 0 128 := append r0_64 r64_64
theorem r128_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 128 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r192_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 192 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r128_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 128 128 := append r128_64 r192_64
theorem r0_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 0 256 := append r0_128 r128_128
theorem r256_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 256 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r320_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 320 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r256_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 256 128 := append r256_64 r320_64
theorem r384_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 384 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r448_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 448 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r384_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 384 128 := append r384_64 r448_64
theorem r256_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 256 256 := append r256_128 r384_128
theorem r0_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 0 512 := append r0_256 r256_256
theorem r512_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 512 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r576_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 576 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r512_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 512 128 := append r512_64 r576_64
theorem r640_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 640 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r704_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 704 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r640_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 640 128 := append r640_64 r704_64
theorem r512_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 512 256 := append r512_128 r640_128
theorem r768_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 768 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r832_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 832 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r768_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 768 128 := append r768_64 r832_64
theorem r896_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 896 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r960_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 960 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r896_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 896 128 := append r896_64 r960_64
theorem r768_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 768 256 := append r768_128 r896_128
theorem r512_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 512 512 := append r512_256 r768_256
theorem r0_1024 : Block (packedOK Compressed14.atV Data14.table z pairs) 0 1024 := append r0_512 r512_512
theorem r1024_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 1024 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r1088_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 1088 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r1024_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 1024 128 := append r1024_64 r1088_64
theorem r1152_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 1152 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r1216_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 1216 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r1152_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 1152 128 := append r1152_64 r1216_64
theorem r1024_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 1024 256 := append r1024_128 r1152_128
theorem r1280_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 1280 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r1344_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 1344 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r1280_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 1280 128 := append r1280_64 r1344_64
theorem r1408_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 1408 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r1472_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 1472 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r1408_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 1408 128 := append r1408_64 r1472_64
theorem r1280_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 1280 256 := append r1280_128 r1408_128
theorem r1024_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 1024 512 := append r1024_256 r1280_256
theorem r1536_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 1536 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r1600_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 1600 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r1536_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 1536 128 := append r1536_64 r1600_64
theorem r1664_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 1664 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r1728_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 1728 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r1664_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 1664 128 := append r1664_64 r1728_64
theorem r1536_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 1536 256 := append r1536_128 r1664_128
theorem r1792_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 1792 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r1856_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 1856 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r1792_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 1792 128 := append r1792_64 r1856_64
theorem r1920_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 1920 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r1984_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 1984 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r1920_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 1920 128 := append r1920_64 r1984_64
theorem r1792_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 1792 256 := append r1792_128 r1920_128
theorem r1536_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 1536 512 := append r1536_256 r1792_256
theorem r1024_1024 : Block (packedOK Compressed14.atV Data14.table z pairs) 1024 1024 := append r1024_512 r1536_512
theorem r0_2048 : Block (packedOK Compressed14.atV Data14.table z pairs) 0 2048 := append r0_1024 r1024_1024
end PackedGraph14

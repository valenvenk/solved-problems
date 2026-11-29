import Answer15Data
import Compressed15
import CompressedCheck
namespace PackedGraph15
open Inc Landmark Answer15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r38912_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 38912 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r38976_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 38976 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r38912_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 38912 128 := append r38912_64 r38976_64
theorem r39040_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 39040 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r39104_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 39104 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r39040_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 39040 128 := append r39040_64 r39104_64
theorem r38912_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 38912 256 := append r38912_128 r39040_128
theorem r39168_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 39168 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r39232_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 39232 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r39168_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 39168 128 := append r39168_64 r39232_64
theorem r39296_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 39296 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r39360_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 39360 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r39296_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 39296 128 := append r39296_64 r39360_64
theorem r39168_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 39168 256 := append r39168_128 r39296_128
theorem r38912_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 38912 512 := append r38912_256 r39168_256
theorem r39424_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 39424 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r39488_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 39488 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r39424_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 39424 128 := append r39424_64 r39488_64
theorem r39552_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 39552 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r39616_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 39616 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r39552_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 39552 128 := append r39552_64 r39616_64
theorem r39424_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 39424 256 := append r39424_128 r39552_128
theorem r39680_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 39680 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r39744_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 39744 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r39680_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 39680 128 := append r39680_64 r39744_64
theorem r39808_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 39808 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r39872_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 39872 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r39808_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 39808 128 := append r39808_64 r39872_64
theorem r39680_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 39680 256 := append r39680_128 r39808_128
theorem r39424_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 39424 512 := append r39424_256 r39680_256
theorem r38912_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 38912 1024 := append r38912_512 r39424_512
theorem r39936_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 39936 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r40000_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 40000 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r39936_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 39936 128 := append r39936_64 r40000_64
theorem r40064_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 40064 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r40128_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 40128 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r40064_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 40064 128 := append r40064_64 r40128_64
theorem r39936_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 39936 256 := append r39936_128 r40064_128
theorem r40192_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 40192 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r40256_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 40256 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r40192_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 40192 128 := append r40192_64 r40256_64
theorem r40320_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 40320 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r40384_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 40384 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r40320_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 40320 128 := append r40320_64 r40384_64
theorem r40192_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 40192 256 := append r40192_128 r40320_128
theorem r39936_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 39936 512 := append r39936_256 r40192_256
theorem r40448_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 40448 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r40512_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 40512 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r40448_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 40448 128 := append r40448_64 r40512_64
theorem r40576_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 40576 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r40640_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 40640 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r40576_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 40576 128 := append r40576_64 r40640_64
theorem r40448_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 40448 256 := append r40448_128 r40576_128
theorem r40704_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 40704 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r40768_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 40768 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r40704_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 40704 128 := append r40704_64 r40768_64
theorem r40832_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 40832 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r40896_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 40896 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r40832_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 40832 128 := append r40832_64 r40896_64
theorem r40704_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 40704 256 := append r40704_128 r40832_128
theorem r40448_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 40448 512 := append r40448_256 r40704_256
theorem r39936_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 39936 1024 := append r39936_512 r40448_512
theorem r38912_2048 : Block (packedOK Compressed15.atV Data15.table z pairs) 38912 2048 := append r38912_1024 r39936_1024
end PackedGraph15

import Answer14Data
import Compressed14
import CompressedCheck
namespace PackedGraph14
open Inc Landmark Answer14
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r10240_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 10240 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r10304_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 10304 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r10240_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 10240 128 := append r10240_64 r10304_64
theorem r10368_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 10368 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r10432_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 10432 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r10368_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 10368 128 := append r10368_64 r10432_64
theorem r10240_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 10240 256 := append r10240_128 r10368_128
theorem r10496_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 10496 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r10560_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 10560 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r10496_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 10496 128 := append r10496_64 r10560_64
theorem r10624_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 10624 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r10688_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 10688 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r10624_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 10624 128 := append r10624_64 r10688_64
theorem r10496_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 10496 256 := append r10496_128 r10624_128
theorem r10240_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 10240 512 := append r10240_256 r10496_256
theorem r10752_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 10752 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r10816_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 10816 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r10752_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 10752 128 := append r10752_64 r10816_64
theorem r10880_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 10880 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r10944_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 10944 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r10880_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 10880 128 := append r10880_64 r10944_64
theorem r10752_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 10752 256 := append r10752_128 r10880_128
theorem r11008_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 11008 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r11072_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 11072 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r11008_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 11008 128 := append r11008_64 r11072_64
theorem r11136_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 11136 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r11200_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 11200 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r11136_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 11136 128 := append r11136_64 r11200_64
theorem r11008_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 11008 256 := append r11008_128 r11136_128
theorem r10752_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 10752 512 := append r10752_256 r11008_256
theorem r10240_1024 : Block (packedOK Compressed14.atV Data14.table z pairs) 10240 1024 := append r10240_512 r10752_512
theorem r11264_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 11264 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r11328_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 11328 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r11264_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 11264 128 := append r11264_64 r11328_64
theorem r11392_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 11392 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r11456_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 11456 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r11392_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 11392 128 := append r11392_64 r11456_64
theorem r11264_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 11264 256 := append r11264_128 r11392_128
theorem r11520_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 11520 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r11584_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 11584 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r11520_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 11520 128 := append r11520_64 r11584_64
theorem r11648_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 11648 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r11712_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 11712 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r11648_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 11648 128 := append r11648_64 r11712_64
theorem r11520_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 11520 256 := append r11520_128 r11648_128
theorem r11264_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 11264 512 := append r11264_256 r11520_256
theorem r11776_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 11776 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r11840_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 11840 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r11776_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 11776 128 := append r11776_64 r11840_64
theorem r11904_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 11904 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r11968_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 11968 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r11904_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 11904 128 := append r11904_64 r11968_64
theorem r11776_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 11776 256 := append r11776_128 r11904_128
theorem r12032_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 12032 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r12096_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 12096 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r12032_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 12032 128 := append r12032_64 r12096_64
theorem r12160_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 12160 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r12224_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 12224 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r12160_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 12160 128 := append r12160_64 r12224_64
theorem r12032_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 12032 256 := append r12032_128 r12160_128
theorem r11776_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 11776 512 := append r11776_256 r12032_256
theorem r11264_1024 : Block (packedOK Compressed14.atV Data14.table z pairs) 11264 1024 := append r11264_512 r11776_512
theorem r10240_2048 : Block (packedOK Compressed14.atV Data14.table z pairs) 10240 2048 := append r10240_1024 r11264_1024
end PackedGraph14

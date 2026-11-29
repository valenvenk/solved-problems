import Answer15Data
import Compressed15
import CompressedCheck
namespace PackedGraph15
open Inc Landmark Answer15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r30720_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 30720 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r30784_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 30784 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r30720_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 30720 128 := append r30720_64 r30784_64
theorem r30848_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 30848 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r30912_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 30912 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r30848_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 30848 128 := append r30848_64 r30912_64
theorem r30720_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 30720 256 := append r30720_128 r30848_128
theorem r30976_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 30976 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r31040_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 31040 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r30976_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 30976 128 := append r30976_64 r31040_64
theorem r31104_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 31104 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r31168_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 31168 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r31104_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 31104 128 := append r31104_64 r31168_64
theorem r30976_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 30976 256 := append r30976_128 r31104_128
theorem r30720_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 30720 512 := append r30720_256 r30976_256
theorem r31232_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 31232 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r31296_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 31296 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r31232_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 31232 128 := append r31232_64 r31296_64
theorem r31360_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 31360 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r31424_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 31424 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r31360_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 31360 128 := append r31360_64 r31424_64
theorem r31232_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 31232 256 := append r31232_128 r31360_128
theorem r31488_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 31488 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r31552_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 31552 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r31488_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 31488 128 := append r31488_64 r31552_64
theorem r31616_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 31616 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r31680_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 31680 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r31616_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 31616 128 := append r31616_64 r31680_64
theorem r31488_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 31488 256 := append r31488_128 r31616_128
theorem r31232_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 31232 512 := append r31232_256 r31488_256
theorem r30720_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 30720 1024 := append r30720_512 r31232_512
theorem r31744_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 31744 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r31808_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 31808 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r31744_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 31744 128 := append r31744_64 r31808_64
theorem r31872_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 31872 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r31936_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 31936 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r31872_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 31872 128 := append r31872_64 r31936_64
theorem r31744_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 31744 256 := append r31744_128 r31872_128
theorem r32000_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 32000 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r32064_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 32064 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r32000_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 32000 128 := append r32000_64 r32064_64
theorem r32128_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 32128 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r32192_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 32192 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r32128_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 32128 128 := append r32128_64 r32192_64
theorem r32000_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 32000 256 := append r32000_128 r32128_128
theorem r31744_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 31744 512 := append r31744_256 r32000_256
theorem r32256_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 32256 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r32320_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 32320 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r32256_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 32256 128 := append r32256_64 r32320_64
theorem r32384_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 32384 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r32448_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 32448 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r32384_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 32384 128 := append r32384_64 r32448_64
theorem r32256_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 32256 256 := append r32256_128 r32384_128
theorem r32512_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 32512 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r32576_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 32576 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r32512_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 32512 128 := append r32512_64 r32576_64
theorem r32640_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 32640 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r32704_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 32704 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r32640_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 32640 128 := append r32640_64 r32704_64
theorem r32512_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 32512 256 := append r32512_128 r32640_128
theorem r32256_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 32256 512 := append r32256_256 r32512_256
theorem r31744_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 31744 1024 := append r31744_512 r32256_512
theorem r30720_2048 : Block (packedOK Compressed15.atV Data15.table z pairs) 30720 2048 := append r30720_1024 r31744_1024
end PackedGraph15

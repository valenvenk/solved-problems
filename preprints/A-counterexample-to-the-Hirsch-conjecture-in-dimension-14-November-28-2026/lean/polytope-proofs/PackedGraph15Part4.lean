import Answer15Data
import Compressed15
import CompressedCheck
namespace PackedGraph15
open Inc Landmark Answer15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r8192_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 8192 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r8256_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 8256 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r8192_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 8192 128 := append r8192_64 r8256_64
theorem r8320_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 8320 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r8384_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 8384 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r8320_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 8320 128 := append r8320_64 r8384_64
theorem r8192_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 8192 256 := append r8192_128 r8320_128
theorem r8448_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 8448 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r8512_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 8512 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r8448_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 8448 128 := append r8448_64 r8512_64
theorem r8576_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 8576 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r8640_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 8640 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r8576_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 8576 128 := append r8576_64 r8640_64
theorem r8448_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 8448 256 := append r8448_128 r8576_128
theorem r8192_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 8192 512 := append r8192_256 r8448_256
theorem r8704_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 8704 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r8768_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 8768 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r8704_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 8704 128 := append r8704_64 r8768_64
theorem r8832_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 8832 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r8896_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 8896 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r8832_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 8832 128 := append r8832_64 r8896_64
theorem r8704_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 8704 256 := append r8704_128 r8832_128
theorem r8960_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 8960 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r9024_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 9024 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r8960_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 8960 128 := append r8960_64 r9024_64
theorem r9088_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 9088 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r9152_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 9152 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r9088_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 9088 128 := append r9088_64 r9152_64
theorem r8960_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 8960 256 := append r8960_128 r9088_128
theorem r8704_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 8704 512 := append r8704_256 r8960_256
theorem r8192_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 8192 1024 := append r8192_512 r8704_512
theorem r9216_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 9216 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r9280_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 9280 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r9216_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 9216 128 := append r9216_64 r9280_64
theorem r9344_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 9344 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r9408_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 9408 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r9344_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 9344 128 := append r9344_64 r9408_64
theorem r9216_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 9216 256 := append r9216_128 r9344_128
theorem r9472_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 9472 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r9536_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 9536 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r9472_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 9472 128 := append r9472_64 r9536_64
theorem r9600_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 9600 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r9664_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 9664 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r9600_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 9600 128 := append r9600_64 r9664_64
theorem r9472_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 9472 256 := append r9472_128 r9600_128
theorem r9216_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 9216 512 := append r9216_256 r9472_256
theorem r9728_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 9728 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r9792_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 9792 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r9728_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 9728 128 := append r9728_64 r9792_64
theorem r9856_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 9856 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r9920_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 9920 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r9856_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 9856 128 := append r9856_64 r9920_64
theorem r9728_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 9728 256 := append r9728_128 r9856_128
theorem r9984_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 9984 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r10048_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 10048 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r9984_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 9984 128 := append r9984_64 r10048_64
theorem r10112_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 10112 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r10176_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 10176 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r10112_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 10112 128 := append r10112_64 r10176_64
theorem r9984_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 9984 256 := append r9984_128 r10112_128
theorem r9728_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 9728 512 := append r9728_256 r9984_256
theorem r9216_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 9216 1024 := append r9216_512 r9728_512
theorem r8192_2048 : Block (packedOK Compressed15.atV Data15.table z pairs) 8192 2048 := append r8192_1024 r9216_1024
end PackedGraph15

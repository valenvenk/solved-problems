import Answer15Data
import Compressed15
import CompressedCheck
namespace PackedGraph15
open Inc Landmark Answer15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r47104_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 47104 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r47168_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 47168 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r47232_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 47232 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r47168_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 47168 128 := append r47168_64 r47232_64
theorem r47104_192 : Block (packedOK Compressed15.atV Data15.table z pairs) 47104 192 := append r47104_64 r47168_128
theorem r47296_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 47296 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r47360_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 47360 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r47296_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 47296 128 := append r47296_64 r47360_64
theorem r47424_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 47424 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r47488_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 47488 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r47424_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 47424 128 := append r47424_64 r47488_64
theorem r47296_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 47296 256 := append r47296_128 r47424_128
theorem r47104_448 : Block (packedOK Compressed15.atV Data15.table z pairs) 47104 448 := append r47104_192 r47296_256
theorem r47552_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 47552 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r47616_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 47616 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r47552_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 47552 128 := append r47552_64 r47616_64
theorem r47680_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 47680 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r47744_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 47744 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r47680_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 47680 128 := append r47680_64 r47744_64
theorem r47552_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 47552 256 := append r47552_128 r47680_128
theorem r47808_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 47808 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r47872_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 47872 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r47808_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 47808 128 := append r47808_64 r47872_64
theorem r47936_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 47936 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r48000_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 48000 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r47936_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 47936 128 := append r47936_64 r48000_64
theorem r47808_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 47808 256 := append r47808_128 r47936_128
theorem r47552_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 47552 512 := append r47552_256 r47808_256
theorem r47104_960 : Block (packedOK Compressed15.atV Data15.table z pairs) 47104 960 := append r47104_448 r47552_512
theorem r48064_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 48064 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r48128_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 48128 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r48192_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 48192 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r48128_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 48128 128 := append r48128_64 r48192_64
theorem r48064_192 : Block (packedOK Compressed15.atV Data15.table z pairs) 48064 192 := append r48064_64 r48128_128
theorem r48256_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 48256 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r48320_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 48320 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r48256_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 48256 128 := append r48256_64 r48320_64
theorem r48384_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 48384 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r48448_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 48448 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r48384_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 48384 128 := append r48384_64 r48448_64
theorem r48256_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 48256 256 := append r48256_128 r48384_128
theorem r48064_448 : Block (packedOK Compressed15.atV Data15.table z pairs) 48064 448 := append r48064_192 r48256_256
theorem r48512_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 48512 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r48576_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 48576 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r48512_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 48512 128 := append r48512_64 r48576_64
theorem r48640_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 48640 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r48704_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 48704 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r48640_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 48640 128 := append r48640_64 r48704_64
theorem r48512_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 48512 256 := append r48512_128 r48640_128
theorem r48768_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 48768 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r48832_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 48832 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r48768_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 48768 128 := append r48768_64 r48832_64
theorem r48896_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 48896 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r48960_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 48960 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r49024_32 : Block (packedOK Compressed15.atV Data15.table z pairs) 49024 32 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r48960_96 : Block (packedOK Compressed15.atV Data15.table z pairs) 48960 96 := append r48960_64 r49024_32
theorem r48896_160 : Block (packedOK Compressed15.atV Data15.table z pairs) 48896 160 := append r48896_64 r48960_96
theorem r48768_288 : Block (packedOK Compressed15.atV Data15.table z pairs) 48768 288 := append r48768_128 r48896_160
theorem r48512_544 : Block (packedOK Compressed15.atV Data15.table z pairs) 48512 544 := append r48512_256 r48768_288
theorem r48064_992 : Block (packedOK Compressed15.atV Data15.table z pairs) 48064 992 := append r48064_448 r48512_544
theorem r47104_1952 : Block (packedOK Compressed15.atV Data15.table z pairs) 47104 1952 := append r47104_960 r48064_992
end PackedGraph15

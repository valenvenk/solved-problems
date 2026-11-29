import Answer15Data
import Compressed15
import CompressedCheck
namespace PackedGraph15
open Inc Landmark Answer15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r6144_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 6144 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r6208_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 6208 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r6144_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 6144 128 := append r6144_64 r6208_64
theorem r6272_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 6272 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r6336_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 6336 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r6272_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 6272 128 := append r6272_64 r6336_64
theorem r6144_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 6144 256 := append r6144_128 r6272_128
theorem r6400_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 6400 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r6464_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 6464 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r6400_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 6400 128 := append r6400_64 r6464_64
theorem r6528_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 6528 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r6592_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 6592 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r6528_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 6528 128 := append r6528_64 r6592_64
theorem r6400_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 6400 256 := append r6400_128 r6528_128
theorem r6144_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 6144 512 := append r6144_256 r6400_256
theorem r6656_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 6656 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r6720_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 6720 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r6656_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 6656 128 := append r6656_64 r6720_64
theorem r6784_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 6784 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r6848_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 6848 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r6784_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 6784 128 := append r6784_64 r6848_64
theorem r6656_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 6656 256 := append r6656_128 r6784_128
theorem r6912_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 6912 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r6976_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 6976 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r6912_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 6912 128 := append r6912_64 r6976_64
theorem r7040_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 7040 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r7104_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 7104 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r7040_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 7040 128 := append r7040_64 r7104_64
theorem r6912_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 6912 256 := append r6912_128 r7040_128
theorem r6656_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 6656 512 := append r6656_256 r6912_256
theorem r6144_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 6144 1024 := append r6144_512 r6656_512
theorem r7168_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 7168 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r7232_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 7232 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r7168_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 7168 128 := append r7168_64 r7232_64
theorem r7296_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 7296 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r7360_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 7360 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r7296_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 7296 128 := append r7296_64 r7360_64
theorem r7168_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 7168 256 := append r7168_128 r7296_128
theorem r7424_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 7424 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r7488_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 7488 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r7424_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 7424 128 := append r7424_64 r7488_64
theorem r7552_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 7552 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r7616_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 7616 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r7552_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 7552 128 := append r7552_64 r7616_64
theorem r7424_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 7424 256 := append r7424_128 r7552_128
theorem r7168_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 7168 512 := append r7168_256 r7424_256
theorem r7680_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 7680 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r7744_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 7744 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r7680_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 7680 128 := append r7680_64 r7744_64
theorem r7808_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 7808 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r7872_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 7872 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r7808_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 7808 128 := append r7808_64 r7872_64
theorem r7680_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 7680 256 := append r7680_128 r7808_128
theorem r7936_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 7936 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r8000_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 8000 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r7936_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 7936 128 := append r7936_64 r8000_64
theorem r8064_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 8064 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r8128_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 8128 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r8064_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 8064 128 := append r8064_64 r8128_64
theorem r7936_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 7936 256 := append r7936_128 r8064_128
theorem r7680_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 7680 512 := append r7680_256 r7936_256
theorem r7168_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 7168 1024 := append r7168_512 r7680_512
theorem r6144_2048 : Block (packedOK Compressed15.atV Data15.table z pairs) 6144 2048 := append r6144_1024 r7168_1024
end PackedGraph15

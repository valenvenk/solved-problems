import Answer15Data
import Compressed15
import CompressedCheck
namespace PackedGraph15
open Inc Landmark Answer15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r36864_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 36864 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r36928_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 36928 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r36864_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 36864 128 := append r36864_64 r36928_64
theorem r36992_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 36992 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r37056_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 37056 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r36992_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 36992 128 := append r36992_64 r37056_64
theorem r36864_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 36864 256 := append r36864_128 r36992_128
theorem r37120_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 37120 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r37184_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 37184 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r37120_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 37120 128 := append r37120_64 r37184_64
theorem r37248_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 37248 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r37312_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 37312 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r37248_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 37248 128 := append r37248_64 r37312_64
theorem r37120_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 37120 256 := append r37120_128 r37248_128
theorem r36864_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 36864 512 := append r36864_256 r37120_256
theorem r37376_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 37376 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r37440_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 37440 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r37376_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 37376 128 := append r37376_64 r37440_64
theorem r37504_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 37504 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r37568_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 37568 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r37504_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 37504 128 := append r37504_64 r37568_64
theorem r37376_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 37376 256 := append r37376_128 r37504_128
theorem r37632_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 37632 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r37696_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 37696 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r37632_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 37632 128 := append r37632_64 r37696_64
theorem r37760_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 37760 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r37824_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 37824 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r37760_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 37760 128 := append r37760_64 r37824_64
theorem r37632_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 37632 256 := append r37632_128 r37760_128
theorem r37376_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 37376 512 := append r37376_256 r37632_256
theorem r36864_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 36864 1024 := append r36864_512 r37376_512
theorem r37888_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 37888 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r37952_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 37952 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r37888_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 37888 128 := append r37888_64 r37952_64
theorem r38016_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 38016 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r38080_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 38080 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r38016_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 38016 128 := append r38016_64 r38080_64
theorem r37888_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 37888 256 := append r37888_128 r38016_128
theorem r38144_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 38144 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r38208_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 38208 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r38144_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 38144 128 := append r38144_64 r38208_64
theorem r38272_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 38272 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r38336_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 38336 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r38272_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 38272 128 := append r38272_64 r38336_64
theorem r38144_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 38144 256 := append r38144_128 r38272_128
theorem r37888_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 37888 512 := append r37888_256 r38144_256
theorem r38400_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 38400 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r38464_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 38464 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r38400_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 38400 128 := append r38400_64 r38464_64
theorem r38528_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 38528 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r38592_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 38592 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r38528_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 38528 128 := append r38528_64 r38592_64
theorem r38400_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 38400 256 := append r38400_128 r38528_128
theorem r38656_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 38656 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r38720_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 38720 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r38656_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 38656 128 := append r38656_64 r38720_64
theorem r38784_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 38784 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r38848_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 38848 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r38784_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 38784 128 := append r38784_64 r38848_64
theorem r38656_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 38656 256 := append r38656_128 r38784_128
theorem r38400_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 38400 512 := append r38400_256 r38656_256
theorem r37888_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 37888 1024 := append r37888_512 r38400_512
theorem r36864_2048 : Block (packedOK Compressed15.atV Data15.table z pairs) 36864 2048 := append r36864_1024 r37888_1024
end PackedGraph15

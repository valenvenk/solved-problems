import Answer14Data
import Compressed14
import CompressedCheck
namespace PackedGraph14
open Inc Landmark Answer14
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r20480_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 20480 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r20544_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 20544 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r20480_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 20480 128 := append r20480_64 r20544_64
theorem r20608_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 20608 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r20672_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 20672 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r20608_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 20608 128 := append r20608_64 r20672_64
theorem r20480_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 20480 256 := append r20480_128 r20608_128
theorem r20736_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 20736 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r20800_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 20800 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r20736_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 20736 128 := append r20736_64 r20800_64
theorem r20864_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 20864 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r20928_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 20928 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r20864_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 20864 128 := append r20864_64 r20928_64
theorem r20736_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 20736 256 := append r20736_128 r20864_128
theorem r20480_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 20480 512 := append r20480_256 r20736_256
theorem r20992_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 20992 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r21056_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 21056 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r20992_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 20992 128 := append r20992_64 r21056_64
theorem r21120_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 21120 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r21184_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 21184 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r21120_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 21120 128 := append r21120_64 r21184_64
theorem r20992_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 20992 256 := append r20992_128 r21120_128
theorem r21248_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 21248 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r21312_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 21312 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r21248_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 21248 128 := append r21248_64 r21312_64
theorem r21376_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 21376 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r21440_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 21440 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r21376_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 21376 128 := append r21376_64 r21440_64
theorem r21248_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 21248 256 := append r21248_128 r21376_128
theorem r20992_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 20992 512 := append r20992_256 r21248_256
theorem r20480_1024 : Block (packedOK Compressed14.atV Data14.table z pairs) 20480 1024 := append r20480_512 r20992_512
theorem r21504_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 21504 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r21568_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 21568 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r21504_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 21504 128 := append r21504_64 r21568_64
theorem r21632_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 21632 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r21696_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 21696 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r21632_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 21632 128 := append r21632_64 r21696_64
theorem r21504_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 21504 256 := append r21504_128 r21632_128
theorem r21760_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 21760 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r21824_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 21824 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r21760_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 21760 128 := append r21760_64 r21824_64
theorem r21888_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 21888 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r21952_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 21952 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r21888_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 21888 128 := append r21888_64 r21952_64
theorem r21760_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 21760 256 := append r21760_128 r21888_128
theorem r21504_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 21504 512 := append r21504_256 r21760_256
theorem r22016_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 22016 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r22080_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 22080 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r22016_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 22016 128 := append r22016_64 r22080_64
theorem r22144_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 22144 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r22208_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 22208 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r22144_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 22144 128 := append r22144_64 r22208_64
theorem r22016_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 22016 256 := append r22016_128 r22144_128
theorem r22272_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 22272 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r22336_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 22336 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r22272_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 22272 128 := append r22272_64 r22336_64
theorem r22400_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 22400 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r22464_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 22464 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r22400_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 22400 128 := append r22400_64 r22464_64
theorem r22272_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 22272 256 := append r22272_128 r22400_128
theorem r22016_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 22016 512 := append r22016_256 r22272_256
theorem r21504_1024 : Block (packedOK Compressed14.atV Data14.table z pairs) 21504 1024 := append r21504_512 r22016_512
theorem r20480_2048 : Block (packedOK Compressed14.atV Data14.table z pairs) 20480 2048 := append r20480_1024 r21504_1024
end PackedGraph14

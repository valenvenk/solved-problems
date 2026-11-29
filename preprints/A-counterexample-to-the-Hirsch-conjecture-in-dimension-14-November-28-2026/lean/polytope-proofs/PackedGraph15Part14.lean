import Answer15Data
import Compressed15
import CompressedCheck
namespace PackedGraph15
open Inc Landmark Answer15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r28672_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 28672 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r28736_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 28736 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r28672_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 28672 128 := append r28672_64 r28736_64
theorem r28800_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 28800 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r28864_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 28864 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r28800_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 28800 128 := append r28800_64 r28864_64
theorem r28672_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 28672 256 := append r28672_128 r28800_128
theorem r28928_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 28928 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r28992_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 28992 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r28928_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 28928 128 := append r28928_64 r28992_64
theorem r29056_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 29056 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r29120_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 29120 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r29056_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 29056 128 := append r29056_64 r29120_64
theorem r28928_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 28928 256 := append r28928_128 r29056_128
theorem r28672_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 28672 512 := append r28672_256 r28928_256
theorem r29184_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 29184 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r29248_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 29248 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r29184_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 29184 128 := append r29184_64 r29248_64
theorem r29312_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 29312 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r29376_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 29376 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r29312_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 29312 128 := append r29312_64 r29376_64
theorem r29184_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 29184 256 := append r29184_128 r29312_128
theorem r29440_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 29440 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r29504_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 29504 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r29440_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 29440 128 := append r29440_64 r29504_64
theorem r29568_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 29568 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r29632_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 29632 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r29568_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 29568 128 := append r29568_64 r29632_64
theorem r29440_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 29440 256 := append r29440_128 r29568_128
theorem r29184_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 29184 512 := append r29184_256 r29440_256
theorem r28672_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 28672 1024 := append r28672_512 r29184_512
theorem r29696_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 29696 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r29760_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 29760 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r29696_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 29696 128 := append r29696_64 r29760_64
theorem r29824_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 29824 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r29888_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 29888 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r29824_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 29824 128 := append r29824_64 r29888_64
theorem r29696_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 29696 256 := append r29696_128 r29824_128
theorem r29952_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 29952 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r30016_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 30016 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r29952_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 29952 128 := append r29952_64 r30016_64
theorem r30080_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 30080 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r30144_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 30144 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r30080_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 30080 128 := append r30080_64 r30144_64
theorem r29952_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 29952 256 := append r29952_128 r30080_128
theorem r29696_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 29696 512 := append r29696_256 r29952_256
theorem r30208_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 30208 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r30272_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 30272 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r30208_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 30208 128 := append r30208_64 r30272_64
theorem r30336_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 30336 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r30400_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 30400 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r30336_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 30336 128 := append r30336_64 r30400_64
theorem r30208_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 30208 256 := append r30208_128 r30336_128
theorem r30464_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 30464 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r30528_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 30528 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r30464_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 30464 128 := append r30464_64 r30528_64
theorem r30592_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 30592 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r30656_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 30656 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r30592_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 30592 128 := append r30592_64 r30656_64
theorem r30464_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 30464 256 := append r30464_128 r30592_128
theorem r30208_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 30208 512 := append r30208_256 r30464_256
theorem r29696_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 29696 1024 := append r29696_512 r30208_512
theorem r28672_2048 : Block (packedOK Compressed15.atV Data15.table z pairs) 28672 2048 := append r28672_1024 r29696_1024
end PackedGraph15

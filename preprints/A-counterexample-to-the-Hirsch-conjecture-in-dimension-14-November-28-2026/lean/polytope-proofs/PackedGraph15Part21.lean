import Answer15Data
import Compressed15
import CompressedCheck
namespace PackedGraph15
open Inc Landmark Answer15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r43008_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 43008 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r43072_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 43072 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r43008_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 43008 128 := append r43008_64 r43072_64
theorem r43136_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 43136 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r43200_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 43200 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r43136_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 43136 128 := append r43136_64 r43200_64
theorem r43008_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 43008 256 := append r43008_128 r43136_128
theorem r43264_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 43264 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r43328_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 43328 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r43264_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 43264 128 := append r43264_64 r43328_64
theorem r43392_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 43392 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r43456_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 43456 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r43392_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 43392 128 := append r43392_64 r43456_64
theorem r43264_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 43264 256 := append r43264_128 r43392_128
theorem r43008_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 43008 512 := append r43008_256 r43264_256
theorem r43520_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 43520 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r43584_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 43584 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r43520_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 43520 128 := append r43520_64 r43584_64
theorem r43648_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 43648 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r43712_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 43712 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r43648_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 43648 128 := append r43648_64 r43712_64
theorem r43520_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 43520 256 := append r43520_128 r43648_128
theorem r43776_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 43776 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r43840_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 43840 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r43776_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 43776 128 := append r43776_64 r43840_64
theorem r43904_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 43904 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r43968_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 43968 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r43904_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 43904 128 := append r43904_64 r43968_64
theorem r43776_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 43776 256 := append r43776_128 r43904_128
theorem r43520_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 43520 512 := append r43520_256 r43776_256
theorem r43008_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 43008 1024 := append r43008_512 r43520_512
theorem r44032_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 44032 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r44096_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 44096 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r44032_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 44032 128 := append r44032_64 r44096_64
theorem r44160_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 44160 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r44224_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 44224 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r44160_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 44160 128 := append r44160_64 r44224_64
theorem r44032_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 44032 256 := append r44032_128 r44160_128
theorem r44288_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 44288 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r44352_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 44352 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r44288_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 44288 128 := append r44288_64 r44352_64
theorem r44416_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 44416 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r44480_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 44480 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r44416_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 44416 128 := append r44416_64 r44480_64
theorem r44288_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 44288 256 := append r44288_128 r44416_128
theorem r44032_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 44032 512 := append r44032_256 r44288_256
theorem r44544_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 44544 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r44608_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 44608 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r44544_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 44544 128 := append r44544_64 r44608_64
theorem r44672_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 44672 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r44736_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 44736 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r44672_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 44672 128 := append r44672_64 r44736_64
theorem r44544_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 44544 256 := append r44544_128 r44672_128
theorem r44800_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 44800 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r44864_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 44864 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r44800_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 44800 128 := append r44800_64 r44864_64
theorem r44928_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 44928 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r44992_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 44992 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r44928_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 44928 128 := append r44928_64 r44992_64
theorem r44800_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 44800 256 := append r44800_128 r44928_128
theorem r44544_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 44544 512 := append r44544_256 r44800_256
theorem r44032_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 44032 1024 := append r44032_512 r44544_512
theorem r43008_2048 : Block (packedOK Compressed15.atV Data15.table z pairs) 43008 2048 := append r43008_1024 r44032_1024
end PackedGraph15

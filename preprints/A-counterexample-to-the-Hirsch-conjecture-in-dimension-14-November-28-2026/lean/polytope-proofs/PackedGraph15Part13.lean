import Answer15Data
import Compressed15
import CompressedCheck
namespace PackedGraph15
open Inc Landmark Answer15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r26624_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 26624 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26688_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 26688 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26624_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 26624 128 := append r26624_64 r26688_64
theorem r26752_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 26752 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26816_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 26816 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26752_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 26752 128 := append r26752_64 r26816_64
theorem r26624_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 26624 256 := append r26624_128 r26752_128
theorem r26880_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 26880 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26944_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 26944 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26880_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 26880 128 := append r26880_64 r26944_64
theorem r27008_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 27008 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27072_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 27072 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27008_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 27008 128 := append r27008_64 r27072_64
theorem r26880_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 26880 256 := append r26880_128 r27008_128
theorem r26624_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 26624 512 := append r26624_256 r26880_256
theorem r27136_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 27136 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27200_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 27200 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27136_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 27136 128 := append r27136_64 r27200_64
theorem r27264_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 27264 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27328_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 27328 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27264_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 27264 128 := append r27264_64 r27328_64
theorem r27136_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 27136 256 := append r27136_128 r27264_128
theorem r27392_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 27392 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27456_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 27456 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27392_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 27392 128 := append r27392_64 r27456_64
theorem r27520_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 27520 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27584_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 27584 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27520_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 27520 128 := append r27520_64 r27584_64
theorem r27392_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 27392 256 := append r27392_128 r27520_128
theorem r27136_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 27136 512 := append r27136_256 r27392_256
theorem r26624_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 26624 1024 := append r26624_512 r27136_512
theorem r27648_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 27648 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27712_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 27712 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27648_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 27648 128 := append r27648_64 r27712_64
theorem r27776_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 27776 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27840_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 27840 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27776_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 27776 128 := append r27776_64 r27840_64
theorem r27648_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 27648 256 := append r27648_128 r27776_128
theorem r27904_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 27904 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27968_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 27968 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27904_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 27904 128 := append r27904_64 r27968_64
theorem r28032_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 28032 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r28096_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 28096 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r28032_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 28032 128 := append r28032_64 r28096_64
theorem r27904_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 27904 256 := append r27904_128 r28032_128
theorem r27648_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 27648 512 := append r27648_256 r27904_256
theorem r28160_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 28160 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r28224_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 28224 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r28160_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 28160 128 := append r28160_64 r28224_64
theorem r28288_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 28288 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r28352_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 28352 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r28288_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 28288 128 := append r28288_64 r28352_64
theorem r28160_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 28160 256 := append r28160_128 r28288_128
theorem r28416_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 28416 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r28480_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 28480 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r28416_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 28416 128 := append r28416_64 r28480_64
theorem r28544_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 28544 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r28608_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 28608 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r28544_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 28544 128 := append r28544_64 r28608_64
theorem r28416_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 28416 256 := append r28416_128 r28544_128
theorem r28160_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 28160 512 := append r28160_256 r28416_256
theorem r27648_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 27648 1024 := append r27648_512 r28160_512
theorem r26624_2048 : Block (packedOK Compressed15.atV Data15.table z pairs) 26624 2048 := append r26624_1024 r27648_1024
end PackedGraph15

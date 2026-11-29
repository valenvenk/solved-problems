import Answer14Data
import Compressed14
import CompressedCheck
namespace PackedGraph14
open Inc Landmark Answer14
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r26624_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 26624 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26688_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 26688 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26624_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 26624 128 := append r26624_64 r26688_64
theorem r26752_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 26752 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26816_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 26816 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26880_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 26880 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26816_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 26816 128 := append r26816_64 r26880_64
theorem r26752_192 : Block (packedOK Compressed14.atV Data14.table z pairs) 26752 192 := append r26752_64 r26816_128
theorem r26624_320 : Block (packedOK Compressed14.atV Data14.table z pairs) 26624 320 := append r26624_128 r26752_192
theorem r26944_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 26944 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27008_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 27008 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26944_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 26944 128 := append r26944_64 r27008_64
theorem r27072_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 27072 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27136_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 27136 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27200_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 27200 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27136_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 27136 128 := append r27136_64 r27200_64
theorem r27072_192 : Block (packedOK Compressed14.atV Data14.table z pairs) 27072 192 := append r27072_64 r27136_128
theorem r26944_320 : Block (packedOK Compressed14.atV Data14.table z pairs) 26944 320 := append r26944_128 r27072_192
theorem r26624_640 : Block (packedOK Compressed14.atV Data14.table z pairs) 26624 640 := append r26624_320 r26944_320
theorem r27264_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 27264 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27328_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 27328 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27264_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 27264 128 := append r27264_64 r27328_64
theorem r27392_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 27392 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27456_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 27456 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27520_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 27520 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27456_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 27456 128 := append r27456_64 r27520_64
theorem r27392_192 : Block (packedOK Compressed14.atV Data14.table z pairs) 27392 192 := append r27392_64 r27456_128
theorem r27264_320 : Block (packedOK Compressed14.atV Data14.table z pairs) 27264 320 := append r27264_128 r27392_192
theorem r27584_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 27584 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27648_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 27648 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27712_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 27712 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27648_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 27648 128 := append r27648_64 r27712_64
theorem r27584_192 : Block (packedOK Compressed14.atV Data14.table z pairs) 27584 192 := append r27584_64 r27648_128
theorem r27776_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 27776 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27840_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 27840 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27904_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 27904 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r27840_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 27840 128 := append r27840_64 r27904_64
theorem r27776_192 : Block (packedOK Compressed14.atV Data14.table z pairs) 27776 192 := append r27776_64 r27840_128
theorem r27584_384 : Block (packedOK Compressed14.atV Data14.table z pairs) 27584 384 := append r27584_192 r27776_192
theorem r27264_704 : Block (packedOK Compressed14.atV Data14.table z pairs) 27264 704 := append r27264_320 r27584_384
theorem r26624_1344 : Block (packedOK Compressed14.atV Data14.table z pairs) 26624 1344 := append r26624_640 r27264_704
end PackedGraph14

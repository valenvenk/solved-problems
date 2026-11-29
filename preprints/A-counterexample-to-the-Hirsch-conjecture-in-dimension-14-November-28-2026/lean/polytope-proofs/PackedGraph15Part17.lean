import Answer15Data
import Compressed15
import CompressedCheck
namespace PackedGraph15
open Inc Landmark Answer15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r34816_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 34816 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r34880_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 34880 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r34816_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 34816 128 := append r34816_64 r34880_64
theorem r34944_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 34944 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r35008_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 35008 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r34944_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 34944 128 := append r34944_64 r35008_64
theorem r34816_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 34816 256 := append r34816_128 r34944_128
theorem r35072_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 35072 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r35136_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 35136 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r35072_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 35072 128 := append r35072_64 r35136_64
theorem r35200_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 35200 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r35264_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 35264 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r35200_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 35200 128 := append r35200_64 r35264_64
theorem r35072_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 35072 256 := append r35072_128 r35200_128
theorem r34816_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 34816 512 := append r34816_256 r35072_256
theorem r35328_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 35328 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r35392_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 35392 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r35328_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 35328 128 := append r35328_64 r35392_64
theorem r35456_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 35456 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r35520_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 35520 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r35456_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 35456 128 := append r35456_64 r35520_64
theorem r35328_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 35328 256 := append r35328_128 r35456_128
theorem r35584_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 35584 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r35648_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 35648 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r35584_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 35584 128 := append r35584_64 r35648_64
theorem r35712_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 35712 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r35776_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 35776 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r35712_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 35712 128 := append r35712_64 r35776_64
theorem r35584_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 35584 256 := append r35584_128 r35712_128
theorem r35328_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 35328 512 := append r35328_256 r35584_256
theorem r34816_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 34816 1024 := append r34816_512 r35328_512
theorem r35840_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 35840 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r35904_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 35904 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r35840_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 35840 128 := append r35840_64 r35904_64
theorem r35968_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 35968 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r36032_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 36032 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r35968_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 35968 128 := append r35968_64 r36032_64
theorem r35840_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 35840 256 := append r35840_128 r35968_128
theorem r36096_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 36096 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r36160_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 36160 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r36096_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 36096 128 := append r36096_64 r36160_64
theorem r36224_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 36224 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r36288_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 36288 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r36224_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 36224 128 := append r36224_64 r36288_64
theorem r36096_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 36096 256 := append r36096_128 r36224_128
theorem r35840_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 35840 512 := append r35840_256 r36096_256
theorem r36352_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 36352 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r36416_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 36416 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r36352_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 36352 128 := append r36352_64 r36416_64
theorem r36480_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 36480 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r36544_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 36544 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r36480_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 36480 128 := append r36480_64 r36544_64
theorem r36352_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 36352 256 := append r36352_128 r36480_128
theorem r36608_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 36608 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r36672_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 36672 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r36608_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 36608 128 := append r36608_64 r36672_64
theorem r36736_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 36736 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r36800_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 36800 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r36736_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 36736 128 := append r36736_64 r36800_64
theorem r36608_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 36608 256 := append r36608_128 r36736_128
theorem r36352_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 36352 512 := append r36352_256 r36608_256
theorem r35840_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 35840 1024 := append r35840_512 r36352_512
theorem r34816_2048 : Block (packedOK Compressed15.atV Data15.table z pairs) 34816 2048 := append r34816_1024 r35840_1024
end PackedGraph15

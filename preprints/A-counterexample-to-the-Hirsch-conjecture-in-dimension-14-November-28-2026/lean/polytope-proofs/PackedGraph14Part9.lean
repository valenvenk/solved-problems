import Answer14Data
import Compressed14
import CompressedCheck
namespace PackedGraph14
open Inc Landmark Answer14
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r18432_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 18432 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r18496_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 18496 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r18432_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 18432 128 := append r18432_64 r18496_64
theorem r18560_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 18560 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r18624_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 18624 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r18560_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 18560 128 := append r18560_64 r18624_64
theorem r18432_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 18432 256 := append r18432_128 r18560_128
theorem r18688_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 18688 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r18752_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 18752 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r18688_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 18688 128 := append r18688_64 r18752_64
theorem r18816_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 18816 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r18880_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 18880 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r18816_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 18816 128 := append r18816_64 r18880_64
theorem r18688_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 18688 256 := append r18688_128 r18816_128
theorem r18432_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 18432 512 := append r18432_256 r18688_256
theorem r18944_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 18944 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r19008_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 19008 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r18944_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 18944 128 := append r18944_64 r19008_64
theorem r19072_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 19072 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r19136_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 19136 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r19072_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 19072 128 := append r19072_64 r19136_64
theorem r18944_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 18944 256 := append r18944_128 r19072_128
theorem r19200_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 19200 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r19264_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 19264 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r19200_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 19200 128 := append r19200_64 r19264_64
theorem r19328_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 19328 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r19392_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 19392 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r19328_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 19328 128 := append r19328_64 r19392_64
theorem r19200_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 19200 256 := append r19200_128 r19328_128
theorem r18944_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 18944 512 := append r18944_256 r19200_256
theorem r18432_1024 : Block (packedOK Compressed14.atV Data14.table z pairs) 18432 1024 := append r18432_512 r18944_512
theorem r19456_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 19456 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r19520_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 19520 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r19456_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 19456 128 := append r19456_64 r19520_64
theorem r19584_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 19584 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r19648_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 19648 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r19584_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 19584 128 := append r19584_64 r19648_64
theorem r19456_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 19456 256 := append r19456_128 r19584_128
theorem r19712_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 19712 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r19776_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 19776 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r19712_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 19712 128 := append r19712_64 r19776_64
theorem r19840_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 19840 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r19904_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 19904 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r19840_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 19840 128 := append r19840_64 r19904_64
theorem r19712_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 19712 256 := append r19712_128 r19840_128
theorem r19456_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 19456 512 := append r19456_256 r19712_256
theorem r19968_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 19968 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r20032_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 20032 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r19968_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 19968 128 := append r19968_64 r20032_64
theorem r20096_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 20096 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r20160_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 20160 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r20096_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 20096 128 := append r20096_64 r20160_64
theorem r19968_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 19968 256 := append r19968_128 r20096_128
theorem r20224_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 20224 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r20288_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 20288 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r20224_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 20224 128 := append r20224_64 r20288_64
theorem r20352_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 20352 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r20416_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 20416 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r20352_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 20352 128 := append r20352_64 r20416_64
theorem r20224_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 20224 256 := append r20224_128 r20352_128
theorem r19968_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 19968 512 := append r19968_256 r20224_256
theorem r19456_1024 : Block (packedOK Compressed14.atV Data14.table z pairs) 19456 1024 := append r19456_512 r19968_512
theorem r18432_2048 : Block (packedOK Compressed14.atV Data14.table z pairs) 18432 2048 := append r18432_1024 r19456_1024
end PackedGraph14

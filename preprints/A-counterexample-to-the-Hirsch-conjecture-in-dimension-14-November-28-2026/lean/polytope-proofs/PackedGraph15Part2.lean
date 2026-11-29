import Answer15Data
import Compressed15
import CompressedCheck
namespace PackedGraph15
open Inc Landmark Answer15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r4096_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 4096 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r4160_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 4160 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r4096_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 4096 128 := append r4096_64 r4160_64
theorem r4224_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 4224 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r4288_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 4288 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r4224_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 4224 128 := append r4224_64 r4288_64
theorem r4096_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 4096 256 := append r4096_128 r4224_128
theorem r4352_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 4352 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r4416_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 4416 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r4352_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 4352 128 := append r4352_64 r4416_64
theorem r4480_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 4480 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r4544_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 4544 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r4480_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 4480 128 := append r4480_64 r4544_64
theorem r4352_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 4352 256 := append r4352_128 r4480_128
theorem r4096_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 4096 512 := append r4096_256 r4352_256
theorem r4608_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 4608 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r4672_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 4672 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r4608_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 4608 128 := append r4608_64 r4672_64
theorem r4736_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 4736 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r4800_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 4800 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r4736_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 4736 128 := append r4736_64 r4800_64
theorem r4608_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 4608 256 := append r4608_128 r4736_128
theorem r4864_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 4864 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r4928_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 4928 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r4864_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 4864 128 := append r4864_64 r4928_64
theorem r4992_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 4992 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r5056_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 5056 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r4992_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 4992 128 := append r4992_64 r5056_64
theorem r4864_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 4864 256 := append r4864_128 r4992_128
theorem r4608_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 4608 512 := append r4608_256 r4864_256
theorem r4096_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 4096 1024 := append r4096_512 r4608_512
theorem r5120_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 5120 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r5184_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 5184 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r5120_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 5120 128 := append r5120_64 r5184_64
theorem r5248_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 5248 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r5312_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 5312 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r5248_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 5248 128 := append r5248_64 r5312_64
theorem r5120_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 5120 256 := append r5120_128 r5248_128
theorem r5376_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 5376 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r5440_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 5440 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r5376_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 5376 128 := append r5376_64 r5440_64
theorem r5504_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 5504 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r5568_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 5568 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r5504_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 5504 128 := append r5504_64 r5568_64
theorem r5376_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 5376 256 := append r5376_128 r5504_128
theorem r5120_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 5120 512 := append r5120_256 r5376_256
theorem r5632_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 5632 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r5696_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 5696 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r5632_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 5632 128 := append r5632_64 r5696_64
theorem r5760_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 5760 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r5824_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 5824 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r5760_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 5760 128 := append r5760_64 r5824_64
theorem r5632_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 5632 256 := append r5632_128 r5760_128
theorem r5888_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 5888 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r5952_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 5952 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r5888_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 5888 128 := append r5888_64 r5952_64
theorem r6016_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 6016 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r6080_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 6080 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r6016_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 6016 128 := append r6016_64 r6080_64
theorem r5888_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 5888 256 := append r5888_128 r6016_128
theorem r5632_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 5632 512 := append r5632_256 r5888_256
theorem r5120_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 5120 1024 := append r5120_512 r5632_512
theorem r4096_2048 : Block (packedOK Compressed15.atV Data15.table z pairs) 4096 2048 := append r4096_1024 r5120_1024
end PackedGraph15

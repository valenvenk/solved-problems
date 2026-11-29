import FastSound15
open Inc
namespace D15Inc.Part0
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b0_256 : Block Fast15.ok 0 256 := block_of_test _ _ _ (by decide +kernel)
theorem b256_256 : Block Fast15.ok 256 256 := block_of_test _ _ _ (by decide +kernel)
theorem b512_256 : Block Fast15.ok 512 256 := block_of_test _ _ _ (by decide +kernel)
theorem b256_512 : Block Fast15.ok 256 512 := append b256_256 b512_256
theorem b0_768 : Block Fast15.ok 0 768 := append b0_256 b256_512
theorem b768_256 : Block Fast15.ok 768 256 := block_of_test _ _ _ (by decide +kernel)
theorem b1024_256 : Block Fast15.ok 1024 256 := block_of_test _ _ _ (by decide +kernel)
theorem b1280_256 : Block Fast15.ok 1280 256 := block_of_test _ _ _ (by decide +kernel)
theorem b1024_512 : Block Fast15.ok 1024 512 := append b1024_256 b1280_256
theorem b768_768 : Block Fast15.ok 768 768 := append b768_256 b1024_512
theorem b0_1536 : Block Fast15.ok 0 1536 := append b0_768 b768_768
theorem b1536_256 : Block Fast15.ok 1536 256 := block_of_test _ _ _ (by decide +kernel)
theorem b1792_256 : Block Fast15.ok 1792 256 := block_of_test _ _ _ (by decide +kernel)
theorem b2048_256 : Block Fast15.ok 2048 256 := block_of_test _ _ _ (by decide +kernel)
theorem b1792_512 : Block Fast15.ok 1792 512 := append b1792_256 b2048_256
theorem b1536_768 : Block Fast15.ok 1536 768 := append b1536_256 b1792_512
theorem b2304_256 : Block Fast15.ok 2304 256 := block_of_test _ _ _ (by decide +kernel)
theorem b2560_256 : Block Fast15.ok 2560 256 := block_of_test _ _ _ (by decide +kernel)
theorem b2816_256 : Block Fast15.ok 2816 256 := block_of_test _ _ _ (by decide +kernel)
theorem b2560_512 : Block Fast15.ok 2560 512 := append b2560_256 b2816_256
theorem b2304_768 : Block Fast15.ok 2304 768 := append b2304_256 b2560_512
theorem b1536_1536 : Block Fast15.ok 1536 1536 := append b1536_768 b2304_768
theorem b0_3072 : Block Fast15.ok 0 3072 := append b0_1536 b1536_1536
theorem b3072_256 : Block Fast15.ok 3072 256 := block_of_test _ _ _ (by decide +kernel)
theorem b3328_256 : Block Fast15.ok 3328 256 := block_of_test _ _ _ (by decide +kernel)
theorem b3584_256 : Block Fast15.ok 3584 256 := block_of_test _ _ _ (by decide +kernel)
theorem b3328_512 : Block Fast15.ok 3328 512 := append b3328_256 b3584_256
theorem b3072_768 : Block Fast15.ok 3072 768 := append b3072_256 b3328_512
theorem b3840_256 : Block Fast15.ok 3840 256 := block_of_test _ _ _ (by decide +kernel)
theorem b4096_256 : Block Fast15.ok 4096 256 := block_of_test _ _ _ (by decide +kernel)
theorem b4352_256 : Block Fast15.ok 4352 256 := block_of_test _ _ _ (by decide +kernel)
theorem b4096_512 : Block Fast15.ok 4096 512 := append b4096_256 b4352_256
theorem b3840_768 : Block Fast15.ok 3840 768 := append b3840_256 b4096_512
theorem b3072_1536 : Block Fast15.ok 3072 1536 := append b3072_768 b3840_768
theorem b4608_256 : Block Fast15.ok 4608 256 := block_of_test _ _ _ (by decide +kernel)
theorem b4864_256 : Block Fast15.ok 4864 256 := block_of_test _ _ _ (by decide +kernel)
theorem b5120_256 : Block Fast15.ok 5120 256 := block_of_test _ _ _ (by decide +kernel)
theorem b4864_512 : Block Fast15.ok 4864 512 := append b4864_256 b5120_256
theorem b4608_768 : Block Fast15.ok 4608 768 := append b4608_256 b4864_512
theorem b5376_256 : Block Fast15.ok 5376 256 := block_of_test _ _ _ (by decide +kernel)
theorem b5632_256 : Block Fast15.ok 5632 256 := block_of_test _ _ _ (by decide +kernel)
theorem b5888_256 : Block Fast15.ok 5888 256 := block_of_test _ _ _ (by decide +kernel)
theorem b5632_512 : Block Fast15.ok 5632 512 := append b5632_256 b5888_256
theorem b5376_768 : Block Fast15.ok 5376 768 := append b5376_256 b5632_512
theorem b4608_1536 : Block Fast15.ok 4608 1536 := append b4608_768 b5376_768
theorem b3072_3072 : Block Fast15.ok 3072 3072 := append b3072_1536 b4608_1536
theorem b0_6144 : Block Fast15.ok 0 6144 := append b0_3072 b3072_3072
end D15Inc.Part0

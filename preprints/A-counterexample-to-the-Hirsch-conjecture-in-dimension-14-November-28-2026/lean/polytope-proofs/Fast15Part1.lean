import FastSound15
open Inc
namespace D15Inc.Part1
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b6144_256 : Block Fast15.ok 6144 256 := block_of_test _ _ _ (by decide +kernel)
theorem b6400_256 : Block Fast15.ok 6400 256 := block_of_test _ _ _ (by decide +kernel)
theorem b6656_256 : Block Fast15.ok 6656 256 := block_of_test _ _ _ (by decide +kernel)
theorem b6400_512 : Block Fast15.ok 6400 512 := append b6400_256 b6656_256
theorem b6144_768 : Block Fast15.ok 6144 768 := append b6144_256 b6400_512
theorem b6912_256 : Block Fast15.ok 6912 256 := block_of_test _ _ _ (by decide +kernel)
theorem b7168_256 : Block Fast15.ok 7168 256 := block_of_test _ _ _ (by decide +kernel)
theorem b7424_256 : Block Fast15.ok 7424 256 := block_of_test _ _ _ (by decide +kernel)
theorem b7168_512 : Block Fast15.ok 7168 512 := append b7168_256 b7424_256
theorem b6912_768 : Block Fast15.ok 6912 768 := append b6912_256 b7168_512
theorem b6144_1536 : Block Fast15.ok 6144 1536 := append b6144_768 b6912_768
theorem b7680_256 : Block Fast15.ok 7680 256 := block_of_test _ _ _ (by decide +kernel)
theorem b7936_256 : Block Fast15.ok 7936 256 := block_of_test _ _ _ (by decide +kernel)
theorem b8192_256 : Block Fast15.ok 8192 256 := block_of_test _ _ _ (by decide +kernel)
theorem b7936_512 : Block Fast15.ok 7936 512 := append b7936_256 b8192_256
theorem b7680_768 : Block Fast15.ok 7680 768 := append b7680_256 b7936_512
theorem b8448_256 : Block Fast15.ok 8448 256 := block_of_test _ _ _ (by decide +kernel)
theorem b8704_256 : Block Fast15.ok 8704 256 := block_of_test _ _ _ (by decide +kernel)
theorem b8960_256 : Block Fast15.ok 8960 256 := block_of_test _ _ _ (by decide +kernel)
theorem b8704_512 : Block Fast15.ok 8704 512 := append b8704_256 b8960_256
theorem b8448_768 : Block Fast15.ok 8448 768 := append b8448_256 b8704_512
theorem b7680_1536 : Block Fast15.ok 7680 1536 := append b7680_768 b8448_768
theorem b6144_3072 : Block Fast15.ok 6144 3072 := append b6144_1536 b7680_1536
theorem b9216_256 : Block Fast15.ok 9216 256 := block_of_test _ _ _ (by decide +kernel)
theorem b9472_256 : Block Fast15.ok 9472 256 := block_of_test _ _ _ (by decide +kernel)
theorem b9728_256 : Block Fast15.ok 9728 256 := block_of_test _ _ _ (by decide +kernel)
theorem b9472_512 : Block Fast15.ok 9472 512 := append b9472_256 b9728_256
theorem b9216_768 : Block Fast15.ok 9216 768 := append b9216_256 b9472_512
theorem b9984_256 : Block Fast15.ok 9984 256 := block_of_test _ _ _ (by decide +kernel)
theorem b10240_256 : Block Fast15.ok 10240 256 := block_of_test _ _ _ (by decide +kernel)
theorem b10496_256 : Block Fast15.ok 10496 256 := block_of_test _ _ _ (by decide +kernel)
theorem b10240_512 : Block Fast15.ok 10240 512 := append b10240_256 b10496_256
theorem b9984_768 : Block Fast15.ok 9984 768 := append b9984_256 b10240_512
theorem b9216_1536 : Block Fast15.ok 9216 1536 := append b9216_768 b9984_768
theorem b10752_256 : Block Fast15.ok 10752 256 := block_of_test _ _ _ (by decide +kernel)
theorem b11008_256 : Block Fast15.ok 11008 256 := block_of_test _ _ _ (by decide +kernel)
theorem b11264_256 : Block Fast15.ok 11264 256 := block_of_test _ _ _ (by decide +kernel)
theorem b11008_512 : Block Fast15.ok 11008 512 := append b11008_256 b11264_256
theorem b10752_768 : Block Fast15.ok 10752 768 := append b10752_256 b11008_512
theorem b11520_256 : Block Fast15.ok 11520 256 := block_of_test _ _ _ (by decide +kernel)
theorem b11776_256 : Block Fast15.ok 11776 256 := block_of_test _ _ _ (by decide +kernel)
theorem b12032_256 : Block Fast15.ok 12032 256 := block_of_test _ _ _ (by decide +kernel)
theorem b11776_512 : Block Fast15.ok 11776 512 := append b11776_256 b12032_256
theorem b11520_768 : Block Fast15.ok 11520 768 := append b11520_256 b11776_512
theorem b10752_1536 : Block Fast15.ok 10752 1536 := append b10752_768 b11520_768
theorem b9216_3072 : Block Fast15.ok 9216 3072 := append b9216_1536 b10752_1536
theorem b6144_6144 : Block Fast15.ok 6144 6144 := append b6144_3072 b9216_3072
end D15Inc.Part1

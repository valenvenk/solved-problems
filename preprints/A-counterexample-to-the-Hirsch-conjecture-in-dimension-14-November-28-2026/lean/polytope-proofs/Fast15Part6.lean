import FastSound15
open Inc
namespace D15Inc.Part6
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b36864_256 : Block Fast15.ok 36864 256 := block_of_test _ _ _ (by decide +kernel)
theorem b37120_256 : Block Fast15.ok 37120 256 := block_of_test _ _ _ (by decide +kernel)
theorem b37376_256 : Block Fast15.ok 37376 256 := block_of_test _ _ _ (by decide +kernel)
theorem b37120_512 : Block Fast15.ok 37120 512 := append b37120_256 b37376_256
theorem b36864_768 : Block Fast15.ok 36864 768 := append b36864_256 b37120_512
theorem b37632_256 : Block Fast15.ok 37632 256 := block_of_test _ _ _ (by decide +kernel)
theorem b37888_256 : Block Fast15.ok 37888 256 := block_of_test _ _ _ (by decide +kernel)
theorem b38144_256 : Block Fast15.ok 38144 256 := block_of_test _ _ _ (by decide +kernel)
theorem b37888_512 : Block Fast15.ok 37888 512 := append b37888_256 b38144_256
theorem b37632_768 : Block Fast15.ok 37632 768 := append b37632_256 b37888_512
theorem b36864_1536 : Block Fast15.ok 36864 1536 := append b36864_768 b37632_768
theorem b38400_256 : Block Fast15.ok 38400 256 := block_of_test _ _ _ (by decide +kernel)
theorem b38656_256 : Block Fast15.ok 38656 256 := block_of_test _ _ _ (by decide +kernel)
theorem b38912_256 : Block Fast15.ok 38912 256 := block_of_test _ _ _ (by decide +kernel)
theorem b38656_512 : Block Fast15.ok 38656 512 := append b38656_256 b38912_256
theorem b38400_768 : Block Fast15.ok 38400 768 := append b38400_256 b38656_512
theorem b39168_256 : Block Fast15.ok 39168 256 := block_of_test _ _ _ (by decide +kernel)
theorem b39424_256 : Block Fast15.ok 39424 256 := block_of_test _ _ _ (by decide +kernel)
theorem b39680_256 : Block Fast15.ok 39680 256 := block_of_test _ _ _ (by decide +kernel)
theorem b39424_512 : Block Fast15.ok 39424 512 := append b39424_256 b39680_256
theorem b39168_768 : Block Fast15.ok 39168 768 := append b39168_256 b39424_512
theorem b38400_1536 : Block Fast15.ok 38400 1536 := append b38400_768 b39168_768
theorem b36864_3072 : Block Fast15.ok 36864 3072 := append b36864_1536 b38400_1536
theorem b39936_256 : Block Fast15.ok 39936 256 := block_of_test _ _ _ (by decide +kernel)
theorem b40192_256 : Block Fast15.ok 40192 256 := block_of_test _ _ _ (by decide +kernel)
theorem b40448_256 : Block Fast15.ok 40448 256 := block_of_test _ _ _ (by decide +kernel)
theorem b40192_512 : Block Fast15.ok 40192 512 := append b40192_256 b40448_256
theorem b39936_768 : Block Fast15.ok 39936 768 := append b39936_256 b40192_512
theorem b40704_256 : Block Fast15.ok 40704 256 := block_of_test _ _ _ (by decide +kernel)
theorem b40960_256 : Block Fast15.ok 40960 256 := block_of_test _ _ _ (by decide +kernel)
theorem b41216_256 : Block Fast15.ok 41216 256 := block_of_test _ _ _ (by decide +kernel)
theorem b40960_512 : Block Fast15.ok 40960 512 := append b40960_256 b41216_256
theorem b40704_768 : Block Fast15.ok 40704 768 := append b40704_256 b40960_512
theorem b39936_1536 : Block Fast15.ok 39936 1536 := append b39936_768 b40704_768
theorem b41472_256 : Block Fast15.ok 41472 256 := block_of_test _ _ _ (by decide +kernel)
theorem b41728_256 : Block Fast15.ok 41728 256 := block_of_test _ _ _ (by decide +kernel)
theorem b41984_256 : Block Fast15.ok 41984 256 := block_of_test _ _ _ (by decide +kernel)
theorem b41728_512 : Block Fast15.ok 41728 512 := append b41728_256 b41984_256
theorem b41472_768 : Block Fast15.ok 41472 768 := append b41472_256 b41728_512
theorem b42240_256 : Block Fast15.ok 42240 256 := block_of_test _ _ _ (by decide +kernel)
theorem b42496_256 : Block Fast15.ok 42496 256 := block_of_test _ _ _ (by decide +kernel)
theorem b42752_256 : Block Fast15.ok 42752 256 := block_of_test _ _ _ (by decide +kernel)
theorem b42496_512 : Block Fast15.ok 42496 512 := append b42496_256 b42752_256
theorem b42240_768 : Block Fast15.ok 42240 768 := append b42240_256 b42496_512
theorem b41472_1536 : Block Fast15.ok 41472 1536 := append b41472_768 b42240_768
theorem b39936_3072 : Block Fast15.ok 39936 3072 := append b39936_1536 b41472_1536
theorem b36864_6144 : Block Fast15.ok 36864 6144 := append b36864_3072 b39936_3072
end D15Inc.Part6

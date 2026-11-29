import FastSound15
open Inc
namespace D15Inc.Part2
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b12288_256 : Block Fast15.ok 12288 256 := block_of_test _ _ _ (by decide +kernel)
theorem b12544_256 : Block Fast15.ok 12544 256 := block_of_test _ _ _ (by decide +kernel)
theorem b12800_256 : Block Fast15.ok 12800 256 := block_of_test _ _ _ (by decide +kernel)
theorem b12544_512 : Block Fast15.ok 12544 512 := append b12544_256 b12800_256
theorem b12288_768 : Block Fast15.ok 12288 768 := append b12288_256 b12544_512
theorem b13056_256 : Block Fast15.ok 13056 256 := block_of_test _ _ _ (by decide +kernel)
theorem b13312_256 : Block Fast15.ok 13312 256 := block_of_test _ _ _ (by decide +kernel)
theorem b13568_256 : Block Fast15.ok 13568 256 := block_of_test _ _ _ (by decide +kernel)
theorem b13312_512 : Block Fast15.ok 13312 512 := append b13312_256 b13568_256
theorem b13056_768 : Block Fast15.ok 13056 768 := append b13056_256 b13312_512
theorem b12288_1536 : Block Fast15.ok 12288 1536 := append b12288_768 b13056_768
theorem b13824_256 : Block Fast15.ok 13824 256 := block_of_test _ _ _ (by decide +kernel)
theorem b14080_256 : Block Fast15.ok 14080 256 := block_of_test _ _ _ (by decide +kernel)
theorem b14336_256 : Block Fast15.ok 14336 256 := block_of_test _ _ _ (by decide +kernel)
theorem b14080_512 : Block Fast15.ok 14080 512 := append b14080_256 b14336_256
theorem b13824_768 : Block Fast15.ok 13824 768 := append b13824_256 b14080_512
theorem b14592_256 : Block Fast15.ok 14592 256 := block_of_test _ _ _ (by decide +kernel)
theorem b14848_256 : Block Fast15.ok 14848 256 := block_of_test _ _ _ (by decide +kernel)
theorem b15104_256 : Block Fast15.ok 15104 256 := block_of_test _ _ _ (by decide +kernel)
theorem b14848_512 : Block Fast15.ok 14848 512 := append b14848_256 b15104_256
theorem b14592_768 : Block Fast15.ok 14592 768 := append b14592_256 b14848_512
theorem b13824_1536 : Block Fast15.ok 13824 1536 := append b13824_768 b14592_768
theorem b12288_3072 : Block Fast15.ok 12288 3072 := append b12288_1536 b13824_1536
theorem b15360_256 : Block Fast15.ok 15360 256 := block_of_test _ _ _ (by decide +kernel)
theorem b15616_256 : Block Fast15.ok 15616 256 := block_of_test _ _ _ (by decide +kernel)
theorem b15872_256 : Block Fast15.ok 15872 256 := block_of_test _ _ _ (by decide +kernel)
theorem b15616_512 : Block Fast15.ok 15616 512 := append b15616_256 b15872_256
theorem b15360_768 : Block Fast15.ok 15360 768 := append b15360_256 b15616_512
theorem b16128_256 : Block Fast15.ok 16128 256 := block_of_test _ _ _ (by decide +kernel)
theorem b16384_256 : Block Fast15.ok 16384 256 := block_of_test _ _ _ (by decide +kernel)
theorem b16640_256 : Block Fast15.ok 16640 256 := block_of_test _ _ _ (by decide +kernel)
theorem b16384_512 : Block Fast15.ok 16384 512 := append b16384_256 b16640_256
theorem b16128_768 : Block Fast15.ok 16128 768 := append b16128_256 b16384_512
theorem b15360_1536 : Block Fast15.ok 15360 1536 := append b15360_768 b16128_768
theorem b16896_256 : Block Fast15.ok 16896 256 := block_of_test _ _ _ (by decide +kernel)
theorem b17152_256 : Block Fast15.ok 17152 256 := block_of_test _ _ _ (by decide +kernel)
theorem b17408_256 : Block Fast15.ok 17408 256 := block_of_test _ _ _ (by decide +kernel)
theorem b17152_512 : Block Fast15.ok 17152 512 := append b17152_256 b17408_256
theorem b16896_768 : Block Fast15.ok 16896 768 := append b16896_256 b17152_512
theorem b17664_256 : Block Fast15.ok 17664 256 := block_of_test _ _ _ (by decide +kernel)
theorem b17920_256 : Block Fast15.ok 17920 256 := block_of_test _ _ _ (by decide +kernel)
theorem b18176_256 : Block Fast15.ok 18176 256 := block_of_test _ _ _ (by decide +kernel)
theorem b17920_512 : Block Fast15.ok 17920 512 := append b17920_256 b18176_256
theorem b17664_768 : Block Fast15.ok 17664 768 := append b17664_256 b17920_512
theorem b16896_1536 : Block Fast15.ok 16896 1536 := append b16896_768 b17664_768
theorem b15360_3072 : Block Fast15.ok 15360 3072 := append b15360_1536 b16896_1536
theorem b12288_6144 : Block Fast15.ok 12288 6144 := append b12288_3072 b15360_3072
end D15Inc.Part2

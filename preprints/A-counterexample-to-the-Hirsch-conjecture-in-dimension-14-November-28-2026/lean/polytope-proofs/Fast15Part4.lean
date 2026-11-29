import FastSound15
open Inc
namespace D15Inc.Part4
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b24576_256 : Block Fast15.ok 24576 256 := block_of_test _ _ _ (by decide +kernel)
theorem b24832_256 : Block Fast15.ok 24832 256 := block_of_test _ _ _ (by decide +kernel)
theorem b25088_256 : Block Fast15.ok 25088 256 := block_of_test _ _ _ (by decide +kernel)
theorem b24832_512 : Block Fast15.ok 24832 512 := append b24832_256 b25088_256
theorem b24576_768 : Block Fast15.ok 24576 768 := append b24576_256 b24832_512
theorem b25344_256 : Block Fast15.ok 25344 256 := block_of_test _ _ _ (by decide +kernel)
theorem b25600_256 : Block Fast15.ok 25600 256 := block_of_test _ _ _ (by decide +kernel)
theorem b25856_256 : Block Fast15.ok 25856 256 := block_of_test _ _ _ (by decide +kernel)
theorem b25600_512 : Block Fast15.ok 25600 512 := append b25600_256 b25856_256
theorem b25344_768 : Block Fast15.ok 25344 768 := append b25344_256 b25600_512
theorem b24576_1536 : Block Fast15.ok 24576 1536 := append b24576_768 b25344_768
theorem b26112_256 : Block Fast15.ok 26112 256 := block_of_test _ _ _ (by decide +kernel)
theorem b26368_256 : Block Fast15.ok 26368 256 := block_of_test _ _ _ (by decide +kernel)
theorem b26624_256 : Block Fast15.ok 26624 256 := block_of_test _ _ _ (by decide +kernel)
theorem b26368_512 : Block Fast15.ok 26368 512 := append b26368_256 b26624_256
theorem b26112_768 : Block Fast15.ok 26112 768 := append b26112_256 b26368_512
theorem b26880_256 : Block Fast15.ok 26880 256 := block_of_test _ _ _ (by decide +kernel)
theorem b27136_256 : Block Fast15.ok 27136 256 := block_of_test _ _ _ (by decide +kernel)
theorem b27392_256 : Block Fast15.ok 27392 256 := block_of_test _ _ _ (by decide +kernel)
theorem b27136_512 : Block Fast15.ok 27136 512 := append b27136_256 b27392_256
theorem b26880_768 : Block Fast15.ok 26880 768 := append b26880_256 b27136_512
theorem b26112_1536 : Block Fast15.ok 26112 1536 := append b26112_768 b26880_768
theorem b24576_3072 : Block Fast15.ok 24576 3072 := append b24576_1536 b26112_1536
theorem b27648_256 : Block Fast15.ok 27648 256 := block_of_test _ _ _ (by decide +kernel)
theorem b27904_256 : Block Fast15.ok 27904 256 := block_of_test _ _ _ (by decide +kernel)
theorem b28160_256 : Block Fast15.ok 28160 256 := block_of_test _ _ _ (by decide +kernel)
theorem b27904_512 : Block Fast15.ok 27904 512 := append b27904_256 b28160_256
theorem b27648_768 : Block Fast15.ok 27648 768 := append b27648_256 b27904_512
theorem b28416_256 : Block Fast15.ok 28416 256 := block_of_test _ _ _ (by decide +kernel)
theorem b28672_256 : Block Fast15.ok 28672 256 := block_of_test _ _ _ (by decide +kernel)
theorem b28928_256 : Block Fast15.ok 28928 256 := block_of_test _ _ _ (by decide +kernel)
theorem b28672_512 : Block Fast15.ok 28672 512 := append b28672_256 b28928_256
theorem b28416_768 : Block Fast15.ok 28416 768 := append b28416_256 b28672_512
theorem b27648_1536 : Block Fast15.ok 27648 1536 := append b27648_768 b28416_768
theorem b29184_256 : Block Fast15.ok 29184 256 := block_of_test _ _ _ (by decide +kernel)
theorem b29440_256 : Block Fast15.ok 29440 256 := block_of_test _ _ _ (by decide +kernel)
theorem b29696_256 : Block Fast15.ok 29696 256 := block_of_test _ _ _ (by decide +kernel)
theorem b29440_512 : Block Fast15.ok 29440 512 := append b29440_256 b29696_256
theorem b29184_768 : Block Fast15.ok 29184 768 := append b29184_256 b29440_512
theorem b29952_256 : Block Fast15.ok 29952 256 := block_of_test _ _ _ (by decide +kernel)
theorem b30208_256 : Block Fast15.ok 30208 256 := block_of_test _ _ _ (by decide +kernel)
theorem b30464_256 : Block Fast15.ok 30464 256 := block_of_test _ _ _ (by decide +kernel)
theorem b30208_512 : Block Fast15.ok 30208 512 := append b30208_256 b30464_256
theorem b29952_768 : Block Fast15.ok 29952 768 := append b29952_256 b30208_512
theorem b29184_1536 : Block Fast15.ok 29184 1536 := append b29184_768 b29952_768
theorem b27648_3072 : Block Fast15.ok 27648 3072 := append b27648_1536 b29184_1536
theorem b24576_6144 : Block Fast15.ok 24576 6144 := append b24576_3072 b27648_3072
end D15Inc.Part4

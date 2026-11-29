import FastSound15
open Inc
namespace D15Inc.Part5
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b30720_256 : Block Fast15.ok 30720 256 := block_of_test _ _ _ (by decide +kernel)
theorem b30976_256 : Block Fast15.ok 30976 256 := block_of_test _ _ _ (by decide +kernel)
theorem b31232_256 : Block Fast15.ok 31232 256 := block_of_test _ _ _ (by decide +kernel)
theorem b30976_512 : Block Fast15.ok 30976 512 := append b30976_256 b31232_256
theorem b30720_768 : Block Fast15.ok 30720 768 := append b30720_256 b30976_512
theorem b31488_256 : Block Fast15.ok 31488 256 := block_of_test _ _ _ (by decide +kernel)
theorem b31744_256 : Block Fast15.ok 31744 256 := block_of_test _ _ _ (by decide +kernel)
theorem b32000_256 : Block Fast15.ok 32000 256 := block_of_test _ _ _ (by decide +kernel)
theorem b31744_512 : Block Fast15.ok 31744 512 := append b31744_256 b32000_256
theorem b31488_768 : Block Fast15.ok 31488 768 := append b31488_256 b31744_512
theorem b30720_1536 : Block Fast15.ok 30720 1536 := append b30720_768 b31488_768
theorem b32256_256 : Block Fast15.ok 32256 256 := block_of_test _ _ _ (by decide +kernel)
theorem b32512_256 : Block Fast15.ok 32512 256 := block_of_test _ _ _ (by decide +kernel)
theorem b32768_256 : Block Fast15.ok 32768 256 := block_of_test _ _ _ (by decide +kernel)
theorem b32512_512 : Block Fast15.ok 32512 512 := append b32512_256 b32768_256
theorem b32256_768 : Block Fast15.ok 32256 768 := append b32256_256 b32512_512
theorem b33024_256 : Block Fast15.ok 33024 256 := block_of_test _ _ _ (by decide +kernel)
theorem b33280_256 : Block Fast15.ok 33280 256 := block_of_test _ _ _ (by decide +kernel)
theorem b33536_256 : Block Fast15.ok 33536 256 := block_of_test _ _ _ (by decide +kernel)
theorem b33280_512 : Block Fast15.ok 33280 512 := append b33280_256 b33536_256
theorem b33024_768 : Block Fast15.ok 33024 768 := append b33024_256 b33280_512
theorem b32256_1536 : Block Fast15.ok 32256 1536 := append b32256_768 b33024_768
theorem b30720_3072 : Block Fast15.ok 30720 3072 := append b30720_1536 b32256_1536
theorem b33792_256 : Block Fast15.ok 33792 256 := block_of_test _ _ _ (by decide +kernel)
theorem b34048_256 : Block Fast15.ok 34048 256 := block_of_test _ _ _ (by decide +kernel)
theorem b34304_256 : Block Fast15.ok 34304 256 := block_of_test _ _ _ (by decide +kernel)
theorem b34048_512 : Block Fast15.ok 34048 512 := append b34048_256 b34304_256
theorem b33792_768 : Block Fast15.ok 33792 768 := append b33792_256 b34048_512
theorem b34560_256 : Block Fast15.ok 34560 256 := block_of_test _ _ _ (by decide +kernel)
theorem b34816_256 : Block Fast15.ok 34816 256 := block_of_test _ _ _ (by decide +kernel)
theorem b35072_256 : Block Fast15.ok 35072 256 := block_of_test _ _ _ (by decide +kernel)
theorem b34816_512 : Block Fast15.ok 34816 512 := append b34816_256 b35072_256
theorem b34560_768 : Block Fast15.ok 34560 768 := append b34560_256 b34816_512
theorem b33792_1536 : Block Fast15.ok 33792 1536 := append b33792_768 b34560_768
theorem b35328_256 : Block Fast15.ok 35328 256 := block_of_test _ _ _ (by decide +kernel)
theorem b35584_256 : Block Fast15.ok 35584 256 := block_of_test _ _ _ (by decide +kernel)
theorem b35840_256 : Block Fast15.ok 35840 256 := block_of_test _ _ _ (by decide +kernel)
theorem b35584_512 : Block Fast15.ok 35584 512 := append b35584_256 b35840_256
theorem b35328_768 : Block Fast15.ok 35328 768 := append b35328_256 b35584_512
theorem b36096_256 : Block Fast15.ok 36096 256 := block_of_test _ _ _ (by decide +kernel)
theorem b36352_256 : Block Fast15.ok 36352 256 := block_of_test _ _ _ (by decide +kernel)
theorem b36608_256 : Block Fast15.ok 36608 256 := block_of_test _ _ _ (by decide +kernel)
theorem b36352_512 : Block Fast15.ok 36352 512 := append b36352_256 b36608_256
theorem b36096_768 : Block Fast15.ok 36096 768 := append b36096_256 b36352_512
theorem b35328_1536 : Block Fast15.ok 35328 1536 := append b35328_768 b36096_768
theorem b33792_3072 : Block Fast15.ok 33792 3072 := append b33792_1536 b35328_1536
theorem b30720_6144 : Block Fast15.ok 30720 6144 := append b30720_3072 b33792_3072
end D15Inc.Part5

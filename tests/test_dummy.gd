extends GutTest

func test_smoke():
	assert_true(true, "Smoke test should always pass")

func test_balance_constants():
	assert_eq(Balance.MEMORY_SIZE, 4096, "Memory size must be 4096")
	assert_eq(Balance.DEFAULT_OP_BUDGET, 300, "Default tick budget must be 300")

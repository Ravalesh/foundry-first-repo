-include .env

build:; forge build

deploy-sepolia:
	forge script script/DeployFundMe.s.sol:DeployFundMe --rpc-url $(SEPOLIA_RPC_URL) --broadcast \
	--account metamaskAccount1 --sender 0x97938e90C22676b259c61298893bC09320635da6 --verify \
	--etherscan-api-key $(ETHERSCAN_API_KEY) -vvvv
//SPDX License-Identifier : MIT
pragma solidity ^0.8.18;

import {DecentralizedStableCoin} from "src/DecentralizedStableCoin.sol";
import {ReentrancyGuard} from "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
contract DSCEngine is ReentrancyGuard {
    //////////////
    // Errors //
    //////////////
    error DSCEngine__NeedsMoreThanZero();
    error DSCEngine__TokenAddressesAndPriceFeedAddressesMustBeSameLength();
    error DSCEngine__TokenNotAllowed();
    error DSCEngine__TransferFailed();

    /////////////////////
    // State Variables  //
    /////////////////////

    mapping(address user => mapping(address token => uint256 amunt))
        private s_collateralDeposited;
    mapping(address token => address priceFeed) private s_priceFeeds;
    DecentralizedStableCoin private immutable i_dsc;
    mapping(address user => uint256 amountDscMinted) private s_DSCMinted;
    address[] private s_collateralTokens;
    //////////////
    // Events //
    //////////////
    event CollateralDeposited(
        address indexed user,
        address indexed token,
        uint256 indexed amount
    );

    /////////////////
    // Modifiers   //
    ////////////////

    modifier moreThanZero(uint256 amount) {
        if (amount == 0) {
            revert DSCEngine__NeedsMoreThanZero();
        }
        _;
    }

    modifier isAllowedToken(address token) {
        if (s_priceFeeds[token] == address(0)) {
            revert DSCEngine__TokenNotAllowed();
        }
        _;
    }
    ////////////////
    // Functions   //
    ////////////////

    constructor(
        address[] memory tokenAddresses,
        address[] memory priceFeedAddresses,
        address dscAddress
    ) {
        if (tokenAddresses.length != priceFeedAddresses.length) {
            revert DSCEngine__TokenAddressesAndPriceFeedAddressesMustBeSameLength();
        }

        for (uint256 i = 0; i < tokenAddresses.length; i++) {
            s_priceFeeds[tokenAddresses[i]] = priceFeedAddresses[i];
            s_collateralTokens.push(tokenAddresses[i]);
        }
        i_dsc = DecentralizedStableCoin(dscAddress);
    }

    //////////////////////////
    // External Functions   //
    /////////////////////////
    function depositCollateralAndMintDsc() external {}

    /*
     * @notice follows CEI(check,effect,interactions)
     * @param tokenCollateralAddress The address of token to deposit as colleteral
     * @param amountCollateral The amount of collateral to deposit
     */

    function depositCollateral(
        address tokenCollateralAddress,
        uint256 amountCollateral
    )
        external
        moreThanZero(amountCollateral)
        isAllowedToken(tokenCollateralAddress)
        nonReentrant
    {
        s_collateralDeposited[msg.sender][
            tokenCollateralAddress
        ] += amountCollateral;
        emit CollateralDeposited(
            msg.sender,
            tokenCollateralAddress,
            amountCollateral
        );
        bool success = IERC20(tokenCollateralAddress).transferFrom(
            msg.sender,
            address(this),
            amountCollateral
        );
        if (!success) {
            revert DSCEngine__TransferFailed();
        }
    }

    function redeemCollateralForDsc() external {}
    function redeemCollateral() external {}

    /*
     * @notice follows CEI(check,effect,interactions)
     * @param amountDscToMint The amount of decentralized stablecoun to mint
     * @notice they must have more collateral value than the minimum threshold
     */

    function mintDsc(
        uint256 amountDscToMint
    ) external moreThanZero(amountDscToMint) nonReentrant {
        s_DSCMinted[msg.sender] += amountDscToMint;
        _revertHealthFactorIsBroken(msg.sender);
    }
    function burnDsc() external {}
    function liquidate() external {}
    function getHealthFactor() external view {}

    ///////////////////////////////////
    // Private & Internal View Functions  //
    //////////////////////////////////

    /*
     * Returns how close to liquidation a user is
     * If a user goes below 1, then they can get liquidated
     *
     */
    function _getAccountInformation(
        address user
    )
        private
        view
        returns (uint256 totalDscMinted, uint256 collateralValueInUsd)
    {
        totalDscMinted = s_DSCMinted[user];
        collateralValueInUsd = getAccountCollateralValue(user);
    }
    function _healthFactor(address user) private view returns (uint256) {
        //total DSC minted
        // total collateral VALUE
        (
            uint256 totalDscMinted,
            uint256 collateralValueInUsd
        ) = _getAccountInformation(user);
    }
    function _revertHealthFactorIsBroken(address user) internal view {}

    ///////////////////////////////////
    // Public & External View Functions  //
    //////////////////////////////////

    function getAccountCollateralValue(
        address user
    ) public view returns (uint256) {
        for(uint256 i=0;  i<s_collateralTokens.length; i++){
                address token = s_collateralTokens[i];
                uint256 amount = s_collateralDeposited[user][token];
                totalCollateralValueInUsd +=
        }
    }
    
}

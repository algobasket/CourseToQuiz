"""Extra Cryptocurrency courses for the demo catalog.

Keep Cryptocurrency Essentials in generate_catalog_seed.py.
This module adds 23 more so the category has 24 courses in total.
"""

from __future__ import annotations

# (title, slug, category_name)
CRYPTO_EXTRA_COURSES: list[tuple[str, str, str]] = [
    ("Bitcoin Basics", "bitcoinbasics", "crypto"),
    ("Ethereum Fundamentals", "ethereumfundamentals", "crypto"),
    ("Crypto Wallets and Keys", "cryptowalletskeys", "crypto"),
    ("Stablecoins Explained", "stablecoinsexplained", "crypto"),
    ("Crypto Trading Basics", "cryptotradingbasics", "crypto"),
    ("DeFi Introduction", "defiintroduction", "crypto"),
    ("NFT Fundamentals", "nftfundamentals", "crypto"),
    ("Crypto Smart Contracts", "cryptosmartcontracts", "crypto"),
    ("Crypto Mining Basics", "cryptominingbasics", "crypto"),
    ("Proof of Stake Essentials", "proofofstake", "crypto"),
    ("Crypto Security Practices", "cryptosecurity", "crypto"),
    ("Tokenomics Basics", "tokenomicsbasics", "crypto"),
    ("Crypto Exchanges", "cryptoexchanges", "crypto"),
    ("Layer 2 Scaling", "layer2scaling", "crypto"),
    ("Crypto Regulation Overview", "cryptoregulation", "crypto"),
    ("On-Chain Analysis", "onchainanalysis", "crypto"),
    ("Crypto Payments", "cryptopayments", "crypto"),
    ("DAO Governance", "daogovernance", "crypto"),
    ("Tokens and Meme Coins", "tokensmemecoins", "crypto"),
    ("Crypto Tax Basics", "cryptotaxbasics", "crypto"),
    ("Hardware Wallets", "hardwarewallets", "crypto"),
    ("Cross-Chain Bridges", "crosschainbridges", "crypto"),
    ("Web3 Identity", "web3identity", "crypto"),
]

# Five Cryptocurrency courses marked trending, including the existing Essentials course
# and well-known topics such as Bitcoin and Ethereum.
CRYPTO_TRENDING_SLUGS: tuple[str, ...] = (
    "cryptoessentials",
    "bitcoinbasics",
    "ethereumfundamentals",
    "stablecoinsexplained",
    "cryptowalletskeys",
)

# Per course: list of (question, level, [(option, is_answer), ...])
CRYPTO_EXTRA_QUESTIONS: dict[str, list[tuple[str, str, list[tuple[str, int]]]]] = {
    "bitcoinbasics": [
        (
            "What is the smallest unit of bitcoin called?",
            "easy",
            [("A satoshi", 1), ("A gwei", 0), ("A wei", 0)],
        ),
        (
            "About how often is a new Bitcoin block typically found?",
            "easy",
            [("About every 10 minutes", 1), ("Every second", 0), ("Once a year", 0)],
        ),
        (
            "What is the Bitcoin supply cap?",
            "easy",
            [("21 million", 1), ("100 million", 0), ("There is no cap", 0)],
        ),
        (
            "What does a Bitcoin halving reduce?",
            "medium",
            [("The block subsidy paid to miners", 1), ("The number of wallets", 0), ("The size of every address", 0)],
        ),
        (
            "Which consensus method does Bitcoin use?",
            "medium",
            [("Proof of work", 1), ("Proof of stake only", 0), ("Proof of authority only", 0)],
        ),
    ],
    "ethereumfundamentals": [
        (
            "What is Ether used for on Ethereum?",
            "easy",
            [("Paying transaction fees and transferring value", 1), ("Printing paper receipts", 0), ("Formatting disks", 0)],
        ),
        (
            "What is the native currency of Ethereum?",
            "easy",
            [("ETH", 1), ("BTC", 0), ("XRP", 0)],
        ),
        (
            "Ethereum accounts can hold what besides ETH?",
            "easy",
            [("Tokens and contract state", 1), ("Only JPEG files", 0), ("Only email inboxes", 0)],
        ),
        (
            "What is gas on Ethereum?",
            "medium",
            [("The fee unit for computation", 1), ("A type of mining hardware", 0), ("A wallet brand", 0)],
        ),
        (
            "After the Merge, Ethereum consensus is based on what?",
            "medium",
            [("Proof of stake", 1), ("Proof of work only", 0), ("Proof of storage only", 0)],
        ),
    ],
    "cryptowalletskeys": [
        (
            "A seed phrase is used to do what?",
            "easy",
            [("Recover a wallet's keys", 1), ("Mine the next block", 0), ("Set a token price", 0)],
        ),
        (
            "Who should see a wallet private key?",
            "easy",
            [("Only the wallet owner", 1), ("Anyone on a public explorer", 0), ("Every exchange user", 0)],
        ),
        (
            "A public address can be shared to do what?",
            "easy",
            [("Receive cryptocurrency", 1), ("Spend funds without a signature", 0), ("Reset the blockchain", 0)],
        ),
        (
            "A non-custodial wallet means the user controls what?",
            "medium",
            [("The private keys", 1), ("The exchange's bank account", 0), ("The mining difficulty", 0)],
        ),
        (
            "Why should a seed phrase be stored offline?",
            "medium",
            [("Anyone with it can control the funds", 1), ("It expires after one hour", 0), ("It is only a username", 0)],
        ),
    ],
    "stablecoinsexplained": [
        (
            "A stablecoin is designed to do what?",
            "easy",
            [("Track a more stable value, often a fiat currency", 1), ("Always double in price daily", 0), ("Replace internet DNS", 0)],
        ),
        (
            "Which asset is a common stablecoin peg?",
            "easy",
            [("The US dollar", 1), ("A random meme image", 0), ("GPU clock speed", 0)],
        ),
        (
            "Fiat-backed stablecoins typically hold what?",
            "medium",
            [("Reserves such as cash or cash equivalents", 1), ("Only empty smart contracts", 0), ("Unrelated video game items", 0)],
        ),
        (
            "An algorithmic stablecoin tries to keep its peg by doing what?",
            "medium",
            [("Adjusting supply with on-chain rules", 1), ("Turning off the blockchain", 0), ("Deleting all wallets", 0)],
        ),
        (
            "Why do traders use stablecoins?",
            "easy",
            [("To hold value without leaving crypto rails", 1), ("To increase mining difficulty", 0), ("To disable wallets", 0)],
        ),
    ],
    "cryptotradingbasics": [
        (
            "A market order fills at what price?",
            "easy",
            [("The best available current price", 1), ("A price chosen only next year", 0), ("Zero by default", 0)],
        ),
        (
            "A limit order waits until what happens?",
            "easy",
            [("The market reaches the chosen price", 1), ("The blockchain shuts down", 0), ("A wallet seed is published", 0)],
        ),
        (
            "What does trading volume measure?",
            "easy",
            [("How much of an asset was traded", 1), ("The color of a chart", 0), ("The length of a seed phrase", 0)],
        ),
        (
            "Slippage in a trade means what?",
            "medium",
            [("The fill price differs from the expected price", 1), ("The wallet is deleted", 0), ("A block is skipped forever", 0)],
        ),
        (
            "Dollar-cost averaging means buying how?",
            "medium",
            [("Fixed amounts on a schedule", 1), ("Only at the all-time high", 0), ("Only with borrowed hardware", 0)],
        ),
    ],
    "defiintroduction": [
        (
            "DeFi stands for what?",
            "easy",
            [("Decentralized finance", 1), ("Default file index", 0), ("Digital film archive", 0)],
        ),
        (
            "A DeFi lending pool lets users do what?",
            "easy",
            [("Supply assets and borrow against collateral", 1), ("Print physical coins", 0), ("Edit DNS records", 0)],
        ),
        (
            "An automated market maker prices trades using what?",
            "medium",
            [("A formula based on pool reserves", 1), ("A phone call to a broker", 0), ("A paper order book only", 0)],
        ),
        (
            "Impermanent loss can happen when doing what?",
            "medium",
            [("Providing liquidity as token prices change", 1), ("Turning off a monitor", 0), ("Reading a whitepaper", 0)],
        ),
        (
            "Yield in DeFi usually comes from what?",
            "easy",
            [("Fees, interest, or token incentives", 1), ("A government salary", 0), ("Free electricity", 0)],
        ),
    ],
    "nftfundamentals": [
        (
            "NFT stands for what?",
            "easy",
            [("Non-fungible token", 1), ("New file transfer", 0), ("Network firewall tool", 0)],
        ),
        (
            "Non-fungible means each token is what?",
            "easy",
            [("Unique and not interchangeable one-for-one", 1), ("Identical to every other coin", 0), ("Always worth one dollar", 0)],
        ),
        (
            "An NFT often points to what?",
            "easy",
            [("Metadata such as an image or collectible record", 1), ("A private key printed on paper", 0), ("A bank routing number", 0)],
        ),
        (
            "Owning an NFT typically means you own what?",
            "medium",
            [("The token record, not necessarily full copyright", 1), ("The entire blockchain", 0), ("Every copy of the image file", 0)],
        ),
        (
            "Which standard is common for Ethereum NFTs?",
            "medium",
            [("ERC-721", 1), ("HTTP-404", 0), ("SMTP-25", 0)],
        ),
    ],
    "cryptosmartcontracts": [
        (
            "A crypto smart contract is what?",
            "easy",
            [("Code that runs on a blockchain", 1), ("A signed paper lease only", 0), ("A browser bookmark", 0)],
        ),
        (
            "Once deployed, many smart contracts are hard to change because of what?",
            "medium",
            [("On-chain immutability", 1), ("Slow monitor refresh", 0), ("Missing USB ports", 0)],
        ),
        (
            "Calling a contract function usually requires what?",
            "easy",
            [("A signed transaction and a fee", 1), ("A printed invoice", 0), ("A BIOS update", 0)],
        ),
        (
            "Solidity is commonly used to write contracts for which network?",
            "easy",
            [("Ethereum", 1), ("A home Wi-Fi router", 0), ("A spreadsheet app", 0)],
        ),
        (
            "A contract audit looks for what?",
            "medium",
            [("Security bugs and risky logic", 1), ("Faster screen brightness", 0), ("Shorter wallet names", 0)],
        ),
    ],
    "cryptominingbasics": [
        (
            "Crypto mining in proof of work does what?",
            "easy",
            [("Competes to add the next valid block", 1), ("Prints paper certificates", 0), ("Deletes old wallets", 0)],
        ),
        (
            "Miners spend what to find a valid block hash?",
            "easy",
            [("Computing work and electricity", 1), ("Only email passwords", 0), ("Only social media likes", 0)],
        ),
        (
            "Hash rate measures what?",
            "medium",
            [("How many hashes are tried per second", 1), ("The dollar price of a coin", 0), ("The length of a username", 0)],
        ),
        (
            "A mining pool combines what?",
            "easy",
            [("Hash power from many miners", 1), ("Unrelated email inboxes", 0), ("Offline seed phrases", 0)],
        ),
        (
            "When difficulty rises, miners generally need what?",
            "medium",
            [("More work to find a valid block", 1), ("Fewer confirmations forever", 0), ("No electricity", 0)],
        ),
    ],
    "proofofstake": [
        (
            "In proof of stake, validators are chosen based mainly on what?",
            "easy",
            [("Staked coins", 1), ("CPU clock speed only", 0), ("Email inbox size", 0)],
        ),
        (
            "Staking means doing what with tokens?",
            "easy",
            [("Locking or bonding them to help secure the network", 1), ("Printing them as posters", 0), ("Deleting them from every wallet", 0)],
        ),
        (
            "A validator that misbehaves can lose stake through what?",
            "medium",
            [("Slashing", 1), ("Airdropping extra coins", 0), ("Raising the monitor refresh rate", 0)],
        ),
        (
            "Delegated staking lets a holder do what?",
            "medium",
            [("Assign stake to a validator", 1), ("Mine with a GPU farm only", 0), ("Turn off the blockchain", 0)],
        ),
        (
            "Proof of stake generally uses less of what than proof of work?",
            "easy",
            [("Electricity", 1), ("Internet addresses", 0), ("Token tickers", 0)],
        ),
    ],
    "cryptosecurity": [
        (
            "A phishing site may try to steal what?",
            "easy",
            [("Seed phrases or login details", 1), ("The color of a chart", 0), ("Public block heights only", 0)],
        ),
        (
            "Why verify a receive address carefully?",
            "easy",
            [("Crypto transfers are usually irreversible", 1), ("Addresses expire every minute", 0), ("Explorers rewrite history", 0)],
        ),
        (
            "Two-factor authentication adds what?",
            "easy",
            [("A second proof besides a password", 1), ("A larger monitor", 0), ("A new token ticker", 0)],
        ),
        (
            "Approving an unlimited token allowance can let a contract do what?",
            "medium",
            [("Move those tokens later", 1), ("Change your legal name", 0), ("Increase internet speed", 0)],
        ),
        (
            "A hardware wallet helps by doing what?",
            "medium",
            [("Keeping keys off an everyday computer", 1), ("Mining every coin automatically", 0), ("Publishing seed phrases", 0)],
        ),
    ],
    "tokenomicsbasics": [
        (
            "Tokenomics describes what?",
            "easy",
            [("How a token is issued, used, and distributed", 1), ("How to solder a GPU", 0), ("How to format a USB drive", 0)],
        ),
        (
            "Circulating supply is what?",
            "easy",
            [("Tokens currently available in the market", 1), ("The number of wallet apps", 0), ("The count of block explorers", 0)],
        ),
        (
            "A token unlock can affect price because it does what?",
            "medium",
            [("Adds previously locked tokens to circulation", 1), ("Deletes the blockchain", 0), ("Turns off validators", 0)],
        ),
        (
            "Inflationary token issuance means what?",
            "medium",
            [("New tokens are created over time", 1), ("All tokens are burned immediately", 0), ("Wallets stop working", 0)],
        ),
        (
            "A token burn does what?",
            "easy",
            [("Removes tokens from circulation", 1), ("Creates unlimited new coins", 0), ("Resets every password", 0)],
        ),
    ],
    "cryptoexchanges": [
        (
            "A centralized exchange typically holds what for users?",
            "easy",
            [("Custody of deposited funds", 1), ("The user's house keys", 0), ("The Bitcoin genesis block", 0)],
        ),
        (
            "An order book lists what?",
            "easy",
            [("Buy and sell orders at different prices", 1), ("Only wallet seed phrases", 0), ("Only mining hardware serials", 0)],
        ),
        (
            "A decentralized exchange usually settles trades how?",
            "medium",
            [("On-chain through smart contracts", 1), ("By mailing paper checks", 0), ("By editing a spreadsheet offline", 0)],
        ),
        (
            "KYC on an exchange means the platform does what?",
            "medium",
            [("Verifies customer identity", 1), ("Deletes all trade history", 0), ("Mines blocks for users", 0)],
        ),
        (
            "Withdrawing from an exchange sends coins where?",
            "easy",
            [("To a wallet address you control or choose", 1), ("Back to the genesis address only", 0), ("Into the exchange logo file", 0)],
        ),
    ],
    "layer2scaling": [
        (
            "A layer 2 network is built to do what?",
            "easy",
            [("Process activity above a base chain", 1), ("Replace electricity with paper", 0), ("Delete layer 1 forever", 0)],
        ),
        (
            "Rollups bundle transactions and post what to layer 1?",
            "medium",
            [("A compressed summary or proof", 1), ("Every user's seed phrase", 0), ("A screenshot of a chart", 0)],
        ),
        (
            "Why use a layer 2 for payments?",
            "easy",
            [("Lower fees and faster confirmation", 1), ("To disable wallets", 0), ("To stop all transfers", 0)],
        ),
        (
            "An optimistic rollup assumes transactions are valid unless what?",
            "medium",
            [("Someone submits a fraud proof", 1), ("A miner prints a receipt", 0), ("The user closes a browser tab", 0)],
        ),
        (
            "Bridging to a layer 2 moves assets how?",
            "easy",
            [("From the base chain onto the layer 2", 1), ("Into a paper notebook only", 0), ("Out of every wallet permanently", 0)],
        ),
    ],
    "cryptoregulation": [
        (
            "Crypto regulation often focuses on what?",
            "easy",
            [("Consumer protection, tax, and illicit finance", 1), ("Monitor brightness settings", 0), ("Font licensing only", 0)],
        ),
        (
            "A money transmitter rule may require an exchange to do what?",
            "medium",
            [("Register and follow compliance duties", 1), ("Publish every private key", 0), ("Stop using the internet", 0)],
        ),
        (
            "Securities rules may apply when a token is sold how?",
            "medium",
            [("As an investment contract in some cases", 1), ("Only as a video game skin", 0), ("Only as a wallpaper", 0)],
        ),
        (
            "Sanctions screening helps platforms avoid what?",
            "easy",
            [("Dealing with prohibited parties", 1), ("Updating wallet software", 0), ("Reading a whitepaper", 0)],
        ),
        (
            "Travel-rule style requirements share what between providers?",
            "medium",
            [("Originator and beneficiary information", 1), ("GPU temperature logs", 0), ("Chart color themes", 0)],
        ),
    ],
    "onchainanalysis": [
        (
            "A block explorer lets you inspect what?",
            "easy",
            [("Public transactions and addresses", 1), ("Private keys of every user", 0), ("Offline seed phrases", 0)],
        ),
        (
            "On-chain analysis studies what?",
            "easy",
            [("Public ledger activity", 1), ("Private email inboxes", 0), ("Unrelated weather data only", 0)],
        ),
        (
            "A transaction hash uniquely identifies what?",
            "easy",
            [("A specific transaction", 1), ("A user's legal name", 0), ("A wallet PIN", 0)],
        ),
        (
            "Exchange inflow of coins can be a signal of what?",
            "medium",
            [("Tokens moving toward trading venues", 1), ("A monitor being unplugged", 0), ("A seed phrase being created", 0)],
        ),
        (
            "Confirmations show what about a transaction?",
            "medium",
            [("How deeply it is buried in later blocks", 1), ("The sender's home address", 0), ("The wallet brand", 0)],
        ),
    ],
    "cryptopayments": [
        (
            "A crypto payment sends value how?",
            "easy",
            [("By broadcasting a signed transfer", 1), ("By mailing a paper coin", 0), ("By changing a website color", 0)],
        ),
        (
            "Merchants may wait for confirmations to reduce what risk?",
            "medium",
            [("A payment being reversed or replaced", 1), ("The logo looking blurry", 0), ("The chart using too many colors", 0)],
        ),
        (
            "A payment invoice often includes what?",
            "easy",
            [("Amount, address, and sometimes an expiry", 1), ("The payer's seed phrase", 0), ("The miner's home address", 0)],
        ),
        (
            "Lightning-style payments aim to make bitcoin transfers what?",
            "medium",
            [("Faster and cheaper for small amounts", 1), ("Impossible to confirm", 0), ("Dependent on paper mail", 0)],
        ),
        (
            "Why quote a crypto price at payment time?",
            "easy",
            [("The coin's market value can change quickly", 1), ("Addresses expire in one second", 0), ("Wallets cannot show balances", 0)],
        ),
    ],
    "daogovernance": [
        (
            "DAO stands for what?",
            "easy",
            [("Decentralized autonomous organization", 1), ("Digital audio output", 0), ("Disk allocation order", 0)],
        ),
        (
            "DAO members often vote with what?",
            "easy",
            [("Governance tokens", 1), ("Paper ballots mailed to miners", 0), ("Monitor serial numbers", 0)],
        ),
        (
            "A governance proposal can change what?",
            "medium",
            [("Treasury spending or protocol parameters", 1), ("The laws of physics", 0), ("A user's legal name", 0)],
        ),
        (
            "Quorum in a DAO vote means what?",
            "medium",
            [("The minimum participation needed", 1), ("The color of the logo", 0), ("The length of a private key", 0)],
        ),
        (
            "On-chain governance records votes where?",
            "easy",
            [("On the blockchain", 1), ("Only in a private notebook", 0), ("In a browser cache", 0)],
        ),
    ],
    "tokensmemecoins": [
        (
            "An ERC-20 token on Ethereum is what?",
            "easy",
            [("A fungible token that follows a common standard", 1), ("A unique NFT only", 0), ("A type of mining chip", 0)],
        ),
        (
            "A meme coin is often driven mainly by what?",
            "easy",
            [("Community hype and speculation", 1), ("A guaranteed bank deposit rate", 0), ("A fixed electricity price", 0)],
        ),
        (
            "Creating a token on an existing chain usually requires what?",
            "medium",
            [("Deploying or using a token contract", 1), ("Building a new internet", 0), ("Replacing all wallets", 0)],
        ),
        (
            "Low liquidity in a meme coin can cause what?",
            "medium",
            [("Large price moves on modest trades", 1), ("Instant bank insurance", 0), ("Zero transaction fees forever", 0)],
        ),
        (
            "Why check a token contract before buying?",
            "easy",
            [("To avoid fakes or malicious contracts", 1), ("To change the blockchain logo", 0), ("To increase monitor size", 0)],
        ),
    ],
    "cryptotaxbasics": [
        (
            "Selling crypto for fiat can create what?",
            "easy",
            [("A taxable gain or loss", 1), ("A new blockchain", 0), ("A free mining rig", 0)],
        ),
        (
            "Cost basis is used to calculate what?",
            "easy",
            [("Gain or loss on a disposal", 1), ("The next block hash", 0), ("A wallet color theme", 0)],
        ),
        (
            "Swapping one coin for another may be treated how in some places?",
            "medium",
            [("As a taxable disposal", 1), ("As a free bank transfer with no record", 0), ("As deleting the ledger", 0)],
        ),
        (
            "Keeping trade records helps with what?",
            "easy",
            [("Reporting gains, losses, and income", 1), ("Increasing hash rate", 0), ("Hiding a seed phrase", 0)],
        ),
        (
            "Staking rewards may be treated as what in some tax systems?",
            "medium",
            [("Income when received", 1), ("A password reset", 0), ("A hardware warranty", 0)],
        ),
    ],
    "hardwarewallets": [
        (
            "A hardware wallet keeps private keys where?",
            "easy",
            [("On a dedicated offline device", 1), ("In a public block explorer", 0), ("On a social media profile", 0)],
        ),
        (
            "Signing on a hardware wallet usually requires what?",
            "easy",
            [("Physical confirmation on the device", 1), ("Publishing the seed phrase", 0), ("Turning off the blockchain", 0)],
        ),
        (
            "Why buy a hardware wallet from a trusted source?",
            "medium",
            [("A tampered device can steal funds", 1), ("It changes coin prices", 0), ("It deletes old blocks", 0)],
        ),
        (
            "The recovery seed for a hardware wallet should be stored how?",
            "medium",
            [("Offline and privately", 1), ("In a public tweet", 0), ("In an exchange chat", 0)],
        ),
        (
            "A hardware wallet still needs what to broadcast a transaction?",
            "easy",
            [("A connected app or computer", 1), ("A printed newspaper", 0), ("A mining pool contract", 0)],
        ),
    ],
    "crosschainbridges": [
        (
            "A cross-chain bridge moves assets between what?",
            "easy",
            [("Different blockchains", 1), ("Two folders on one laptop", 0), ("A keyboard and a mouse", 0)],
        ),
        (
            "A lock-and-mint bridge typically does what?",
            "medium",
            [("Locks tokens on one chain and mints a representation on another", 1), ("Deletes both chains", 0), ("Prints paper receipts", 0)],
        ),
        (
            "Bridge risk includes what?",
            "medium",
            [("Smart contract bugs or validator compromise", 1), ("A larger monitor", 0), ("A longer username", 0)],
        ),
        (
            "Wrapped tokens represent what?",
            "easy",
            [("An asset from another chain", 1), ("A physical coin in plastic", 0), ("A deleted wallet", 0)],
        ),
        (
            "Why might a user bridge funds?",
            "easy",
            [("To use apps or liquidity on another network", 1), ("To erase transaction history", 0), ("To disable confirmations", 0)],
        ),
    ],
    "web3identity": [
        (
            "A wallet address can act as what in Web3 apps?",
            "easy",
            [("A public account identifier", 1), ("A government passport number", 0), ("A home street address", 0)],
        ),
        (
            "Sign-in with a wallet usually asks the user to do what?",
            "easy",
            [("Sign a message with the wallet key", 1), ("Publish the seed phrase", 0), ("Send all funds to the site", 0)],
        ),
        (
            "An ENS-style name maps a readable name to what?",
            "medium",
            [("A wallet address", 1), ("A mining pool password", 0), ("A bank PIN", 0)],
        ),
        (
            "Why avoid signing unknown wallet messages?",
            "medium",
            [("A signature can authorize unexpected actions", 1), ("It changes the weather", 0), ("It reformats the disk", 0)],
        ),
        (
            "On-chain reputation systems may use what?",
            "easy",
            [("Public activity linked to an address", 1), ("Private seed phrases", 0), ("Offline paper IDs only", 0)],
        ),
    ],
}

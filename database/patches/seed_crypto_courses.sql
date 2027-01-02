-- Add Cryptocurrency catalog courses, quiz rows, and trending flags.
-- Non-destructive: does not drop users, courses, or quiz attempts.
-- Safe to run more than once.
USE course2quiz;

SET @db := DATABASE();

SET @course_trending := (
  SELECT COUNT(*)
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db
    AND TABLE_NAME = 'course'
    AND COLUMN_NAME = 'trending'
);
SET @course_sql := IF(
  @course_trending = 0,
  'ALTER TABLE course ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',
  'SELECT 1'
);
PREPARE course_stmt FROM @course_sql;
EXECUTE course_stmt;
DEALLOCATE PREPARE course_stmt;

SET @category_trending := (
  SELECT COUNT(*)
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db
    AND TABLE_NAME = 'category'
    AND COLUMN_NAME = 'trending'
);
SET @category_sql := IF(
  @category_trending = 0,
  'ALTER TABLE category ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',
  'SELECT 1'
);
PREPARE category_stmt FROM @category_sql;
EXECUTE category_stmt;
DEALLOCATE PREPARE category_stmt;

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Bitcoin Basics', 'bitcoinbasics', c.id, 'assets/img/course/bitcoinbasics_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'bitcoinbasics');

UPDATE course
SET image_link = 'assets/img/course/bitcoinbasics_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'bitcoinbasics'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/bitcoinbasics_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Ethereum Fundamentals', 'ethereumfundamentals', c.id, 'assets/img/course/ethereumfundamentals_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'ethereumfundamentals');

UPDATE course
SET image_link = 'assets/img/course/ethereumfundamentals_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'ethereumfundamentals'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/ethereumfundamentals_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Crypto Wallets and Keys', 'cryptowalletskeys', c.id, 'assets/img/course/cryptowalletskeys_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'cryptowalletskeys');

UPDATE course
SET image_link = 'assets/img/course/cryptowalletskeys_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'cryptowalletskeys'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/cryptowalletskeys_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Stablecoins Explained', 'stablecoinsexplained', c.id, 'assets/img/course/stablecoinsexplained_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'stablecoinsexplained');

UPDATE course
SET image_link = 'assets/img/course/stablecoinsexplained_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'stablecoinsexplained'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/stablecoinsexplained_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Crypto Trading Basics', 'cryptotradingbasics', c.id, 'assets/img/course/cryptotradingbasics_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'cryptotradingbasics');

UPDATE course
SET image_link = 'assets/img/course/cryptotradingbasics_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'cryptotradingbasics'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/cryptotradingbasics_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'DeFi Introduction', 'defiintroduction', c.id, 'assets/img/course/defiintroduction_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'defiintroduction');

UPDATE course
SET image_link = 'assets/img/course/defiintroduction_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'defiintroduction'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/defiintroduction_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'NFT Fundamentals', 'nftfundamentals', c.id, 'assets/img/course/nftfundamentals_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'nftfundamentals');

UPDATE course
SET image_link = 'assets/img/course/nftfundamentals_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'nftfundamentals'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/nftfundamentals_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Crypto Smart Contracts', 'cryptosmartcontracts', c.id, 'assets/img/course/cryptosmartcontracts_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'cryptosmartcontracts');

UPDATE course
SET image_link = 'assets/img/course/cryptosmartcontracts_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'cryptosmartcontracts'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/cryptosmartcontracts_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Crypto Mining Basics', 'cryptominingbasics', c.id, 'assets/img/course/cryptominingbasics_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'cryptominingbasics');

UPDATE course
SET image_link = 'assets/img/course/cryptominingbasics_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'cryptominingbasics'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/cryptominingbasics_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Proof of Stake Essentials', 'proofofstake', c.id, 'assets/img/course/proofofstake_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'proofofstake');

UPDATE course
SET image_link = 'assets/img/course/proofofstake_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'proofofstake'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/proofofstake_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Crypto Security Practices', 'cryptosecurity', c.id, 'assets/img/course/cryptosecurity_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'cryptosecurity');

UPDATE course
SET image_link = 'assets/img/course/cryptosecurity_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'cryptosecurity'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/cryptosecurity_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Tokenomics Basics', 'tokenomicsbasics', c.id, 'assets/img/course/tokenomicsbasics_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'tokenomicsbasics');

UPDATE course
SET image_link = 'assets/img/course/tokenomicsbasics_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'tokenomicsbasics'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/tokenomicsbasics_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Crypto Exchanges', 'cryptoexchanges', c.id, 'assets/img/course/cryptoexchanges_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'cryptoexchanges');

UPDATE course
SET image_link = 'assets/img/course/cryptoexchanges_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'cryptoexchanges'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/cryptoexchanges_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Layer 2 Scaling', 'layer2scaling', c.id, 'assets/img/course/layer2scaling_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'layer2scaling');

UPDATE course
SET image_link = 'assets/img/course/layer2scaling_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'layer2scaling'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/layer2scaling_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Crypto Regulation Overview', 'cryptoregulation', c.id, 'assets/img/course/cryptoregulation_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'cryptoregulation');

UPDATE course
SET image_link = 'assets/img/course/cryptoregulation_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'cryptoregulation'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/cryptoregulation_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'On-Chain Analysis', 'onchainanalysis', c.id, 'assets/img/course/onchainanalysis_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'onchainanalysis');

UPDATE course
SET image_link = 'assets/img/course/onchainanalysis_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'onchainanalysis'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/onchainanalysis_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Crypto Payments', 'cryptopayments', c.id, 'assets/img/course/cryptopayments_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'cryptopayments');

UPDATE course
SET image_link = 'assets/img/course/cryptopayments_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'cryptopayments'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/cryptopayments_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'DAO Governance', 'daogovernance', c.id, 'assets/img/course/daogovernance_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'daogovernance');

UPDATE course
SET image_link = 'assets/img/course/daogovernance_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'daogovernance'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/daogovernance_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Tokens and Meme Coins', 'tokensmemecoins', c.id, 'assets/img/course/tokensmemecoins_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'tokensmemecoins');

UPDATE course
SET image_link = 'assets/img/course/tokensmemecoins_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'tokensmemecoins'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/tokensmemecoins_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Crypto Tax Basics', 'cryptotaxbasics', c.id, 'assets/img/course/cryptotaxbasics_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'cryptotaxbasics');

UPDATE course
SET image_link = 'assets/img/course/cryptotaxbasics_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'cryptotaxbasics'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/cryptotaxbasics_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Hardware Wallets', 'hardwarewallets', c.id, 'assets/img/course/hardwarewallets_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'hardwarewallets');

UPDATE course
SET image_link = 'assets/img/course/hardwarewallets_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'hardwarewallets'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/hardwarewallets_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Cross-Chain Bridges', 'crosschainbridges', c.id, 'assets/img/course/crosschainbridges_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'crosschainbridges');

UPDATE course
SET image_link = 'assets/img/course/crosschainbridges_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'crosschainbridges'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/crosschainbridges_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Web3 Identity', 'web3identity', c.id, 'assets/img/course/web3identity_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'web3identity');

UPDATE course
SET image_link = 'assets/img/course/web3identity_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'web3identity'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/web3identity_thumb.png');

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is the smallest unit of bitcoin called?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'bitcoinbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is the smallest unit of bitcoin called?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A satoshi', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What is the smallest unit of bitcoin called?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A satoshi'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A gwei', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What is the smallest unit of bitcoin called?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A gwei'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A wei', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What is the smallest unit of bitcoin called?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A wei'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is the smallest unit of bitcoin called?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'bitcoinbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is the smallest unit of bitcoin called?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A satoshi', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What is the smallest unit of bitcoin called?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A satoshi'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A gwei', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What is the smallest unit of bitcoin called?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A gwei'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A wei', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What is the smallest unit of bitcoin called?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A wei'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'About how often is a new Bitcoin block typically found?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'bitcoinbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'About how often is a new Bitcoin block typically found?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'About every 10 minutes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'About how often is a new Bitcoin block typically found?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'About every 10 minutes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Every second', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'About how often is a new Bitcoin block typically found?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Every second'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Once a year', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'About how often is a new Bitcoin block typically found?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Once a year'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'About how often is a new Bitcoin block typically found?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'bitcoinbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'About how often is a new Bitcoin block typically found?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'About every 10 minutes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'About how often is a new Bitcoin block typically found?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'About every 10 minutes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Every second', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'About how often is a new Bitcoin block typically found?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Every second'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Once a year', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'About how often is a new Bitcoin block typically found?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Once a year'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is the Bitcoin supply cap?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'bitcoinbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is the Bitcoin supply cap?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '21 million', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What is the Bitcoin supply cap?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '21 million'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '100 million', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What is the Bitcoin supply cap?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '100 million'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'There is no cap', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What is the Bitcoin supply cap?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'There is no cap'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is the Bitcoin supply cap?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'bitcoinbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is the Bitcoin supply cap?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '21 million', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What is the Bitcoin supply cap?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '21 million'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '100 million', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What is the Bitcoin supply cap?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '100 million'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'There is no cap', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What is the Bitcoin supply cap?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'There is no cap'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a Bitcoin halving reduce?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'bitcoinbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a Bitcoin halving reduce?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The block subsidy paid to miners', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What does a Bitcoin halving reduce?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The block subsidy paid to miners'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The number of wallets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What does a Bitcoin halving reduce?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The number of wallets'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The size of every address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What does a Bitcoin halving reduce?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The size of every address'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a Bitcoin halving reduce?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'bitcoinbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a Bitcoin halving reduce?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The block subsidy paid to miners', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What does a Bitcoin halving reduce?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The block subsidy paid to miners'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The number of wallets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What does a Bitcoin halving reduce?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The number of wallets'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The size of every address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'What does a Bitcoin halving reduce?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The size of every address'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which consensus method does Bitcoin use?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'bitcoinbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which consensus method does Bitcoin use?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Proof of work', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'Which consensus method does Bitcoin use?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Proof of work'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Proof of stake only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'Which consensus method does Bitcoin use?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Proof of stake only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Proof of authority only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'Which consensus method does Bitcoin use?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Proof of authority only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which consensus method does Bitcoin use?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'bitcoinbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which consensus method does Bitcoin use?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Proof of work', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'Which consensus method does Bitcoin use?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Proof of work'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Proof of stake only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'Which consensus method does Bitcoin use?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Proof of stake only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Proof of authority only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bitcoinbasics'
  AND q.question_title = 'Which consensus method does Bitcoin use?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Proof of authority only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is Ether used for on Ethereum?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'ethereumfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is Ether used for on Ethereum?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Paying transaction fees and transferring value', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is Ether used for on Ethereum?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Paying transaction fees and transferring value'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Printing paper receipts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is Ether used for on Ethereum?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Printing paper receipts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Formatting disks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is Ether used for on Ethereum?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Formatting disks'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is Ether used for on Ethereum?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'ethereumfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is Ether used for on Ethereum?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Paying transaction fees and transferring value', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is Ether used for on Ethereum?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Paying transaction fees and transferring value'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Printing paper receipts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is Ether used for on Ethereum?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Printing paper receipts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Formatting disks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is Ether used for on Ethereum?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Formatting disks'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is the native currency of Ethereum?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'ethereumfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is the native currency of Ethereum?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ETH', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is the native currency of Ethereum?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ETH'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'BTC', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is the native currency of Ethereum?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'BTC'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'XRP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is the native currency of Ethereum?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'XRP'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is the native currency of Ethereum?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'ethereumfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is the native currency of Ethereum?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ETH', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is the native currency of Ethereum?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ETH'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'BTC', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is the native currency of Ethereum?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'BTC'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'XRP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is the native currency of Ethereum?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'XRP'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Ethereum accounts can hold what besides ETH?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'ethereumfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Ethereum accounts can hold what besides ETH?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Tokens and contract state', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'Ethereum accounts can hold what besides ETH?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Tokens and contract state'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only JPEG files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'Ethereum accounts can hold what besides ETH?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only JPEG files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only email inboxes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'Ethereum accounts can hold what besides ETH?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only email inboxes'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Ethereum accounts can hold what besides ETH?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'ethereumfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Ethereum accounts can hold what besides ETH?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Tokens and contract state', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'Ethereum accounts can hold what besides ETH?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Tokens and contract state'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only JPEG files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'Ethereum accounts can hold what besides ETH?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only JPEG files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only email inboxes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'Ethereum accounts can hold what besides ETH?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only email inboxes'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is gas on Ethereum?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'ethereumfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is gas on Ethereum?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The fee unit for computation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is gas on Ethereum?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The fee unit for computation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A type of mining hardware', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is gas on Ethereum?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A type of mining hardware'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A wallet brand', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is gas on Ethereum?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A wallet brand'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is gas on Ethereum?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'ethereumfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is gas on Ethereum?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The fee unit for computation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is gas on Ethereum?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The fee unit for computation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A type of mining hardware', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is gas on Ethereum?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A type of mining hardware'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A wallet brand', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'What is gas on Ethereum?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A wallet brand'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'After the Merge, Ethereum consensus is based on what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'ethereumfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'After the Merge, Ethereum consensus is based on what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Proof of stake', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'After the Merge, Ethereum consensus is based on what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Proof of stake'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Proof of work only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'After the Merge, Ethereum consensus is based on what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Proof of work only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Proof of storage only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'After the Merge, Ethereum consensus is based on what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Proof of storage only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'After the Merge, Ethereum consensus is based on what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'ethereumfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'After the Merge, Ethereum consensus is based on what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Proof of stake', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'After the Merge, Ethereum consensus is based on what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Proof of stake'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Proof of work only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'After the Merge, Ethereum consensus is based on what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Proof of work only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Proof of storage only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ethereumfundamentals'
  AND q.question_title = 'After the Merge, Ethereum consensus is based on what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Proof of storage only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A seed phrase is used to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptowalletskeys'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A seed phrase is used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Recover a wallet''s keys', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A seed phrase is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Recover a wallet''s keys'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mine the next block', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A seed phrase is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mine the next block'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Set a token price', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A seed phrase is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Set a token price'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A seed phrase is used to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptowalletskeys'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A seed phrase is used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Recover a wallet''s keys', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A seed phrase is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Recover a wallet''s keys'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mine the next block', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A seed phrase is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mine the next block'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Set a token price', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A seed phrase is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Set a token price'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Who should see a wallet private key?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptowalletskeys'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Who should see a wallet private key?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the wallet owner', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'Who should see a wallet private key?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the wallet owner'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Anyone on a public explorer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'Who should see a wallet private key?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Anyone on a public explorer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Every exchange user', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'Who should see a wallet private key?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Every exchange user'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Who should see a wallet private key?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptowalletskeys'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Who should see a wallet private key?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the wallet owner', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'Who should see a wallet private key?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the wallet owner'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Anyone on a public explorer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'Who should see a wallet private key?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Anyone on a public explorer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Every exchange user', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'Who should see a wallet private key?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Every exchange user'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A public address can be shared to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptowalletskeys'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A public address can be shared to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Receive cryptocurrency', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A public address can be shared to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Receive cryptocurrency'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Spend funds without a signature', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A public address can be shared to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Spend funds without a signature'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reset the blockchain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A public address can be shared to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reset the blockchain'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A public address can be shared to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptowalletskeys'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A public address can be shared to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Receive cryptocurrency', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A public address can be shared to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Receive cryptocurrency'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Spend funds without a signature', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A public address can be shared to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Spend funds without a signature'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reset the blockchain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A public address can be shared to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reset the blockchain'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A non-custodial wallet means the user controls what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptowalletskeys'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A non-custodial wallet means the user controls what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The private keys', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A non-custodial wallet means the user controls what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The private keys'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The exchange''s bank account', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A non-custodial wallet means the user controls what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The exchange''s bank account'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The mining difficulty', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A non-custodial wallet means the user controls what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The mining difficulty'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A non-custodial wallet means the user controls what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptowalletskeys'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A non-custodial wallet means the user controls what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The private keys', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A non-custodial wallet means the user controls what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The private keys'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The exchange''s bank account', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A non-custodial wallet means the user controls what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The exchange''s bank account'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The mining difficulty', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'A non-custodial wallet means the user controls what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The mining difficulty'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why should a seed phrase be stored offline?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptowalletskeys'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why should a seed phrase be stored offline?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Anyone with it can control the funds', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'Why should a seed phrase be stored offline?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Anyone with it can control the funds'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It expires after one hour', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'Why should a seed phrase be stored offline?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It expires after one hour'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It is only a username', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'Why should a seed phrase be stored offline?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It is only a username'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why should a seed phrase be stored offline?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptowalletskeys'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why should a seed phrase be stored offline?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Anyone with it can control the funds', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'Why should a seed phrase be stored offline?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Anyone with it can control the funds'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It expires after one hour', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'Why should a seed phrase be stored offline?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It expires after one hour'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It is only a username', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptowalletskeys'
  AND q.question_title = 'Why should a seed phrase be stored offline?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It is only a username'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A stablecoin is designed to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'stablecoinsexplained'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A stablecoin is designed to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Track a more stable value, often a fiat currency', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'A stablecoin is designed to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Track a more stable value, often a fiat currency'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Always double in price daily', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'A stablecoin is designed to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Always double in price daily'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replace internet DNS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'A stablecoin is designed to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replace internet DNS'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A stablecoin is designed to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'stablecoinsexplained'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A stablecoin is designed to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Track a more stable value, often a fiat currency', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'A stablecoin is designed to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Track a more stable value, often a fiat currency'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Always double in price daily', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'A stablecoin is designed to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Always double in price daily'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replace internet DNS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'A stablecoin is designed to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replace internet DNS'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which asset is a common stablecoin peg?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'stablecoinsexplained'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which asset is a common stablecoin peg?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The US dollar', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Which asset is a common stablecoin peg?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The US dollar'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A random meme image', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Which asset is a common stablecoin peg?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A random meme image'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GPU clock speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Which asset is a common stablecoin peg?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GPU clock speed'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which asset is a common stablecoin peg?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'stablecoinsexplained'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which asset is a common stablecoin peg?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The US dollar', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Which asset is a common stablecoin peg?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The US dollar'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A random meme image', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Which asset is a common stablecoin peg?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A random meme image'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GPU clock speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Which asset is a common stablecoin peg?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GPU clock speed'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Fiat-backed stablecoins typically hold what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'stablecoinsexplained'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Fiat-backed stablecoins typically hold what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reserves such as cash or cash equivalents', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Fiat-backed stablecoins typically hold what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reserves such as cash or cash equivalents'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only empty smart contracts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Fiat-backed stablecoins typically hold what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only empty smart contracts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unrelated video game items', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Fiat-backed stablecoins typically hold what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unrelated video game items'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Fiat-backed stablecoins typically hold what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'stablecoinsexplained'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Fiat-backed stablecoins typically hold what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reserves such as cash or cash equivalents', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Fiat-backed stablecoins typically hold what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reserves such as cash or cash equivalents'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only empty smart contracts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Fiat-backed stablecoins typically hold what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only empty smart contracts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unrelated video game items', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Fiat-backed stablecoins typically hold what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unrelated video game items'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An algorithmic stablecoin tries to keep its peg by doing what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'stablecoinsexplained'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An algorithmic stablecoin tries to keep its peg by doing what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Adjusting supply with on-chain rules', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'An algorithmic stablecoin tries to keep its peg by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Adjusting supply with on-chain rules'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Turning off the blockchain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'An algorithmic stablecoin tries to keep its peg by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Turning off the blockchain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deleting all wallets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'An algorithmic stablecoin tries to keep its peg by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deleting all wallets'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An algorithmic stablecoin tries to keep its peg by doing what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'stablecoinsexplained'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An algorithmic stablecoin tries to keep its peg by doing what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Adjusting supply with on-chain rules', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'An algorithmic stablecoin tries to keep its peg by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Adjusting supply with on-chain rules'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Turning off the blockchain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'An algorithmic stablecoin tries to keep its peg by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Turning off the blockchain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deleting all wallets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'An algorithmic stablecoin tries to keep its peg by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deleting all wallets'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do traders use stablecoins?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'stablecoinsexplained'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do traders use stablecoins?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To hold value without leaving crypto rails', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Why do traders use stablecoins?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To hold value without leaving crypto rails'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To increase mining difficulty', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Why do traders use stablecoins?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To increase mining difficulty'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To disable wallets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Why do traders use stablecoins?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To disable wallets'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do traders use stablecoins?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'stablecoinsexplained'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do traders use stablecoins?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To hold value without leaving crypto rails', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Why do traders use stablecoins?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To hold value without leaving crypto rails'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To increase mining difficulty', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Why do traders use stablecoins?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To increase mining difficulty'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To disable wallets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'stablecoinsexplained'
  AND q.question_title = 'Why do traders use stablecoins?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To disable wallets'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A market order fills at what price?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotradingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A market order fills at what price?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The best available current price', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'A market order fills at what price?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The best available current price'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A price chosen only next year', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'A market order fills at what price?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A price chosen only next year'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Zero by default', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'A market order fills at what price?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Zero by default'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A market order fills at what price?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotradingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A market order fills at what price?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The best available current price', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'A market order fills at what price?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The best available current price'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A price chosen only next year', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'A market order fills at what price?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A price chosen only next year'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Zero by default', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'A market order fills at what price?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Zero by default'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A limit order waits until what happens?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotradingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A limit order waits until what happens?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The market reaches the chosen price', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'A limit order waits until what happens?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The market reaches the chosen price'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The blockchain shuts down', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'A limit order waits until what happens?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The blockchain shuts down'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A wallet seed is published', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'A limit order waits until what happens?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A wallet seed is published'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A limit order waits until what happens?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotradingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A limit order waits until what happens?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The market reaches the chosen price', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'A limit order waits until what happens?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The market reaches the chosen price'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The blockchain shuts down', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'A limit order waits until what happens?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The blockchain shuts down'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A wallet seed is published', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'A limit order waits until what happens?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A wallet seed is published'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does trading volume measure?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotradingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does trading volume measure?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How much of an asset was traded', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'What does trading volume measure?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How much of an asset was traded'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The color of a chart', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'What does trading volume measure?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The color of a chart'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The length of a seed phrase', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'What does trading volume measure?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The length of a seed phrase'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does trading volume measure?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotradingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does trading volume measure?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How much of an asset was traded', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'What does trading volume measure?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How much of an asset was traded'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The color of a chart', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'What does trading volume measure?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The color of a chart'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The length of a seed phrase', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'What does trading volume measure?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The length of a seed phrase'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Slippage in a trade means what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotradingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Slippage in a trade means what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The fill price differs from the expected price', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'Slippage in a trade means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The fill price differs from the expected price'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The wallet is deleted', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'Slippage in a trade means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The wallet is deleted'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A block is skipped forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'Slippage in a trade means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A block is skipped forever'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Slippage in a trade means what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotradingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Slippage in a trade means what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The fill price differs from the expected price', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'Slippage in a trade means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The fill price differs from the expected price'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The wallet is deleted', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'Slippage in a trade means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The wallet is deleted'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A block is skipped forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'Slippage in a trade means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A block is skipped forever'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Dollar-cost averaging means buying how?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotradingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Dollar-cost averaging means buying how?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Fixed amounts on a schedule', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'Dollar-cost averaging means buying how?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Fixed amounts on a schedule'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only at the all-time high', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'Dollar-cost averaging means buying how?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only at the all-time high'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only with borrowed hardware', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'Dollar-cost averaging means buying how?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only with borrowed hardware'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Dollar-cost averaging means buying how?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotradingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Dollar-cost averaging means buying how?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Fixed amounts on a schedule', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'Dollar-cost averaging means buying how?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Fixed amounts on a schedule'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only at the all-time high', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'Dollar-cost averaging means buying how?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only at the all-time high'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only with borrowed hardware', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotradingbasics'
  AND q.question_title = 'Dollar-cost averaging means buying how?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only with borrowed hardware'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'DeFi stands for what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'defiintroduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'DeFi stands for what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Decentralized finance', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'DeFi stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Decentralized finance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Default file index', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'DeFi stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Default file index'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Digital film archive', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'DeFi stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Digital film archive'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'DeFi stands for what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'defiintroduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'DeFi stands for what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Decentralized finance', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'DeFi stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Decentralized finance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Default file index', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'DeFi stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Default file index'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Digital film archive', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'DeFi stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Digital film archive'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A DeFi lending pool lets users do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'defiintroduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A DeFi lending pool lets users do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Supply assets and borrow against collateral', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'A DeFi lending pool lets users do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Supply assets and borrow against collateral'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Print physical coins', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'A DeFi lending pool lets users do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Print physical coins'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Edit DNS records', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'A DeFi lending pool lets users do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Edit DNS records'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A DeFi lending pool lets users do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'defiintroduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A DeFi lending pool lets users do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Supply assets and borrow against collateral', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'A DeFi lending pool lets users do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Supply assets and borrow against collateral'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Print physical coins', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'A DeFi lending pool lets users do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Print physical coins'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Edit DNS records', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'A DeFi lending pool lets users do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Edit DNS records'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An automated market maker prices trades using what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'defiintroduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An automated market maker prices trades using what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A formula based on pool reserves', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'An automated market maker prices trades using what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A formula based on pool reserves'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A phone call to a broker', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'An automated market maker prices trades using what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A phone call to a broker'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A paper order book only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'An automated market maker prices trades using what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A paper order book only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An automated market maker prices trades using what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'defiintroduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An automated market maker prices trades using what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A formula based on pool reserves', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'An automated market maker prices trades using what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A formula based on pool reserves'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A phone call to a broker', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'An automated market maker prices trades using what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A phone call to a broker'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A paper order book only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'An automated market maker prices trades using what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A paper order book only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Impermanent loss can happen when doing what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'defiintroduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Impermanent loss can happen when doing what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Providing liquidity as token prices change', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'Impermanent loss can happen when doing what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Providing liquidity as token prices change'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Turning off a monitor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'Impermanent loss can happen when doing what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Turning off a monitor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reading a whitepaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'Impermanent loss can happen when doing what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reading a whitepaper'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Impermanent loss can happen when doing what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'defiintroduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Impermanent loss can happen when doing what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Providing liquidity as token prices change', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'Impermanent loss can happen when doing what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Providing liquidity as token prices change'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Turning off a monitor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'Impermanent loss can happen when doing what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Turning off a monitor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reading a whitepaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'Impermanent loss can happen when doing what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reading a whitepaper'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Yield in DeFi usually comes from what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'defiintroduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Yield in DeFi usually comes from what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Fees, interest, or token incentives', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'Yield in DeFi usually comes from what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Fees, interest, or token incentives'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A government salary', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'Yield in DeFi usually comes from what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A government salary'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Free electricity', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'Yield in DeFi usually comes from what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Free electricity'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Yield in DeFi usually comes from what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'defiintroduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Yield in DeFi usually comes from what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Fees, interest, or token incentives', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'Yield in DeFi usually comes from what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Fees, interest, or token incentives'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A government salary', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'Yield in DeFi usually comes from what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A government salary'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Free electricity', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'defiintroduction'
  AND q.question_title = 'Yield in DeFi usually comes from what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Free electricity'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'NFT stands for what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'nftfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'NFT stands for what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Non-fungible token', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'NFT stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Non-fungible token'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'New file transfer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'NFT stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'New file transfer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network firewall tool', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'NFT stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network firewall tool'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'NFT stands for what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'nftfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'NFT stands for what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Non-fungible token', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'NFT stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Non-fungible token'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'New file transfer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'NFT stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'New file transfer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network firewall tool', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'NFT stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network firewall tool'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Non-fungible means each token is what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'nftfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Non-fungible means each token is what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unique and not interchangeable one-for-one', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Non-fungible means each token is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unique and not interchangeable one-for-one'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Identical to every other coin', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Non-fungible means each token is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Identical to every other coin'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Always worth one dollar', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Non-fungible means each token is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Always worth one dollar'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Non-fungible means each token is what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'nftfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Non-fungible means each token is what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unique and not interchangeable one-for-one', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Non-fungible means each token is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unique and not interchangeable one-for-one'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Identical to every other coin', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Non-fungible means each token is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Identical to every other coin'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Always worth one dollar', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Non-fungible means each token is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Always worth one dollar'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An NFT often points to what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'nftfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An NFT often points to what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Metadata such as an image or collectible record', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'An NFT often points to what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Metadata such as an image or collectible record'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A private key printed on paper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'An NFT often points to what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A private key printed on paper'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A bank routing number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'An NFT often points to what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A bank routing number'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An NFT often points to what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'nftfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An NFT often points to what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Metadata such as an image or collectible record', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'An NFT often points to what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Metadata such as an image or collectible record'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A private key printed on paper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'An NFT often points to what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A private key printed on paper'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A bank routing number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'An NFT often points to what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A bank routing number'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Owning an NFT typically means you own what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'nftfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Owning an NFT typically means you own what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The token record, not necessarily full copyright', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Owning an NFT typically means you own what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The token record, not necessarily full copyright'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The entire blockchain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Owning an NFT typically means you own what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The entire blockchain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Every copy of the image file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Owning an NFT typically means you own what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Every copy of the image file'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Owning an NFT typically means you own what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'nftfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Owning an NFT typically means you own what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The token record, not necessarily full copyright', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Owning an NFT typically means you own what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The token record, not necessarily full copyright'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The entire blockchain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Owning an NFT typically means you own what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The entire blockchain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Every copy of the image file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Owning an NFT typically means you own what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Every copy of the image file'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which standard is common for Ethereum NFTs?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'nftfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which standard is common for Ethereum NFTs?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ERC-721', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Which standard is common for Ethereum NFTs?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ERC-721'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'HTTP-404', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Which standard is common for Ethereum NFTs?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'HTTP-404'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SMTP-25', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Which standard is common for Ethereum NFTs?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SMTP-25'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which standard is common for Ethereum NFTs?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'nftfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which standard is common for Ethereum NFTs?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ERC-721', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Which standard is common for Ethereum NFTs?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ERC-721'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'HTTP-404', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Which standard is common for Ethereum NFTs?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'HTTP-404'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SMTP-25', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nftfundamentals'
  AND q.question_title = 'Which standard is common for Ethereum NFTs?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SMTP-25'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A crypto smart contract is what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosmartcontracts'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A crypto smart contract is what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Code that runs on a blockchain', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'A crypto smart contract is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Code that runs on a blockchain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A signed paper lease only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'A crypto smart contract is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A signed paper lease only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A browser bookmark', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'A crypto smart contract is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A browser bookmark'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A crypto smart contract is what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosmartcontracts'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A crypto smart contract is what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Code that runs on a blockchain', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'A crypto smart contract is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Code that runs on a blockchain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A signed paper lease only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'A crypto smart contract is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A signed paper lease only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A browser bookmark', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'A crypto smart contract is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A browser bookmark'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Once deployed, many smart contracts are hard to change because of what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosmartcontracts'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Once deployed, many smart contracts are hard to change because of what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'On-chain immutability', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Once deployed, many smart contracts are hard to change because of what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'On-chain immutability'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Slow monitor refresh', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Once deployed, many smart contracts are hard to change because of what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Slow monitor refresh'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Missing USB ports', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Once deployed, many smart contracts are hard to change because of what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Missing USB ports'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Once deployed, many smart contracts are hard to change because of what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosmartcontracts'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Once deployed, many smart contracts are hard to change because of what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'On-chain immutability', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Once deployed, many smart contracts are hard to change because of what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'On-chain immutability'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Slow monitor refresh', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Once deployed, many smart contracts are hard to change because of what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Slow monitor refresh'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Missing USB ports', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Once deployed, many smart contracts are hard to change because of what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Missing USB ports'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Calling a contract function usually requires what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosmartcontracts'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Calling a contract function usually requires what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A signed transaction and a fee', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Calling a contract function usually requires what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A signed transaction and a fee'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A printed invoice', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Calling a contract function usually requires what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A printed invoice'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A BIOS update', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Calling a contract function usually requires what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A BIOS update'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Calling a contract function usually requires what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosmartcontracts'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Calling a contract function usually requires what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A signed transaction and a fee', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Calling a contract function usually requires what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A signed transaction and a fee'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A printed invoice', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Calling a contract function usually requires what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A printed invoice'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A BIOS update', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Calling a contract function usually requires what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A BIOS update'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Solidity is commonly used to write contracts for which network?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosmartcontracts'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Solidity is commonly used to write contracts for which network?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Ethereum', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Solidity is commonly used to write contracts for which network?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Ethereum'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A home Wi-Fi router', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Solidity is commonly used to write contracts for which network?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A home Wi-Fi router'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A spreadsheet app', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Solidity is commonly used to write contracts for which network?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A spreadsheet app'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Solidity is commonly used to write contracts for which network?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosmartcontracts'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Solidity is commonly used to write contracts for which network?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Ethereum', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Solidity is commonly used to write contracts for which network?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Ethereum'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A home Wi-Fi router', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Solidity is commonly used to write contracts for which network?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A home Wi-Fi router'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A spreadsheet app', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'Solidity is commonly used to write contracts for which network?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A spreadsheet app'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A contract audit looks for what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosmartcontracts'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A contract audit looks for what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Security bugs and risky logic', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'A contract audit looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Security bugs and risky logic'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Faster screen brightness', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'A contract audit looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Faster screen brightness'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shorter wallet names', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'A contract audit looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shorter wallet names'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A contract audit looks for what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosmartcontracts'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A contract audit looks for what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Security bugs and risky logic', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'A contract audit looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Security bugs and risky logic'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Faster screen brightness', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'A contract audit looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Faster screen brightness'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shorter wallet names', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosmartcontracts'
  AND q.question_title = 'A contract audit looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shorter wallet names'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Crypto mining in proof of work does what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptominingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Crypto mining in proof of work does what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Competes to add the next valid block', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Crypto mining in proof of work does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Competes to add the next valid block'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Prints paper certificates', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Crypto mining in proof of work does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Prints paper certificates'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes old wallets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Crypto mining in proof of work does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes old wallets'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Crypto mining in proof of work does what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptominingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Crypto mining in proof of work does what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Competes to add the next valid block', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Crypto mining in proof of work does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Competes to add the next valid block'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Prints paper certificates', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Crypto mining in proof of work does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Prints paper certificates'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes old wallets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Crypto mining in proof of work does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes old wallets'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Miners spend what to find a valid block hash?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptominingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Miners spend what to find a valid block hash?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Computing work and electricity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Miners spend what to find a valid block hash?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Computing work and electricity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only email passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Miners spend what to find a valid block hash?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only email passwords'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only social media likes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Miners spend what to find a valid block hash?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only social media likes'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Miners spend what to find a valid block hash?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptominingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Miners spend what to find a valid block hash?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Computing work and electricity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Miners spend what to find a valid block hash?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Computing work and electricity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only email passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Miners spend what to find a valid block hash?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only email passwords'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only social media likes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Miners spend what to find a valid block hash?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only social media likes'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Hash rate measures what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptominingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Hash rate measures what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How many hashes are tried per second', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Hash rate measures what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How many hashes are tried per second'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The dollar price of a coin', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Hash rate measures what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The dollar price of a coin'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The length of a username', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Hash rate measures what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The length of a username'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Hash rate measures what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptominingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Hash rate measures what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How many hashes are tried per second', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Hash rate measures what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How many hashes are tried per second'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The dollar price of a coin', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Hash rate measures what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The dollar price of a coin'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The length of a username', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'Hash rate measures what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The length of a username'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A mining pool combines what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptominingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A mining pool combines what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hash power from many miners', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'A mining pool combines what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hash power from many miners'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unrelated email inboxes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'A mining pool combines what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unrelated email inboxes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Offline seed phrases', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'A mining pool combines what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Offline seed phrases'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A mining pool combines what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptominingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A mining pool combines what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hash power from many miners', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'A mining pool combines what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hash power from many miners'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unrelated email inboxes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'A mining pool combines what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unrelated email inboxes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Offline seed phrases', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'A mining pool combines what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Offline seed phrases'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'When difficulty rises, miners generally need what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptominingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'When difficulty rises, miners generally need what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'More work to find a valid block', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'When difficulty rises, miners generally need what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'More work to find a valid block'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Fewer confirmations forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'When difficulty rises, miners generally need what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Fewer confirmations forever'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'No electricity', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'When difficulty rises, miners generally need what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'No electricity'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'When difficulty rises, miners generally need what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptominingbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'When difficulty rises, miners generally need what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'More work to find a valid block', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'When difficulty rises, miners generally need what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'More work to find a valid block'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Fewer confirmations forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'When difficulty rises, miners generally need what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Fewer confirmations forever'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'No electricity', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptominingbasics'
  AND q.question_title = 'When difficulty rises, miners generally need what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'No electricity'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'In proof of stake, validators are chosen based mainly on what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'proofofstake'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'In proof of stake, validators are chosen based mainly on what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Staked coins', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'In proof of stake, validators are chosen based mainly on what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Staked coins'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'CPU clock speed only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'In proof of stake, validators are chosen based mainly on what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'CPU clock speed only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Email inbox size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'In proof of stake, validators are chosen based mainly on what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Email inbox size'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'In proof of stake, validators are chosen based mainly on what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'proofofstake'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'In proof of stake, validators are chosen based mainly on what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Staked coins', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'In proof of stake, validators are chosen based mainly on what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Staked coins'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'CPU clock speed only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'In proof of stake, validators are chosen based mainly on what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'CPU clock speed only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Email inbox size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'In proof of stake, validators are chosen based mainly on what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Email inbox size'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Staking means doing what with tokens?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'proofofstake'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Staking means doing what with tokens?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Locking or bonding them to help secure the network', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Staking means doing what with tokens?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Locking or bonding them to help secure the network'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Printing them as posters', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Staking means doing what with tokens?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Printing them as posters'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deleting them from every wallet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Staking means doing what with tokens?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deleting them from every wallet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Staking means doing what with tokens?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'proofofstake'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Staking means doing what with tokens?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Locking or bonding them to help secure the network', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Staking means doing what with tokens?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Locking or bonding them to help secure the network'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Printing them as posters', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Staking means doing what with tokens?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Printing them as posters'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deleting them from every wallet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Staking means doing what with tokens?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deleting them from every wallet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A validator that misbehaves can lose stake through what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'proofofstake'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A validator that misbehaves can lose stake through what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Slashing', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'A validator that misbehaves can lose stake through what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Slashing'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Airdropping extra coins', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'A validator that misbehaves can lose stake through what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Airdropping extra coins'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Raising the monitor refresh rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'A validator that misbehaves can lose stake through what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Raising the monitor refresh rate'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A validator that misbehaves can lose stake through what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'proofofstake'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A validator that misbehaves can lose stake through what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Slashing', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'A validator that misbehaves can lose stake through what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Slashing'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Airdropping extra coins', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'A validator that misbehaves can lose stake through what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Airdropping extra coins'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Raising the monitor refresh rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'A validator that misbehaves can lose stake through what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Raising the monitor refresh rate'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Delegated staking lets a holder do what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'proofofstake'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Delegated staking lets a holder do what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Assign stake to a validator', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Delegated staking lets a holder do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Assign stake to a validator'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mine with a GPU farm only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Delegated staking lets a holder do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mine with a GPU farm only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Turn off the blockchain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Delegated staking lets a holder do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Turn off the blockchain'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Delegated staking lets a holder do what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'proofofstake'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Delegated staking lets a holder do what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Assign stake to a validator', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Delegated staking lets a holder do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Assign stake to a validator'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mine with a GPU farm only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Delegated staking lets a holder do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mine with a GPU farm only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Turn off the blockchain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Delegated staking lets a holder do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Turn off the blockchain'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Proof of stake generally uses less of what than proof of work?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'proofofstake'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Proof of stake generally uses less of what than proof of work?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Electricity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Proof of stake generally uses less of what than proof of work?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Electricity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Internet addresses', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Proof of stake generally uses less of what than proof of work?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Internet addresses'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Token tickers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Proof of stake generally uses less of what than proof of work?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Token tickers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Proof of stake generally uses less of what than proof of work?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'proofofstake'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Proof of stake generally uses less of what than proof of work?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Electricity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Proof of stake generally uses less of what than proof of work?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Electricity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Internet addresses', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Proof of stake generally uses less of what than proof of work?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Internet addresses'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Token tickers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'proofofstake'
  AND q.question_title = 'Proof of stake generally uses less of what than proof of work?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Token tickers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A phishing site may try to steal what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A phishing site may try to steal what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Seed phrases or login details', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'A phishing site may try to steal what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Seed phrases or login details'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The color of a chart', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'A phishing site may try to steal what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The color of a chart'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Public block heights only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'A phishing site may try to steal what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Public block heights only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A phishing site may try to steal what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A phishing site may try to steal what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Seed phrases or login details', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'A phishing site may try to steal what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Seed phrases or login details'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The color of a chart', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'A phishing site may try to steal what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The color of a chart'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Public block heights only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'A phishing site may try to steal what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Public block heights only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why verify a receive address carefully?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why verify a receive address carefully?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Crypto transfers are usually irreversible', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Why verify a receive address carefully?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Crypto transfers are usually irreversible'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Addresses expire every minute', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Why verify a receive address carefully?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Addresses expire every minute'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Explorers rewrite history', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Why verify a receive address carefully?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Explorers rewrite history'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why verify a receive address carefully?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why verify a receive address carefully?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Crypto transfers are usually irreversible', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Why verify a receive address carefully?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Crypto transfers are usually irreversible'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Addresses expire every minute', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Why verify a receive address carefully?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Addresses expire every minute'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Explorers rewrite history', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Why verify a receive address carefully?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Explorers rewrite history'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Two-factor authentication adds what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Two-factor authentication adds what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A second proof besides a password', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Two-factor authentication adds what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A second proof besides a password'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A larger monitor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Two-factor authentication adds what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A larger monitor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new token ticker', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Two-factor authentication adds what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new token ticker'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Two-factor authentication adds what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Two-factor authentication adds what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A second proof besides a password', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Two-factor authentication adds what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A second proof besides a password'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A larger monitor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Two-factor authentication adds what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A larger monitor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new token ticker', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Two-factor authentication adds what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new token ticker'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Approving an unlimited token allowance can let a contract do what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Approving an unlimited token allowance can let a contract do what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Move those tokens later', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Approving an unlimited token allowance can let a contract do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Move those tokens later'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Change your legal name', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Approving an unlimited token allowance can let a contract do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Change your legal name'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase internet speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Approving an unlimited token allowance can let a contract do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase internet speed'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Approving an unlimited token allowance can let a contract do what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Approving an unlimited token allowance can let a contract do what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Move those tokens later', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Approving an unlimited token allowance can let a contract do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Move those tokens later'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Change your legal name', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Approving an unlimited token allowance can let a contract do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Change your legal name'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase internet speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'Approving an unlimited token allowance can let a contract do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase internet speed'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A hardware wallet helps by doing what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A hardware wallet helps by doing what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Keeping keys off an everyday computer', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'A hardware wallet helps by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Keeping keys off an everyday computer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mining every coin automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'A hardware wallet helps by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mining every coin automatically'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Publishing seed phrases', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'A hardware wallet helps by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Publishing seed phrases'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A hardware wallet helps by doing what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptosecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A hardware wallet helps by doing what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Keeping keys off an everyday computer', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'A hardware wallet helps by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Keeping keys off an everyday computer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mining every coin automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'A hardware wallet helps by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mining every coin automatically'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Publishing seed phrases', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptosecurity'
  AND q.question_title = 'A hardware wallet helps by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Publishing seed phrases'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Tokenomics describes what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokenomicsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Tokenomics describes what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How a token is issued, used, and distributed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Tokenomics describes what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How a token is issued, used, and distributed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How to solder a GPU', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Tokenomics describes what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How to solder a GPU'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How to format a USB drive', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Tokenomics describes what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How to format a USB drive'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Tokenomics describes what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokenomicsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Tokenomics describes what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How a token is issued, used, and distributed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Tokenomics describes what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How a token is issued, used, and distributed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How to solder a GPU', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Tokenomics describes what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How to solder a GPU'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How to format a USB drive', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Tokenomics describes what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How to format a USB drive'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Circulating supply is what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokenomicsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Circulating supply is what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Tokens currently available in the market', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Circulating supply is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Tokens currently available in the market'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The number of wallet apps', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Circulating supply is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The number of wallet apps'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The count of block explorers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Circulating supply is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The count of block explorers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Circulating supply is what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokenomicsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Circulating supply is what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Tokens currently available in the market', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Circulating supply is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Tokens currently available in the market'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The number of wallet apps', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Circulating supply is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The number of wallet apps'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The count of block explorers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Circulating supply is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The count of block explorers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A token unlock can affect price because it does what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokenomicsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A token unlock can affect price because it does what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Adds previously locked tokens to circulation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'A token unlock can affect price because it does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Adds previously locked tokens to circulation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes the blockchain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'A token unlock can affect price because it does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes the blockchain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Turns off validators', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'A token unlock can affect price because it does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Turns off validators'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A token unlock can affect price because it does what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokenomicsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A token unlock can affect price because it does what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Adds previously locked tokens to circulation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'A token unlock can affect price because it does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Adds previously locked tokens to circulation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes the blockchain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'A token unlock can affect price because it does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes the blockchain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Turns off validators', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'A token unlock can affect price because it does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Turns off validators'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Inflationary token issuance means what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokenomicsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Inflationary token issuance means what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'New tokens are created over time', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Inflationary token issuance means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'New tokens are created over time'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'All tokens are burned immediately', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Inflationary token issuance means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'All tokens are burned immediately'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Wallets stop working', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Inflationary token issuance means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Wallets stop working'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Inflationary token issuance means what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokenomicsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Inflationary token issuance means what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'New tokens are created over time', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Inflationary token issuance means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'New tokens are created over time'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'All tokens are burned immediately', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Inflationary token issuance means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'All tokens are burned immediately'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Wallets stop working', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'Inflationary token issuance means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Wallets stop working'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A token burn does what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokenomicsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A token burn does what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Removes tokens from circulation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'A token burn does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Removes tokens from circulation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Creates unlimited new coins', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'A token burn does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Creates unlimited new coins'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Resets every password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'A token burn does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Resets every password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A token burn does what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokenomicsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A token burn does what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Removes tokens from circulation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'A token burn does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Removes tokens from circulation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Creates unlimited new coins', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'A token burn does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Creates unlimited new coins'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Resets every password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokenomicsbasics'
  AND q.question_title = 'A token burn does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Resets every password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A centralized exchange typically holds what for users?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoexchanges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A centralized exchange typically holds what for users?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Custody of deposited funds', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'A centralized exchange typically holds what for users?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Custody of deposited funds'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The user''s house keys', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'A centralized exchange typically holds what for users?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The user''s house keys'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The Bitcoin genesis block', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'A centralized exchange typically holds what for users?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The Bitcoin genesis block'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A centralized exchange typically holds what for users?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoexchanges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A centralized exchange typically holds what for users?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Custody of deposited funds', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'A centralized exchange typically holds what for users?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Custody of deposited funds'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The user''s house keys', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'A centralized exchange typically holds what for users?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The user''s house keys'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The Bitcoin genesis block', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'A centralized exchange typically holds what for users?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The Bitcoin genesis block'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An order book lists what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoexchanges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An order book lists what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Buy and sell orders at different prices', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'An order book lists what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Buy and sell orders at different prices'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only wallet seed phrases', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'An order book lists what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only wallet seed phrases'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only mining hardware serials', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'An order book lists what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only mining hardware serials'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An order book lists what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoexchanges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An order book lists what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Buy and sell orders at different prices', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'An order book lists what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Buy and sell orders at different prices'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only wallet seed phrases', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'An order book lists what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only wallet seed phrases'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only mining hardware serials', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'An order book lists what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only mining hardware serials'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A decentralized exchange usually settles trades how?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoexchanges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A decentralized exchange usually settles trades how?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'On-chain through smart contracts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'A decentralized exchange usually settles trades how?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'On-chain through smart contracts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By mailing paper checks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'A decentralized exchange usually settles trades how?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By mailing paper checks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By editing a spreadsheet offline', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'A decentralized exchange usually settles trades how?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By editing a spreadsheet offline'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A decentralized exchange usually settles trades how?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoexchanges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A decentralized exchange usually settles trades how?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'On-chain through smart contracts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'A decentralized exchange usually settles trades how?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'On-chain through smart contracts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By mailing paper checks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'A decentralized exchange usually settles trades how?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By mailing paper checks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By editing a spreadsheet offline', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'A decentralized exchange usually settles trades how?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By editing a spreadsheet offline'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'KYC on an exchange means the platform does what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoexchanges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'KYC on an exchange means the platform does what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Verifies customer identity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'KYC on an exchange means the platform does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Verifies customer identity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes all trade history', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'KYC on an exchange means the platform does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes all trade history'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mines blocks for users', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'KYC on an exchange means the platform does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mines blocks for users'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'KYC on an exchange means the platform does what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoexchanges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'KYC on an exchange means the platform does what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Verifies customer identity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'KYC on an exchange means the platform does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Verifies customer identity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes all trade history', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'KYC on an exchange means the platform does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes all trade history'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mines blocks for users', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'KYC on an exchange means the platform does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mines blocks for users'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Withdrawing from an exchange sends coins where?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoexchanges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Withdrawing from an exchange sends coins where?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To a wallet address you control or choose', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'Withdrawing from an exchange sends coins where?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To a wallet address you control or choose'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Back to the genesis address only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'Withdrawing from an exchange sends coins where?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Back to the genesis address only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Into the exchange logo file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'Withdrawing from an exchange sends coins where?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Into the exchange logo file'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Withdrawing from an exchange sends coins where?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoexchanges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Withdrawing from an exchange sends coins where?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To a wallet address you control or choose', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'Withdrawing from an exchange sends coins where?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To a wallet address you control or choose'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Back to the genesis address only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'Withdrawing from an exchange sends coins where?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Back to the genesis address only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Into the exchange logo file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoexchanges'
  AND q.question_title = 'Withdrawing from an exchange sends coins where?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Into the exchange logo file'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A layer 2 network is built to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'layer2scaling'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A layer 2 network is built to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Process activity above a base chain', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'A layer 2 network is built to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Process activity above a base chain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replace electricity with paper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'A layer 2 network is built to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replace electricity with paper'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete layer 1 forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'A layer 2 network is built to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete layer 1 forever'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A layer 2 network is built to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'layer2scaling'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A layer 2 network is built to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Process activity above a base chain', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'A layer 2 network is built to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Process activity above a base chain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replace electricity with paper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'A layer 2 network is built to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replace electricity with paper'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete layer 1 forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'A layer 2 network is built to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete layer 1 forever'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Rollups bundle transactions and post what to layer 1?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'layer2scaling'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Rollups bundle transactions and post what to layer 1?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A compressed summary or proof', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Rollups bundle transactions and post what to layer 1?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A compressed summary or proof'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Every user''s seed phrase', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Rollups bundle transactions and post what to layer 1?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Every user''s seed phrase'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A screenshot of a chart', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Rollups bundle transactions and post what to layer 1?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A screenshot of a chart'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Rollups bundle transactions and post what to layer 1?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'layer2scaling'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Rollups bundle transactions and post what to layer 1?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A compressed summary or proof', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Rollups bundle transactions and post what to layer 1?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A compressed summary or proof'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Every user''s seed phrase', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Rollups bundle transactions and post what to layer 1?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Every user''s seed phrase'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A screenshot of a chart', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Rollups bundle transactions and post what to layer 1?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A screenshot of a chart'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why use a layer 2 for payments?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'layer2scaling'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why use a layer 2 for payments?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lower fees and faster confirmation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Why use a layer 2 for payments?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lower fees and faster confirmation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To disable wallets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Why use a layer 2 for payments?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To disable wallets'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To stop all transfers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Why use a layer 2 for payments?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To stop all transfers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why use a layer 2 for payments?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'layer2scaling'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why use a layer 2 for payments?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lower fees and faster confirmation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Why use a layer 2 for payments?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lower fees and faster confirmation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To disable wallets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Why use a layer 2 for payments?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To disable wallets'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To stop all transfers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Why use a layer 2 for payments?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To stop all transfers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An optimistic rollup assumes transactions are valid unless what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'layer2scaling'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An optimistic rollup assumes transactions are valid unless what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Someone submits a fraud proof', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'An optimistic rollup assumes transactions are valid unless what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Someone submits a fraud proof'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A miner prints a receipt', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'An optimistic rollup assumes transactions are valid unless what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A miner prints a receipt'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The user closes a browser tab', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'An optimistic rollup assumes transactions are valid unless what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The user closes a browser tab'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An optimistic rollup assumes transactions are valid unless what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'layer2scaling'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An optimistic rollup assumes transactions are valid unless what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Someone submits a fraud proof', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'An optimistic rollup assumes transactions are valid unless what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Someone submits a fraud proof'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A miner prints a receipt', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'An optimistic rollup assumes transactions are valid unless what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A miner prints a receipt'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The user closes a browser tab', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'An optimistic rollup assumes transactions are valid unless what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The user closes a browser tab'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Bridging to a layer 2 moves assets how?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'layer2scaling'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Bridging to a layer 2 moves assets how?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'From the base chain onto the layer 2', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Bridging to a layer 2 moves assets how?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'From the base chain onto the layer 2'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Into a paper notebook only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Bridging to a layer 2 moves assets how?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Into a paper notebook only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Out of every wallet permanently', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Bridging to a layer 2 moves assets how?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Out of every wallet permanently'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Bridging to a layer 2 moves assets how?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'layer2scaling'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Bridging to a layer 2 moves assets how?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'From the base chain onto the layer 2', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Bridging to a layer 2 moves assets how?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'From the base chain onto the layer 2'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Into a paper notebook only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Bridging to a layer 2 moves assets how?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Into a paper notebook only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Out of every wallet permanently', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'layer2scaling'
  AND q.question_title = 'Bridging to a layer 2 moves assets how?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Out of every wallet permanently'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Crypto regulation often focuses on what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoregulation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Crypto regulation often focuses on what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Consumer protection, tax, and illicit finance', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Crypto regulation often focuses on what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Consumer protection, tax, and illicit finance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Monitor brightness settings', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Crypto regulation often focuses on what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Monitor brightness settings'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Font licensing only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Crypto regulation often focuses on what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Font licensing only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Crypto regulation often focuses on what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoregulation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Crypto regulation often focuses on what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Consumer protection, tax, and illicit finance', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Crypto regulation often focuses on what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Consumer protection, tax, and illicit finance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Monitor brightness settings', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Crypto regulation often focuses on what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Monitor brightness settings'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Font licensing only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Crypto regulation often focuses on what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Font licensing only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A money transmitter rule may require an exchange to do what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoregulation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A money transmitter rule may require an exchange to do what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Register and follow compliance duties', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'A money transmitter rule may require an exchange to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Register and follow compliance duties'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Publish every private key', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'A money transmitter rule may require an exchange to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Publish every private key'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Stop using the internet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'A money transmitter rule may require an exchange to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Stop using the internet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A money transmitter rule may require an exchange to do what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoregulation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A money transmitter rule may require an exchange to do what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Register and follow compliance duties', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'A money transmitter rule may require an exchange to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Register and follow compliance duties'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Publish every private key', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'A money transmitter rule may require an exchange to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Publish every private key'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Stop using the internet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'A money transmitter rule may require an exchange to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Stop using the internet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Securities rules may apply when a token is sold how?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoregulation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Securities rules may apply when a token is sold how?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'As an investment contract in some cases', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Securities rules may apply when a token is sold how?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'As an investment contract in some cases'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only as a video game skin', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Securities rules may apply when a token is sold how?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only as a video game skin'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only as a wallpaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Securities rules may apply when a token is sold how?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only as a wallpaper'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Securities rules may apply when a token is sold how?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoregulation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Securities rules may apply when a token is sold how?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'As an investment contract in some cases', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Securities rules may apply when a token is sold how?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'As an investment contract in some cases'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only as a video game skin', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Securities rules may apply when a token is sold how?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only as a video game skin'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only as a wallpaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Securities rules may apply when a token is sold how?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only as a wallpaper'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Sanctions screening helps platforms avoid what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoregulation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Sanctions screening helps platforms avoid what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Dealing with prohibited parties', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Sanctions screening helps platforms avoid what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Dealing with prohibited parties'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Updating wallet software', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Sanctions screening helps platforms avoid what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Updating wallet software'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reading a whitepaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Sanctions screening helps platforms avoid what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reading a whitepaper'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Sanctions screening helps platforms avoid what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoregulation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Sanctions screening helps platforms avoid what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Dealing with prohibited parties', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Sanctions screening helps platforms avoid what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Dealing with prohibited parties'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Updating wallet software', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Sanctions screening helps platforms avoid what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Updating wallet software'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reading a whitepaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Sanctions screening helps platforms avoid what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reading a whitepaper'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Travel-rule style requirements share what between providers?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoregulation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Travel-rule style requirements share what between providers?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Originator and beneficiary information', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Travel-rule style requirements share what between providers?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Originator and beneficiary information'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GPU temperature logs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Travel-rule style requirements share what between providers?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GPU temperature logs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Chart color themes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Travel-rule style requirements share what between providers?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Chart color themes'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Travel-rule style requirements share what between providers?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoregulation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Travel-rule style requirements share what between providers?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Originator and beneficiary information', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Travel-rule style requirements share what between providers?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Originator and beneficiary information'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GPU temperature logs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Travel-rule style requirements share what between providers?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GPU temperature logs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Chart color themes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoregulation'
  AND q.question_title = 'Travel-rule style requirements share what between providers?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Chart color themes'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A block explorer lets you inspect what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'onchainanalysis'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A block explorer lets you inspect what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Public transactions and addresses', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'A block explorer lets you inspect what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Public transactions and addresses'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Private keys of every user', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'A block explorer lets you inspect what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Private keys of every user'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Offline seed phrases', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'A block explorer lets you inspect what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Offline seed phrases'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A block explorer lets you inspect what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'onchainanalysis'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A block explorer lets you inspect what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Public transactions and addresses', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'A block explorer lets you inspect what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Public transactions and addresses'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Private keys of every user', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'A block explorer lets you inspect what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Private keys of every user'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Offline seed phrases', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'A block explorer lets you inspect what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Offline seed phrases'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'On-chain analysis studies what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'onchainanalysis'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'On-chain analysis studies what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Public ledger activity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'On-chain analysis studies what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Public ledger activity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Private email inboxes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'On-chain analysis studies what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Private email inboxes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unrelated weather data only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'On-chain analysis studies what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unrelated weather data only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'On-chain analysis studies what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'onchainanalysis'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'On-chain analysis studies what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Public ledger activity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'On-chain analysis studies what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Public ledger activity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Private email inboxes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'On-chain analysis studies what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Private email inboxes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unrelated weather data only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'On-chain analysis studies what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unrelated weather data only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A transaction hash uniquely identifies what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'onchainanalysis'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A transaction hash uniquely identifies what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A specific transaction', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'A transaction hash uniquely identifies what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A specific transaction'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user''s legal name', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'A transaction hash uniquely identifies what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user''s legal name'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A wallet PIN', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'A transaction hash uniquely identifies what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A wallet PIN'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A transaction hash uniquely identifies what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'onchainanalysis'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A transaction hash uniquely identifies what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A specific transaction', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'A transaction hash uniquely identifies what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A specific transaction'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user''s legal name', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'A transaction hash uniquely identifies what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user''s legal name'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A wallet PIN', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'A transaction hash uniquely identifies what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A wallet PIN'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Exchange inflow of coins can be a signal of what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'onchainanalysis'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Exchange inflow of coins can be a signal of what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Tokens moving toward trading venues', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'Exchange inflow of coins can be a signal of what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Tokens moving toward trading venues'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A monitor being unplugged', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'Exchange inflow of coins can be a signal of what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A monitor being unplugged'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A seed phrase being created', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'Exchange inflow of coins can be a signal of what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A seed phrase being created'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Exchange inflow of coins can be a signal of what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'onchainanalysis'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Exchange inflow of coins can be a signal of what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Tokens moving toward trading venues', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'Exchange inflow of coins can be a signal of what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Tokens moving toward trading venues'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A monitor being unplugged', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'Exchange inflow of coins can be a signal of what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A monitor being unplugged'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A seed phrase being created', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'Exchange inflow of coins can be a signal of what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A seed phrase being created'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Confirmations show what about a transaction?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'onchainanalysis'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Confirmations show what about a transaction?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How deeply it is buried in later blocks', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'Confirmations show what about a transaction?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How deeply it is buried in later blocks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The sender''s home address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'Confirmations show what about a transaction?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The sender''s home address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The wallet brand', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'Confirmations show what about a transaction?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The wallet brand'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Confirmations show what about a transaction?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'onchainanalysis'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Confirmations show what about a transaction?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How deeply it is buried in later blocks', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'Confirmations show what about a transaction?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How deeply it is buried in later blocks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The sender''s home address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'Confirmations show what about a transaction?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The sender''s home address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The wallet brand', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'onchainanalysis'
  AND q.question_title = 'Confirmations show what about a transaction?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The wallet brand'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A crypto payment sends value how?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptopayments'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A crypto payment sends value how?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By broadcasting a signed transfer', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'A crypto payment sends value how?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By broadcasting a signed transfer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By mailing a paper coin', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'A crypto payment sends value how?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By mailing a paper coin'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By changing a website color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'A crypto payment sends value how?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By changing a website color'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A crypto payment sends value how?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptopayments'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A crypto payment sends value how?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By broadcasting a signed transfer', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'A crypto payment sends value how?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By broadcasting a signed transfer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By mailing a paper coin', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'A crypto payment sends value how?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By mailing a paper coin'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By changing a website color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'A crypto payment sends value how?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By changing a website color'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Merchants may wait for confirmations to reduce what risk?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptopayments'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Merchants may wait for confirmations to reduce what risk?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A payment being reversed or replaced', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Merchants may wait for confirmations to reduce what risk?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A payment being reversed or replaced'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The logo looking blurry', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Merchants may wait for confirmations to reduce what risk?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The logo looking blurry'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The chart using too many colors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Merchants may wait for confirmations to reduce what risk?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The chart using too many colors'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Merchants may wait for confirmations to reduce what risk?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptopayments'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Merchants may wait for confirmations to reduce what risk?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A payment being reversed or replaced', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Merchants may wait for confirmations to reduce what risk?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A payment being reversed or replaced'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The logo looking blurry', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Merchants may wait for confirmations to reduce what risk?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The logo looking blurry'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The chart using too many colors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Merchants may wait for confirmations to reduce what risk?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The chart using too many colors'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A payment invoice often includes what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptopayments'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A payment invoice often includes what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Amount, address, and sometimes an expiry', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'A payment invoice often includes what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Amount, address, and sometimes an expiry'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The payer''s seed phrase', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'A payment invoice often includes what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The payer''s seed phrase'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The miner''s home address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'A payment invoice often includes what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The miner''s home address'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A payment invoice often includes what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptopayments'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A payment invoice often includes what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Amount, address, and sometimes an expiry', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'A payment invoice often includes what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Amount, address, and sometimes an expiry'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The payer''s seed phrase', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'A payment invoice often includes what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The payer''s seed phrase'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The miner''s home address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'A payment invoice often includes what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The miner''s home address'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Lightning-style payments aim to make bitcoin transfers what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptopayments'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Lightning-style payments aim to make bitcoin transfers what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Faster and cheaper for small amounts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Lightning-style payments aim to make bitcoin transfers what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Faster and cheaper for small amounts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Impossible to confirm', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Lightning-style payments aim to make bitcoin transfers what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Impossible to confirm'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Dependent on paper mail', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Lightning-style payments aim to make bitcoin transfers what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Dependent on paper mail'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Lightning-style payments aim to make bitcoin transfers what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptopayments'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Lightning-style payments aim to make bitcoin transfers what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Faster and cheaper for small amounts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Lightning-style payments aim to make bitcoin transfers what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Faster and cheaper for small amounts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Impossible to confirm', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Lightning-style payments aim to make bitcoin transfers what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Impossible to confirm'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Dependent on paper mail', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Lightning-style payments aim to make bitcoin transfers what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Dependent on paper mail'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why quote a crypto price at payment time?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptopayments'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why quote a crypto price at payment time?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The coin''s market value can change quickly', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Why quote a crypto price at payment time?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The coin''s market value can change quickly'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Addresses expire in one second', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Why quote a crypto price at payment time?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Addresses expire in one second'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Wallets cannot show balances', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Why quote a crypto price at payment time?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Wallets cannot show balances'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why quote a crypto price at payment time?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptopayments'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why quote a crypto price at payment time?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The coin''s market value can change quickly', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Why quote a crypto price at payment time?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The coin''s market value can change quickly'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Addresses expire in one second', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Why quote a crypto price at payment time?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Addresses expire in one second'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Wallets cannot show balances', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptopayments'
  AND q.question_title = 'Why quote a crypto price at payment time?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Wallets cannot show balances'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'DAO stands for what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'daogovernance'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'DAO stands for what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Decentralized autonomous organization', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'DAO stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Decentralized autonomous organization'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Digital audio output', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'DAO stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Digital audio output'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk allocation order', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'DAO stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk allocation order'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'DAO stands for what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'daogovernance'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'DAO stands for what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Decentralized autonomous organization', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'DAO stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Decentralized autonomous organization'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Digital audio output', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'DAO stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Digital audio output'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk allocation order', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'DAO stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk allocation order'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'DAO members often vote with what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'daogovernance'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'DAO members often vote with what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Governance tokens', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'DAO members often vote with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Governance tokens'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Paper ballots mailed to miners', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'DAO members often vote with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Paper ballots mailed to miners'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Monitor serial numbers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'DAO members often vote with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Monitor serial numbers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'DAO members often vote with what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'daogovernance'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'DAO members often vote with what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Governance tokens', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'DAO members often vote with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Governance tokens'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Paper ballots mailed to miners', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'DAO members often vote with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Paper ballots mailed to miners'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Monitor serial numbers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'DAO members often vote with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Monitor serial numbers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A governance proposal can change what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'daogovernance'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A governance proposal can change what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Treasury spending or protocol parameters', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'A governance proposal can change what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Treasury spending or protocol parameters'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The laws of physics', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'A governance proposal can change what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The laws of physics'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user''s legal name', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'A governance proposal can change what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user''s legal name'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A governance proposal can change what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'daogovernance'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A governance proposal can change what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Treasury spending or protocol parameters', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'A governance proposal can change what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Treasury spending or protocol parameters'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The laws of physics', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'A governance proposal can change what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The laws of physics'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user''s legal name', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'A governance proposal can change what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user''s legal name'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Quorum in a DAO vote means what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'daogovernance'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Quorum in a DAO vote means what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The minimum participation needed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'Quorum in a DAO vote means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The minimum participation needed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The color of the logo', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'Quorum in a DAO vote means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The color of the logo'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The length of a private key', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'Quorum in a DAO vote means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The length of a private key'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Quorum in a DAO vote means what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'daogovernance'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Quorum in a DAO vote means what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The minimum participation needed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'Quorum in a DAO vote means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The minimum participation needed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The color of the logo', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'Quorum in a DAO vote means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The color of the logo'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The length of a private key', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'Quorum in a DAO vote means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The length of a private key'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'On-chain governance records votes where?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'daogovernance'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'On-chain governance records votes where?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'On the blockchain', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'On-chain governance records votes where?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'On the blockchain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only in a private notebook', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'On-chain governance records votes where?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only in a private notebook'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'In a browser cache', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'On-chain governance records votes where?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'In a browser cache'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'On-chain governance records votes where?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'daogovernance'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'On-chain governance records votes where?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'On the blockchain', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'On-chain governance records votes where?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'On the blockchain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only in a private notebook', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'On-chain governance records votes where?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only in a private notebook'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'In a browser cache', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'daogovernance'
  AND q.question_title = 'On-chain governance records votes where?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'In a browser cache'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An ERC-20 token on Ethereum is what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokensmemecoins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An ERC-20 token on Ethereum is what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A fungible token that follows a common standard', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'An ERC-20 token on Ethereum is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A fungible token that follows a common standard'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A unique NFT only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'An ERC-20 token on Ethereum is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A unique NFT only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A type of mining chip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'An ERC-20 token on Ethereum is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A type of mining chip'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An ERC-20 token on Ethereum is what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokensmemecoins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An ERC-20 token on Ethereum is what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A fungible token that follows a common standard', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'An ERC-20 token on Ethereum is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A fungible token that follows a common standard'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A unique NFT only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'An ERC-20 token on Ethereum is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A unique NFT only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A type of mining chip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'An ERC-20 token on Ethereum is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A type of mining chip'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A meme coin is often driven mainly by what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokensmemecoins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A meme coin is often driven mainly by what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Community hype and speculation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'A meme coin is often driven mainly by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Community hype and speculation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A guaranteed bank deposit rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'A meme coin is often driven mainly by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A guaranteed bank deposit rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A fixed electricity price', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'A meme coin is often driven mainly by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A fixed electricity price'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A meme coin is often driven mainly by what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokensmemecoins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A meme coin is often driven mainly by what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Community hype and speculation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'A meme coin is often driven mainly by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Community hype and speculation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A guaranteed bank deposit rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'A meme coin is often driven mainly by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A guaranteed bank deposit rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A fixed electricity price', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'A meme coin is often driven mainly by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A fixed electricity price'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Creating a token on an existing chain usually requires what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokensmemecoins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Creating a token on an existing chain usually requires what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deploying or using a token contract', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Creating a token on an existing chain usually requires what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deploying or using a token contract'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Building a new internet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Creating a token on an existing chain usually requires what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Building a new internet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replacing all wallets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Creating a token on an existing chain usually requires what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replacing all wallets'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Creating a token on an existing chain usually requires what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokensmemecoins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Creating a token on an existing chain usually requires what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deploying or using a token contract', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Creating a token on an existing chain usually requires what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deploying or using a token contract'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Building a new internet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Creating a token on an existing chain usually requires what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Building a new internet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replacing all wallets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Creating a token on an existing chain usually requires what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replacing all wallets'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Low liquidity in a meme coin can cause what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokensmemecoins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Low liquidity in a meme coin can cause what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Large price moves on modest trades', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Low liquidity in a meme coin can cause what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Large price moves on modest trades'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Instant bank insurance', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Low liquidity in a meme coin can cause what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Instant bank insurance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Zero transaction fees forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Low liquidity in a meme coin can cause what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Zero transaction fees forever'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Low liquidity in a meme coin can cause what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokensmemecoins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Low liquidity in a meme coin can cause what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Large price moves on modest trades', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Low liquidity in a meme coin can cause what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Large price moves on modest trades'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Instant bank insurance', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Low liquidity in a meme coin can cause what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Instant bank insurance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Zero transaction fees forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Low liquidity in a meme coin can cause what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Zero transaction fees forever'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why check a token contract before buying?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokensmemecoins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why check a token contract before buying?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To avoid fakes or malicious contracts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Why check a token contract before buying?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To avoid fakes or malicious contracts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To change the blockchain logo', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Why check a token contract before buying?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To change the blockchain logo'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To increase monitor size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Why check a token contract before buying?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To increase monitor size'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why check a token contract before buying?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'tokensmemecoins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why check a token contract before buying?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To avoid fakes or malicious contracts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Why check a token contract before buying?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To avoid fakes or malicious contracts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To change the blockchain logo', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Why check a token contract before buying?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To change the blockchain logo'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To increase monitor size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tokensmemecoins'
  AND q.question_title = 'Why check a token contract before buying?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To increase monitor size'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Selling crypto for fiat can create what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotaxbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Selling crypto for fiat can create what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A taxable gain or loss', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Selling crypto for fiat can create what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A taxable gain or loss'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new blockchain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Selling crypto for fiat can create what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new blockchain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A free mining rig', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Selling crypto for fiat can create what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A free mining rig'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Selling crypto for fiat can create what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotaxbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Selling crypto for fiat can create what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A taxable gain or loss', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Selling crypto for fiat can create what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A taxable gain or loss'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new blockchain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Selling crypto for fiat can create what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new blockchain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A free mining rig', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Selling crypto for fiat can create what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A free mining rig'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Cost basis is used to calculate what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotaxbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Cost basis is used to calculate what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Gain or loss on a disposal', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Cost basis is used to calculate what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Gain or loss on a disposal'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The next block hash', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Cost basis is used to calculate what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The next block hash'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A wallet color theme', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Cost basis is used to calculate what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A wallet color theme'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Cost basis is used to calculate what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotaxbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Cost basis is used to calculate what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Gain or loss on a disposal', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Cost basis is used to calculate what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Gain or loss on a disposal'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The next block hash', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Cost basis is used to calculate what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The next block hash'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A wallet color theme', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Cost basis is used to calculate what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A wallet color theme'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Swapping one coin for another may be treated how in some places?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotaxbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Swapping one coin for another may be treated how in some places?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'As a taxable disposal', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Swapping one coin for another may be treated how in some places?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'As a taxable disposal'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'As a free bank transfer with no record', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Swapping one coin for another may be treated how in some places?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'As a free bank transfer with no record'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'As deleting the ledger', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Swapping one coin for another may be treated how in some places?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'As deleting the ledger'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Swapping one coin for another may be treated how in some places?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotaxbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Swapping one coin for another may be treated how in some places?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'As a taxable disposal', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Swapping one coin for another may be treated how in some places?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'As a taxable disposal'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'As a free bank transfer with no record', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Swapping one coin for another may be treated how in some places?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'As a free bank transfer with no record'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'As deleting the ledger', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Swapping one coin for another may be treated how in some places?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'As deleting the ledger'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Keeping trade records helps with what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotaxbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Keeping trade records helps with what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reporting gains, losses, and income', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Keeping trade records helps with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reporting gains, losses, and income'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increasing hash rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Keeping trade records helps with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increasing hash rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hiding a seed phrase', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Keeping trade records helps with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hiding a seed phrase'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Keeping trade records helps with what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotaxbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Keeping trade records helps with what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reporting gains, losses, and income', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Keeping trade records helps with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reporting gains, losses, and income'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increasing hash rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Keeping trade records helps with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increasing hash rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hiding a seed phrase', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Keeping trade records helps with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hiding a seed phrase'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Staking rewards may be treated as what in some tax systems?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotaxbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Staking rewards may be treated as what in some tax systems?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Income when received', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Staking rewards may be treated as what in some tax systems?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Income when received'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A password reset', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Staking rewards may be treated as what in some tax systems?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A password reset'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A hardware warranty', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Staking rewards may be treated as what in some tax systems?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A hardware warranty'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Staking rewards may be treated as what in some tax systems?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptotaxbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Staking rewards may be treated as what in some tax systems?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Income when received', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Staking rewards may be treated as what in some tax systems?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Income when received'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A password reset', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Staking rewards may be treated as what in some tax systems?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A password reset'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A hardware warranty', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptotaxbasics'
  AND q.question_title = 'Staking rewards may be treated as what in some tax systems?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A hardware warranty'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A hardware wallet keeps private keys where?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'hardwarewallets'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A hardware wallet keeps private keys where?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'On a dedicated offline device', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'A hardware wallet keeps private keys where?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'On a dedicated offline device'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'In a public block explorer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'A hardware wallet keeps private keys where?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'In a public block explorer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'On a social media profile', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'A hardware wallet keeps private keys where?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'On a social media profile'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A hardware wallet keeps private keys where?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'hardwarewallets'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A hardware wallet keeps private keys where?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'On a dedicated offline device', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'A hardware wallet keeps private keys where?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'On a dedicated offline device'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'In a public block explorer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'A hardware wallet keeps private keys where?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'In a public block explorer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'On a social media profile', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'A hardware wallet keeps private keys where?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'On a social media profile'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Signing on a hardware wallet usually requires what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'hardwarewallets'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Signing on a hardware wallet usually requires what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Physical confirmation on the device', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'Signing on a hardware wallet usually requires what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Physical confirmation on the device'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Publishing the seed phrase', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'Signing on a hardware wallet usually requires what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Publishing the seed phrase'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Turning off the blockchain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'Signing on a hardware wallet usually requires what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Turning off the blockchain'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Signing on a hardware wallet usually requires what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'hardwarewallets'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Signing on a hardware wallet usually requires what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Physical confirmation on the device', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'Signing on a hardware wallet usually requires what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Physical confirmation on the device'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Publishing the seed phrase', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'Signing on a hardware wallet usually requires what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Publishing the seed phrase'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Turning off the blockchain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'Signing on a hardware wallet usually requires what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Turning off the blockchain'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why buy a hardware wallet from a trusted source?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'hardwarewallets'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why buy a hardware wallet from a trusted source?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A tampered device can steal funds', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'Why buy a hardware wallet from a trusted source?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A tampered device can steal funds'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It changes coin prices', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'Why buy a hardware wallet from a trusted source?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It changes coin prices'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It deletes old blocks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'Why buy a hardware wallet from a trusted source?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It deletes old blocks'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why buy a hardware wallet from a trusted source?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'hardwarewallets'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why buy a hardware wallet from a trusted source?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A tampered device can steal funds', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'Why buy a hardware wallet from a trusted source?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A tampered device can steal funds'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It changes coin prices', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'Why buy a hardware wallet from a trusted source?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It changes coin prices'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It deletes old blocks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'Why buy a hardware wallet from a trusted source?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It deletes old blocks'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The recovery seed for a hardware wallet should be stored how?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'hardwarewallets'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The recovery seed for a hardware wallet should be stored how?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Offline and privately', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'The recovery seed for a hardware wallet should be stored how?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Offline and privately'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'In a public tweet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'The recovery seed for a hardware wallet should be stored how?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'In a public tweet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'In an exchange chat', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'The recovery seed for a hardware wallet should be stored how?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'In an exchange chat'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The recovery seed for a hardware wallet should be stored how?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'hardwarewallets'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The recovery seed for a hardware wallet should be stored how?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Offline and privately', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'The recovery seed for a hardware wallet should be stored how?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Offline and privately'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'In a public tweet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'The recovery seed for a hardware wallet should be stored how?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'In a public tweet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'In an exchange chat', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'The recovery seed for a hardware wallet should be stored how?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'In an exchange chat'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A hardware wallet still needs what to broadcast a transaction?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'hardwarewallets'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A hardware wallet still needs what to broadcast a transaction?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A connected app or computer', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'A hardware wallet still needs what to broadcast a transaction?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A connected app or computer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A printed newspaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'A hardware wallet still needs what to broadcast a transaction?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A printed newspaper'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A mining pool contract', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'A hardware wallet still needs what to broadcast a transaction?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A mining pool contract'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A hardware wallet still needs what to broadcast a transaction?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'hardwarewallets'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A hardware wallet still needs what to broadcast a transaction?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A connected app or computer', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'A hardware wallet still needs what to broadcast a transaction?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A connected app or computer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A printed newspaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'A hardware wallet still needs what to broadcast a transaction?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A printed newspaper'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A mining pool contract', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'hardwarewallets'
  AND q.question_title = 'A hardware wallet still needs what to broadcast a transaction?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A mining pool contract'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A cross-chain bridge moves assets between what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'crosschainbridges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A cross-chain bridge moves assets between what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Different blockchains', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'A cross-chain bridge moves assets between what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Different blockchains'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Two folders on one laptop', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'A cross-chain bridge moves assets between what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Two folders on one laptop'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A keyboard and a mouse', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'A cross-chain bridge moves assets between what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A keyboard and a mouse'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A cross-chain bridge moves assets between what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'crosschainbridges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A cross-chain bridge moves assets between what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Different blockchains', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'A cross-chain bridge moves assets between what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Different blockchains'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Two folders on one laptop', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'A cross-chain bridge moves assets between what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Two folders on one laptop'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A keyboard and a mouse', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'A cross-chain bridge moves assets between what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A keyboard and a mouse'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A lock-and-mint bridge typically does what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'crosschainbridges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A lock-and-mint bridge typically does what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Locks tokens on one chain and mints a representation on another', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'A lock-and-mint bridge typically does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Locks tokens on one chain and mints a representation on another'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes both chains', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'A lock-and-mint bridge typically does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes both chains'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Prints paper receipts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'A lock-and-mint bridge typically does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Prints paper receipts'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A lock-and-mint bridge typically does what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'crosschainbridges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A lock-and-mint bridge typically does what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Locks tokens on one chain and mints a representation on another', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'A lock-and-mint bridge typically does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Locks tokens on one chain and mints a representation on another'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes both chains', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'A lock-and-mint bridge typically does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes both chains'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Prints paper receipts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'A lock-and-mint bridge typically does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Prints paper receipts'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Bridge risk includes what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'crosschainbridges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Bridge risk includes what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Smart contract bugs or validator compromise', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Bridge risk includes what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Smart contract bugs or validator compromise'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A larger monitor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Bridge risk includes what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A larger monitor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A longer username', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Bridge risk includes what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A longer username'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Bridge risk includes what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'crosschainbridges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Bridge risk includes what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Smart contract bugs or validator compromise', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Bridge risk includes what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Smart contract bugs or validator compromise'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A larger monitor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Bridge risk includes what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A larger monitor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A longer username', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Bridge risk includes what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A longer username'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Wrapped tokens represent what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'crosschainbridges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Wrapped tokens represent what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An asset from another chain', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Wrapped tokens represent what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An asset from another chain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A physical coin in plastic', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Wrapped tokens represent what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A physical coin in plastic'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A deleted wallet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Wrapped tokens represent what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A deleted wallet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Wrapped tokens represent what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'crosschainbridges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Wrapped tokens represent what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An asset from another chain', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Wrapped tokens represent what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An asset from another chain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A physical coin in plastic', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Wrapped tokens represent what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A physical coin in plastic'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A deleted wallet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Wrapped tokens represent what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A deleted wallet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why might a user bridge funds?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'crosschainbridges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why might a user bridge funds?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To use apps or liquidity on another network', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Why might a user bridge funds?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To use apps or liquidity on another network'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To erase transaction history', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Why might a user bridge funds?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To erase transaction history'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To disable confirmations', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Why might a user bridge funds?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To disable confirmations'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why might a user bridge funds?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'crosschainbridges'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why might a user bridge funds?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To use apps or liquidity on another network', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Why might a user bridge funds?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To use apps or liquidity on another network'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To erase transaction history', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Why might a user bridge funds?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To erase transaction history'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To disable confirmations', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'crosschainbridges'
  AND q.question_title = 'Why might a user bridge funds?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To disable confirmations'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A wallet address can act as what in Web3 apps?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'web3identity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A wallet address can act as what in Web3 apps?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A public account identifier', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'A wallet address can act as what in Web3 apps?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A public account identifier'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A government passport number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'A wallet address can act as what in Web3 apps?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A government passport number'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A home street address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'A wallet address can act as what in Web3 apps?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A home street address'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A wallet address can act as what in Web3 apps?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'web3identity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A wallet address can act as what in Web3 apps?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A public account identifier', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'A wallet address can act as what in Web3 apps?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A public account identifier'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A government passport number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'A wallet address can act as what in Web3 apps?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A government passport number'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A home street address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'A wallet address can act as what in Web3 apps?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A home street address'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Sign-in with a wallet usually asks the user to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'web3identity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Sign-in with a wallet usually asks the user to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sign a message with the wallet key', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'Sign-in with a wallet usually asks the user to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sign a message with the wallet key'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Publish the seed phrase', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'Sign-in with a wallet usually asks the user to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Publish the seed phrase'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Send all funds to the site', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'Sign-in with a wallet usually asks the user to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Send all funds to the site'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Sign-in with a wallet usually asks the user to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'web3identity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Sign-in with a wallet usually asks the user to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sign a message with the wallet key', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'Sign-in with a wallet usually asks the user to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sign a message with the wallet key'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Publish the seed phrase', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'Sign-in with a wallet usually asks the user to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Publish the seed phrase'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Send all funds to the site', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'Sign-in with a wallet usually asks the user to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Send all funds to the site'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An ENS-style name maps a readable name to what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'web3identity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An ENS-style name maps a readable name to what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A wallet address', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'An ENS-style name maps a readable name to what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A wallet address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A mining pool password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'An ENS-style name maps a readable name to what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A mining pool password'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A bank PIN', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'An ENS-style name maps a readable name to what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A bank PIN'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An ENS-style name maps a readable name to what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'web3identity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An ENS-style name maps a readable name to what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A wallet address', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'An ENS-style name maps a readable name to what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A wallet address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A mining pool password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'An ENS-style name maps a readable name to what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A mining pool password'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A bank PIN', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'An ENS-style name maps a readable name to what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A bank PIN'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why avoid signing unknown wallet messages?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'web3identity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why avoid signing unknown wallet messages?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A signature can authorize unexpected actions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'Why avoid signing unknown wallet messages?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A signature can authorize unexpected actions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It changes the weather', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'Why avoid signing unknown wallet messages?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It changes the weather'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It reformats the disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'Why avoid signing unknown wallet messages?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It reformats the disk'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why avoid signing unknown wallet messages?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'web3identity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why avoid signing unknown wallet messages?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A signature can authorize unexpected actions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'Why avoid signing unknown wallet messages?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A signature can authorize unexpected actions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It changes the weather', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'Why avoid signing unknown wallet messages?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It changes the weather'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It reformats the disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'Why avoid signing unknown wallet messages?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It reformats the disk'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'On-chain reputation systems may use what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'web3identity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'On-chain reputation systems may use what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Public activity linked to an address', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'On-chain reputation systems may use what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Public activity linked to an address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Private seed phrases', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'On-chain reputation systems may use what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Private seed phrases'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Offline paper IDs only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'On-chain reputation systems may use what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Offline paper IDs only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'On-chain reputation systems may use what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'web3identity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'On-chain reputation systems may use what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Public activity linked to an address', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'On-chain reputation systems may use what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Public activity linked to an address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Private seed phrases', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'On-chain reputation systems may use what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Private seed phrases'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Offline paper IDs only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'web3identity'
  AND q.question_title = 'On-chain reputation systems may use what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Offline paper IDs only'
);

UPDATE course
SET trending = 1
WHERE course_name IN ('cryptoessentials', 'bitcoinbasics', 'ethereumfundamentals', 'stablecoinsexplained', 'cryptowalletskeys');


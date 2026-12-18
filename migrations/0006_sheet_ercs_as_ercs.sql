-- Numbering-sheet rows whose PR is in ethereum/ERCs but whose type column was blank or EIP
-- went in as EIPs in Layer 1. Make them ERCs in Developers, and move the stories they head.
UPDATE items SET
    section = 'developers',
    tag = 'ERCs',
    title = 'ERC-' || substr(title, 5),
    uid = 'eipsheet:ERC:' || eip,
    extra = json_set(extra, '$.type', 'ERC')
  WHERE source_id = 'eip-sheet' AND title LIKE 'EIP-%'
    AND json_extract(extra, '$.prUrl') LIKE 'https://github.com/ethereum/ERCs/pull/%';
UPDATE stories SET section = 'developers'
  WHERE section = 'l1' AND headline_item_id IN (
    SELECT id FROM items WHERE source_id = 'eip-sheet' AND json_extract(extra, '$.type') = 'ERC');

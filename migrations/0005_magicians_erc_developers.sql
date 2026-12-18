-- Ethereum Magicians topics about an ERC that were posted in an EIPs category went into Layer 1.
-- Move those already in the river, and the stories they head, to Developers.
UPDATE items SET section = 'developers'
  WHERE source_id = 'magicians' AND section = 'l1'
    AND (title GLOB '*ERC-[0-9]*' OR title GLOB '*ERC[0-9]*' OR title GLOB '*ERC [0-9]*' OR title GLOB '*ERCs*')
    AND title NOT GLOB '*EIP*';
UPDATE stories SET section = 'developers'
  WHERE section = 'l1' AND headline_item_id IN (SELECT id FROM items WHERE source_id = 'magicians' AND section = 'developers');

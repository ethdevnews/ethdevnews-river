-- Vitalik's blog moved from Research to General. Move the posts already in the river, and their stories.
UPDATE items SET section = 'general' WHERE source_id = 'vitalik-blog' AND section = 'research';
UPDATE stories SET section = 'general' WHERE section = 'research' AND headline_item_id IN (SELECT id FROM items WHERE source_id = 'vitalik-blog');

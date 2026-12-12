-- Links stored with repeated slashes in the path (e.g. https://soliditylang.org///blog/...).
UPDATE items SET url = replace(url, '///', '/'), canonical_url = replace(canonical_url, '///', '/') WHERE url LIKE 'https://%///%';

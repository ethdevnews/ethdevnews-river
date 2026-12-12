-- Release titles stored before the fix could end in a stray ": v" (e.g. "Nethermind 2.3.0: v").
UPDATE items SET title = substr(title, 1, length(title) - 3) WHERE kind = 'release' AND title LIKE '%: v';

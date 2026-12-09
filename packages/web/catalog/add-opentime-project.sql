-- One-time catalog update. Run against the existing projects database.
-- Safe to rerun; preserves any existing OpenTime.date entry and its settings.
INSERT INTO projects (
  title, url, tagline, description, image_url, hidden, featured, sort_order,
  created_at, updated_at
)
SELECT
  'OpenTime.date',
  'https://opentime.date/',
  'Find a time everyone can meet',
  'Create a free availability poll, share the link, and see when everyone is free. No sign-in required. Built on the open-source Timeful project.',
  'https://storage.googleapis.com/runable-templates/cli-uploads%2Fx5YsHd9rzWgCGKet1qekMkk5LbZWNs8f%2Fu4G8YtQMMTzzoqt-ZajtB%2Fopentime-project.webp',
  0, 0,
  (SELECT coalesce(min(sort_order), 0) - 10 FROM projects),
  unixepoch(), unixepoch()
WHERE NOT EXISTS (
  SELECT 1 FROM projects
  WHERE rtrim(lower(trim(url)), '/') IN (
    'https://opentime.date', 'http://opentime.date', 'opentime.date'
  )
);
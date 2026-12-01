-- The backend used to follow the droplet's time zone, UTC, so an expense given a `date` was stored
-- at UTC midnight. It now keeps Argentina's calendar (America/Argentina/Buenos_Aires: UTC-3, no
-- DST), whose midnight is 03:00 UTC, so move those expenses there to keep them on the day that was
-- picked. Expenses recorded "now" are instants with milliseconds, never exactly midnight.
UPDATE `Expense`
SET `createdAt` = substr(`createdAt`, 1, 11) || '03:00:00.000+00:00'
WHERE `createdAt` GLOB '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]T00:00:00.000+00:00';

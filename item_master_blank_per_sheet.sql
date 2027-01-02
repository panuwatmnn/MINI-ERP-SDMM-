-- Run once in Supabase SQL Editor.
-- Adds the blank-per-sheet count to item_master.
-- Postgres always adds a new column at the end of the table, so it lands after all existing columns.
-- The Item Master screen can still show it right after UOM.
alter table public.item_master add column if not exists blank_per_sheet numeric;

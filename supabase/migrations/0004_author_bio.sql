-- Optional short blurb shown under the author's name on an article.
alter table public.blog_posts add column if not exists author_bio text;

-- Make the API pick up the new column straight away.
notify pgrst, 'reload schema';

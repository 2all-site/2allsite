-- 2ALL admin cheat-sheet. Run ONE statement at a time in Supabase > SQL Editor. (Replace the placeholders.)

-- ===== Accounts =====
-- Suspend an account by email (they can no longer use the site; they see "Your account is suspended"; their profile and jobs disappear):
update public.profiles set status = 'suspended' where id = (select id from auth.users where email = 'person@example.com');

-- Bring an account back:
update public.profiles set status = 'active' where id = (select id from auth.users where email = 'person@example.com');

-- Find someone by name:
select p.id, p.display_name, p.role, p.age_group, p.status, u.email from public.profiles p join auth.users u on u.id = p.id where p.display_name ilike '%name%';

-- Delete an account completely (profile, messages, files records):
delete from auth.users where email = 'person@example.com';

-- (Stronger: Supabase > Authentication > Users > the three dots > "Ban user" blocks sign-in entirely.)

-- ===== Reports and safety =====
select r.created_at, r.reason, r.thread_id, p.display_name as reporter from public.reports r join public.profiles p on p.id = r.reporter_id order by r.created_at desc;
select m.created_at, m.thread_id, m.sender_id, m.body from public.messages m where m.flagged order by m.created_at desc;   -- messages with phone numbers / WhatsApp / Telegram

-- ===== Learning: courses (use real YouTube video ids that YOU reviewed; the id is the part after v= in the link) =====
insert into public.courses (field, title_en, title_ar, youtube_id) values ('design', 'Course title', 'عنوان الكورس', 'YOUTUBE_VIDEO_ID');   -- field: design | edit | code
update public.courses set active = false where id = 1;   -- hide a course

-- ===== Contests =====
insert into public.contests (title_en, title_ar, ends_at) values ('Logo for a school club', 'شعار لنادٍ مدرسي', '2027-01-31 23:59+02');

-- ===== Points: review the pictures first (Storage > proofs), then decide =====
select s.id, s.kind, s.ref, s.note, s.image_paths, p.display_name, s.created_at from public.submissions s join public.profiles p on p.id = s.user_id where s.status = 'pending' order by s.created_at;
select public.award_submission(12, 10, 'Nice work');      -- submission id, points, short note shown to the member
select public.reject_submission(12, 'Please show your own progress');

-- ===== Settings =====
update public.app_settings set parent_approval_required = true;    -- minors must be approved by a parent email first (also set PARENT_APPROVAL_REQUIRED: true in js/config.js and set up the email function)
update public.app_settings set minors_enabled = false;              -- stop new sign-ups under 18 (also set ENABLE_MINORS: false in js/config.js)

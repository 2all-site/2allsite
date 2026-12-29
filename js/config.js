// ===== Fill these in before publishing =====
export const CONFIG = {
  // From Supabase: Project Settings > API. The anon key is safe to publish; security comes from the database rules (RLS) in supabase/schema.sql.
  SUPABASE_URL: 'https://ezgwbeflpgcawbncawto.supabase.co',
  SUPABASE_ANON_KEY: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImV6Z3diZWZscGdjYXdibmNhd3RvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTgzODk5NzksImV4cCI6MjExMzk2NTk3OX0.MWSaoAIH0SqJHG6YKXoTglsoHFUtB8wORpdlJW5kQh4',

  // Shown in the Terms and Privacy pages and the footer.
  OWNER_NAME: '2all site ',        // your name or company name
  CONTACT_EMAIL: '2allsitebyabdo@gmail.com',     // e.g. support@your-domain.com (used for privacy requests and reports)
  COUNTRY: 'Egypt',

  // Version/date of the legal texts in js/legal.js. Change both whenever you change the texts.
  TERMS_VERSION: '2026-12',
  LEGAL_UPDATED: '2026-12-18',

  // Ages 11-17 can join the learning / contest spaces. Keep these two in sync with the database (see README).
  ENABLE_MINORS: true,
  PARENT_APPROVAL_REQUIRED: false   // false: the child confirms that a parent/guardian knows and agrees. true: a parent must approve by email first (needs the email function).
};

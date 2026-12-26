-- KJ Financez 2027 migration (schema financeiq). Idempotent.

CREATE TABLE IF NOT EXISTS financeiq.goals (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  key text unique, title text, target_value numeric, current_value numeric, unit text, target_date date, status text default 'active', notes text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);
ALTER TABLE financeiq.goals ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "anon_all" ON financeiq.goals;
CREATE POLICY "anon_all" ON financeiq.goals FOR ALL TO anon USING (true) WITH CHECK (true);
GRANT ALL ON financeiq.goals TO anon, authenticated, service_role;

CREATE TABLE IF NOT EXISTS financeiq.goal_milestones (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  goal_key text, title text, due_date date, done boolean default false, done_at timestamptz,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);
ALTER TABLE financeiq.goal_milestones ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "anon_all" ON financeiq.goal_milestones;
CREATE POLICY "anon_all" ON financeiq.goal_milestones FOR ALL TO anon USING (true) WITH CHECK (true);
GRANT ALL ON financeiq.goal_milestones TO anon, authenticated, service_role;

CREATE TABLE IF NOT EXISTS financeiq.credit_applications (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  applied_on date, lender text, type text check (type in ('business','personal')), requested_amount numeric, approved_amount numeric, status text default 'pending' check (status in ('pending','approved','denied')), hard_inquiry boolean default false, notes text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);
ALTER TABLE financeiq.credit_applications ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "anon_all" ON financeiq.credit_applications;
CREATE POLICY "anon_all" ON financeiq.credit_applications FOR ALL TO anon USING (true) WITH CHECK (true);
GRANT ALL ON financeiq.credit_applications TO anon, authenticated, service_role;

CREATE TABLE IF NOT EXISTS financeiq.opportunities (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text, category text, url text, amount_text text, eligibility_notes text, status text default 'to_check' check (status in ('to_check','applied','not_eligible','won')), deadline date, phone text, age_min int, income_based boolean default false, kind text check (kind in ('discount','program','tax','loan','grant')), last_verified date,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);
ALTER TABLE financeiq.opportunities ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "anon_all" ON financeiq.opportunities;
CREATE POLICY "anon_all" ON financeiq.opportunities FOR ALL TO anon USING (true) WITH CHECK (true);
GRANT ALL ON financeiq.opportunities TO anon, authenticated, service_role;

CREATE TABLE IF NOT EXISTS financeiq.savings_log (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  opportunity_id uuid, month date, amount numeric, item text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);
ALTER TABLE financeiq.savings_log ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "anon_all" ON financeiq.savings_log;
CREATE POLICY "anon_all" ON financeiq.savings_log FOR ALL TO anon USING (true) WITH CHECK (true);
GRANT ALL ON financeiq.savings_log TO anon, authenticated, service_role;

CREATE TABLE IF NOT EXISTS financeiq.deployment_plans (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text, credit_line_amount numeric, apr numeric, promo_end date, purchase_desc text, expected_monthly_return numeric, months int, status text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);
ALTER TABLE financeiq.deployment_plans ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "anon_all" ON financeiq.deployment_plans;
CREATE POLICY "anon_all" ON financeiq.deployment_plans FOR ALL TO anon USING (true) WITH CHECK (true);
GRANT ALL ON financeiq.deployment_plans TO anon, authenticated, service_role;

CREATE TABLE IF NOT EXISTS financeiq.goal_interview (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  answers jsonb,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);
ALTER TABLE financeiq.goal_interview ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "anon_all" ON financeiq.goal_interview;
CREATE POLICY "anon_all" ON financeiq.goal_interview FOR ALL TO anon USING (true) WITH CHECK (true);
GRANT ALL ON financeiq.goal_interview TO anon, authenticated, service_role;

CREATE TABLE IF NOT EXISTS financeiq.deals (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text, industry text, asking_price numeric, sde numeric, revenue numeric, owner_hours_week numeric, location text, source_url text, stage text default 'found' check (stage in ('found','contacted','nda','loi','diligence','closed','passed')), notes text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);
ALTER TABLE financeiq.deals ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "anon_all" ON financeiq.deals;
CREATE POLICY "anon_all" ON financeiq.deals FOR ALL TO anon USING (true) WITH CHECK (true);
GRANT ALL ON financeiq.deals TO anon, authenticated, service_role;

CREATE TABLE IF NOT EXISTS financeiq.buy_box (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  industry_list text, min_price numeric, max_price numeric, min_sde numeric, max_owner_hours numeric, location_pref text, notes text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);
ALTER TABLE financeiq.buy_box ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "anon_all" ON financeiq.buy_box;
CREATE POLICY "anon_all" ON financeiq.buy_box FOR ALL TO anon USING (true) WITH CHECK (true);
GRANT ALL ON financeiq.buy_box TO anon, authenticated, service_role;

CREATE TABLE IF NOT EXISTS financeiq.academy_progress (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  lesson_key text unique, done boolean default false, done_at timestamptz,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);
ALTER TABLE financeiq.academy_progress ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "anon_all" ON financeiq.academy_progress;
CREATE POLICY "anon_all" ON financeiq.academy_progress FOR ALL TO anon USING (true) WITH CHECK (true);
GRANT ALL ON financeiq.academy_progress TO anon, authenticated, service_role;

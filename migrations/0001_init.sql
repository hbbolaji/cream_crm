-- 001_init
-- CREAM CRM Schema

-- People who can sign in
CREATE TABLE users (
  id BIGSERIAL PRIMARY KEY, 
  name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  password_hash TEXT NOT NULL,
  role TEXT NOT NULL DEFAULT 'member' CHECK(role IN ('admin', 'member')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- People who can buy
CREATE TABLE leads (
  id BIGSERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  company TEXT NOT NULL DEFAULT '',
  email TEXT NOT NULL UNIQUE DEFAULT '',
  phone TEXT NOT NULL DEFAULT '',
  source TEXT NOT NULL DEFAULT 'Website' CHECK(source IN ('Website', 'Referral', 'Social Media', 'Email', 'Cold Call', 'Other')),
  stage TEXT NOT NULL DEFAULT 'New' CHECK(stage IN ('New', 'Contacted', 'Qualifed', 'Unqualified')),
  status TEXT NOT NULL DEFAULT 'Active' CHECK(status IN ('Active', 'Inactive')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- People who buy
CREATE TABLE customers (
  id BIGSERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  company TEXT NOT NULL DEFAULT '',
  email TEXT NOT NULL UNIQUE DEFAULT '',
  phone TEXT NOT NULL DEFAULT '',
  notes TEXT NOT NULL DEFAULT '',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Money on the way
CREATE TABLE deals (
  id BIGSERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  amount DOUBLE PRECISION NOT NULL DEFAULT 0 CHECK( amount >= 0 ),
  stage TEXT NOT NULL DEFAULT 'New' CHECK(stage IN ('New', 'Qualified', 'Proposal', 'Negotiation', 'Lost', 'Won')),
  exected_close DATE,
  customer_id BIGINT REFERENCES customers(id) ON DELETE SET NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

--Calls, Meetings, Emails and Tasks
CREATE TABLE activities (
  id BIGSERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  related_to TEXT NOT NULL DEFAULT '',
  activity_type TEXT NOT NULL DEFAULT 'Call' CHECK(activity_type IN ('Call', 'Meeting', 'Email', 'Task')),
  due_at TIMESTAMPTZ,
  status TEXT NOT NULL DEFAULT 'Pending' CHECK(status IN ('Pending', 'Completed')),
  notes TEXT NOT NULL DEFAULT '',
  created_by BIGINT REFERENCES users(id) ON DELETE SET NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Reports
CREATE TABLE reports (
  id BIGSERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  date_from TIMESTAMPTZ NOT NULL,
  date_to TIMESTAMPTZ NOT NULL,
  format TEXT NOT NULL DEFAULT 'PDF' CHECK(format IN ('PDF', 'CSV')),
  created_by BIGINT REFERENCES users(id) ON DELETE SET NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CHECK (date_from <= date_to)
);

-- leads are often sorted by created_at
CREATE INDEX idx_leads_created_at ON leads (created_at);

-- deals are often filtered by stage
CREATE INDEX idx_leads_stage ON leads (stage);

-- customers deal are often requested
CREATE INDEX idx_customer_deals ON customers (id);

-- activities are often sort by due_at
CREATE INDEX idx_activities_due_at ON activities (due_at);

-- =========================================
-- DEMO DATA FOR CREAM CRM
-- =========================================

-- 1. Users (People who can sign in)
-- Password hashes are dummy values for demo purposes
INSERT INTO users (name, email, password_hash, role) VALUES
('Alice Admin', 'alice@creamcrm.com', '$2b$12$dummyhashforadmin1234567890', 'admin'),
('Bob Sales', 'bob@creamcrm.com', '$2b$12$dummyhashformember12345678', 'member'),
('Charlie Support', 'charlie@creamcrm.com', '$2b$12$dummyhashformember87654321', 'member');

-- 2. Customers (People who buy)
INSERT INTO customers (name, company, email, phone, notes) VALUES
('John Doe', 'Acme Corp', 'john.doe@acme.com', '+1-555-0101', 'Long-term enterprise client. Prefers email communication.'),
('Jane Smith', 'Globex Inc', 'jane.smith@globex.com', '+1-555-0102', 'Interested in premium tier. Follow up in Q1.'),
('Michael Johnson', 'Initech', 'm.johnson@initech.com', '+1-555-0103', 'Needs custom onboarding. Technical contact is Sarah.'),
('Sarah Williams', 'Umbrella Corp', 's.williams@umbrella.com', '+1-555-0104', 'Security and compliance focused. NDA signed.');

-- 3. Leads (People who can buy)
-- Note: Using 'Qualifed' to match the exact CHECK constraint in your schema
INSERT INTO leads (name, company, email, phone, source, stage, status) VALUES
('David Brown', 'TechStart', 'david@techstart.io', '+1-555-0201', 'Website', 'New', 'Active'),
('Emily Davis', 'FutureSys', 'emily.d@futuresys.net', '+1-555-0202', 'Referral', 'Contacted', 'Active'),
('James Wilson', 'MegaCorp', 'jwilson@megacorp.com', '+1-555-0203', 'Social Media', 'Qualifed', 'Active'), 
('Olivia Martinez', 'StartupXYZ', 'olivia@startupxyz.co', '+1-555-0204', 'Cold Call', 'Unqualified', 'Inactive'),
('William Taylor', 'BigBiz', 'wtaylor@bigbiz.com', '+1-555-0205', 'Email', 'New', 'Active');

-- 4. Deals (Money on the way)
-- Note: Using 'exected_close' to match the exact column name in your schema
INSERT INTO deals (name, amount, stage, exected_close, customer_id) VALUES
('Acme Enterprise License', 50000.00, 'Won', '2026-11-15', 1),
('Globex Consulting Package', 25000.00, 'Proposal', '2027-02-10', 2),
('Initech Software Upgrade', 12000.00, 'Negotiation', '2027-01-20', 3),
('Umbrella Security Audit', 8500.00, 'Qualified', '2027-03-05', 4),
('TechStart Pilot Program', 5000.00, 'Lost', '2026-12-01', NULL);

-- 5. Activities (Calls, Meetings, Emails and Tasks)
INSERT INTO activities (title, related_to, activity_type, due_at, status, notes, created_by) VALUES
('Discovery Call with John', 'Acme Corp', 'Call', '2026-12-27 10:00:00', 'Completed', 'Discussed Q1 expansion goals.', 1),
('Proposal Review Meeting', 'Globex Inc', 'Meeting', '2026-12-28 14:00:00', 'Pending', 'Review pricing tiers with Jane.', 2),
('Send NDA to Umbrella', 'Umbrella Corp', 'Email', '2026-12-26 16:00:00', 'Completed', 'Sent via DocuSign.', 3),
('Follow up on TechStart', 'TechStart', 'Task', '2026-12-29 09:00:00', 'Pending', 'Check if they received the lost-deal feedback.', 1),
('Internal Q4 Review', 'Internal', 'Meeting', '2026-12-30 11:00:00', 'Pending', 'Review team performance and deal pipeline.', 1),
('Intro Call with FutureSys', 'FutureSys', 'Call', '2027-01-02 10:30:00', 'Pending', 'Initial outreach based on Bob''s referral.', 2);

-- 6. Reports
-- Note: Ensuring date_from <= date_to to satisfy the CHECK constraint
INSERT INTO reports (title, date_from, date_to, format, created_by) VALUES
('Q4 2026 Sales Performance', '2026-10-01 00:00:00', '2026-12-31 23:59:59', 'PDF', 1),
('Lead Conversion Analysis 2026', '2026-01-01 00:00:00', '2026-12-26 23:59:59', 'CSV', 2),
('November Activity Summary', '2026-11-01 00:00:00', '2026-11-30 23:59:59', 'PDF', 3),
('Year-End Deal Pipeline', '2026-01-01 00:00:00', '2026-12-26 23:59:59', 'CSV', 1);

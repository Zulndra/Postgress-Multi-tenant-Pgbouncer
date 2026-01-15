-- Schema per tenant --
CREATE SCHEMA tenant_a;
CREATE SCHEMA tenant_b;

-- User per tenant --
CREATE USER tenant_a_user WITH PASSWORD 'password_a';
CREATE USER tenant_b_user WITH PASSWORD 'password_b';

-- Set default schema --
ALTER ROLE tenant_a_user SET search_path = tenant_a;
ALTER ROLE tenant_b_user SET search_path = tenant_b;

-- Grant permission --
GRANT CONNECT ON DATABASE app_db TO tenant_a_user;
GRANT USAGE ON SCHEMA tenant_a TO tenant_a_user;
GRANT USAGE ON SCHEMA tenant_b TO tenant_b_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA tenant_a TO tenant_a_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA tenant_b TO tenant_b_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA tenant_a
GRANT ALL ON TABLES TO tenant_a_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA tenant_b
GRANT ALL ON TABLES TO tenant_b_user;

SELECT 'md5' || md5('password_a' || 'tenant_a_user');

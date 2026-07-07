-- grant and revoke

/* SYNTAX
GRANT privilege_type ON object_name TO user_or_role [WITH GRANT OPTION];

EXAMPLE
-- Grant SELECT privilege on the 'employees' table to the user 'john'
GRANT SELECT ON employees TO john;

-- Grant SELECT and INSERT privileges on the 'employees' table to the role 'data_analyst'
GRANT SELECT, INSERT ON employees TO data_analyst;

-- Grant ALL privileges on the 'employees' table to the user 'admin' with the option to grant these privileges to others
GRANT ALL PRIVILEGES ON employees TO admin WITH GRANT OPTION;

*/


/* SYNTAX
REVOKE privilege_type ON object_name FROM user_or_role;

EXAMPLE
-- Revoke SELECT privilege on the 'employees' table from the user 'john'
REVOKE SELECT ON employees FROM john;

-- Revoke SELECT and INSERT privileges on the 'employees' table from the role 'data_analyst'
REVOKE SELECT, INSERT ON employees FROM data_analyst;

-- Revoke ALL privileges on the 'employees' table from the user 'admin'
REVOKE ALL PRIVILEGES ON employees FROM admin;

*/
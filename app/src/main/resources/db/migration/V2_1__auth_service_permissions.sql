INSERT INTO platform (platform_name, platform_desc)
VALUES ('Auth Service', 'Authentication / Authorization Server with Roles and Permissions');
INSERT INTO platform (platform_name, platform_desc)
VALUES ('Env Service', 'Platform to hold runtime variables for different services');
INSERT INTO platform (platform_name, platform_desc)
VALUES ('Health Data', 'Application to manage / track health test results');
INSERT INTO platform (platform_name, platform_desc)
VALUES ('Personal Expenses Tracking System', 'Application to manage / budget personal finances');
INSERT INTO platform (platform_name, platform_desc)
VALUES ('Trackcase', 'Application to manage immigration / court cases');

INSERT INTO role (role_name, role_desc)
VALUES ('SUPERUSER', 'User has all and unlimited access, including hard delete');
INSERT INTO role (role_name, role_desc)
VALUES ('POWERUSER', 'User has all access, including soft delete. View access to ref/admin data');
INSERT INTO role (role_name, role_desc)
VALUES ('STANDARD', 'User has create, read and update access. No access to ref/admin data');
INSERT INTO role (role_name, role_desc)
VALUES ('GUEST', 'User has view only access. No access to ref/admin data');

INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PERMISSION_SUPERUSER', 'Superuser Permissions');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PERMISSION_CREATE', 'Can Add Permission');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PERMISSION_READ', 'Can View Permission(s)');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PERMISSION_UPDATE', 'Can Update Permission');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PERMISSION_SOFTDELETE', 'Can Soft Delete Permission');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PERMISSION_HARDDELETE', 'Can Hard Delete Permission');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PERMISSION_RESTORE', 'Can Restore Soft Deleted Permission');

INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_ROLE_CREATE', 'Can Add Role');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_ROLE_READ', 'Can View Role(s)');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_ROLE_UPDATE', 'Can Update Role');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_ROLE_SOFTDELETE', 'Can Soft Delete Role');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_ROLE_HARDDELETE', 'Can Hard Delete Role');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_ROLE_RESTORE', 'Can Restore Soft Deleted Role');

INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PROFILE_CREATE', 'Can Add Profile');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PROFILE_READ', 'Can View Profile(s)');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PROFILE_UPDATE', 'Can Update Profile');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PROFILE_SOFTDELETE', 'Can Soft Delete Profile');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PROFILE_HARDDELETE', 'Can Hard Delete Profile');

INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PLATFORM_CREATE', 'Can Add Platform');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PLATFORM_READ', 'Can View Platform(s)');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PLATFORM_UPDATE', 'Can Update Platform');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PLATFORM_SOFTDELETE', 'Can Delete Platform');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PLATFORM_HARDDELETE', 'Can Delete Platform');

INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PPR_ASSIGN', 'Can Add Role to Profile in Platform');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PPR_UNASSIGN', 'Can Remove Role from Profile in Platform');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PPR_HARDDELETE', 'Can Hard Delete Platform Profile Role');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PRP_ASSIGN', 'Can Add Role to Profile in Platform');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PRP_UNASSIGN', 'Can Remove Role from Profile in Platform');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('AUTHSVC_PRP_HARDDELETE', 'Can Hard Delete Platform Role Permission');

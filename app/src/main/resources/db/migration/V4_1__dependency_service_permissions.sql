INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_PERMISSION_SUPERUSER', 'Superuser Permissions');

INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_DEPENDENCY_READ', 'Can View Dependency(s)');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_DEPENDENCY_UPDATE', 'Can Add / Update Dependency, and Check for New Versions');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_DEPENDENCY_DELETE', 'Can Delete Dependency');

INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_LATEST_VERSION_READ', 'Can View Latest Version(s)');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_LATEST_VERSION_UPDATE', 'Can Check for and Update Latest Versions');

INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_EXCLUDED_REPO_CREATE', 'Can Add Excluded Repo');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_EXCLUDED_REPO_READ', 'Can View Excluded Repo(s)');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_EXCLUDED_REPO_DELETE', 'Can Delete Excluded Repo');

INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_GITHUB_REPO_CREATE', 'Can Add GitHub Repo');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_GITHUB_REPO_READ', 'Can View GitHub Repo(s)');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_GITHUB_REPO_DELETE', 'Can Delete GitHub Repo');

INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_REPO_LIST_READ', 'Can View Repo(s) and Repo Update Status');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_REPO_UPDATE_EXECUTE', 'Can Execute Repo Updates, including Merge, Reset and Delete Branches');

INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_FILE_UPDATE_EXECUTE', 'Can Execute File Updates');

INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_PROCESS_SUMMARY_READ', 'Can View Process Summary(s)');

INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_HELPERS_READ', 'Can View Helpers, such as Schedule and Feature Flags');
INSERT INTO permission (permission_name, permission_desc)
VALUES ('DEPSSVC_HELPERS_EXECUTE', 'Can Execute Helpers, such as Reset and Test Email');

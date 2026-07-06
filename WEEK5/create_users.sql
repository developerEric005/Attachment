-- Create Administrator
CREATE USER 'db_admin' @'localhost' IDENTIFIED BY 'Admin@123';
-- Create Clerk
CREATE USER 'court_clerk' @'localhost' IDENTIFIED BY 'Clerk@123';
-- Create Read-Only User
CREATE USER 'auditor' @'localhost' IDENTIFIED BY 'Audit@123';
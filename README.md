# Linux User & Permission Management

## Project Overview
This project demonstrates the ability to manage users, groups, and file system permissions within a Linux environment (Ubuntu/WSL).

## Technical Implementation
- **Group Creation:** Established logical departments using `groupadd`.
- **User Provisioning:** Created accounts with specific home directory requirements using `useradd`.
- **Security:** Implemented the Principle of Least Privilege (PoLP) using `chmod` (numeric/symbolic) and `chown`.

## Summary Table
| User | Role | Permissions | Home Directory |
| :--- | :--- | :--- | :--- |
| Sarah | Manager | 640 | Yes |
| Mike | Developer | Owner | Yes |
| Visitor | Guest | 400 | No |
# Mentora Mini App

A simplified mobile application demonstrating role-based dashboards for Parents, Students, and Mentors.

## Features

### Authentication Flow

* Login with mock API returning `userId`, `name`, and `role`
* Role-based navigation to dashboards

### Parent Dashboard

* View students list
* Create new student
* Student list updates automatically after creation

### Lessons Flow

* View lessons
* View sessions inside lessons
* View session details

### Mentor Dashboard

* View assigned students
* Access lessons and sessions through students

---

## Demo Login Credentials

Use the following emails to test different roles:

Parent Login
Email: `parent@test.com`
Password: any value

Student Login
Email: `student@test.com`
Password: any value

Mentor Login
Email: `mentor@test.com`
Password: any value

---

## Tech Stack

* Flutter
* Mock data (local)

---

## How to Run

1. Clone the repository
2. Run `flutter pub get`
3. Run `flutter run`

---

## Notes

* Authentication is simulated using mock data.
* The app focuses on clean architecture, role-based navigation, and reusable components.

[Back to the portfolio](./README.md)

# MASAHA · Accessible campus parking

**Engineering Design II (IE-202) team project · King Abdulaziz University**

## Problem and prototype

Our team explored how a campus parking system could reserve spaces, allocate accessible parking to eligible users, and make occupancy visible to operators. We built a course prototype with an Arabic web interface for reservations and an operator dashboard for occupancy, gate activity, and violation review.

## My contribution

- Developed prototype student account activation using a one-time code sent to a university email address. I tested the registration, booking, and permission flows with PostgreSQL and simulated email delivery.
- Prototyped responsive Arabic parking-status cards and an operator view for reviewing parking violations. That implementation was developed in a separate branch during the project.

## How the team system fits together

- **Application** · FastAPI handles reservations and device events. PostgreSQL stores application state. Docker Compose runs the application and database locally.
- **Physical prototype** · ESP32 firmware supports occupancy sensors, an exit barrier, and local indicators. The team prototype also explores gate image capture and plate recognition.
- **Verification** · The team supplied a simulator and scripts for exercising bookings, device events, and gate-photo handling.

Our team presented the prototype in December 2026. MASAHA was developed as a course prototype for demonstration and testing.

## Team credit

MASAHA was built by the original IE-202 team. The application, firmware, and gate-recognition work described here are team outputs. The contributions above describe my own work on the project.

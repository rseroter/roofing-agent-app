# Roofing Agent App

This project is a multi-component application designed to automate the process of booking roofing appointments and generating invoices. It leverages a microservices architecture with event-driven communication.

## Architecture

The application follows an event-driven pattern, orchestrated by Google Cloud Pub/Sub.

![Application Architecture](agent-arch-full.png)

The workflow is as follows:

1.  The **Roofing Appointment Agent** interacts with the user to find and book a suitable roofing appointment. It communicates with the backend **Appointment Service** to check availability and finalize the booking.
2.  Once an appointment is successfully booked, the agent publishes a message to a **Google Cloud Pub/Sub** topic.
3.  A push subscription on this topic triggers the **Roofing Invoice Agent**.
4.  The **Invoice Agent** processes the appointment details from the Pub/Sub message, generates a PDF invoice, and stores it in **Google Cloud Storage**.
5.  The agent can also connect to a **PostgreSQL Database** to retrieve and include special offers in the invoice.

## Components

### Appointment Agent

The `appointment-agent` is a Python-based agent built with the Google ADK (Agent Development Kit). Its primary responsibilities are:

*   Interacting with users to understand their roofing needs (e.g., service type, location).
*   Checking for available appointment slots by communicating with the `appointment-service`.
*   Considering the weather forecast to recommend appointments on days with suitable weather conditions.
*   Booking appointments on behalf of the user.
*   Publishing a message to Google Cloud Pub/Sub upon successful booking.

### Appointment Service

The `appointment-service` is a backend API developed in Go. It provides the following functionalities:

*   Exposes endpoints to retrieve available appointment slots.
*   Allows booking of new appointments.
*   Acts as the source of truth for all appointment-related data.

### Invoice Agent

The `invoice-agent` is a Java-based service built with Spring Boot. It is triggered by messages from Google Cloud Pub/Sub and is responsible for:

*   Generating PDF invoices for the roofing services rendered.
*   Storing the generated invoices in Google Cloud Storage.
*   Connecting to a PostgreSQL database to include special offers on invoices.

# 🛣️ Highway Toll Fare Computation System

A Jakarta Servlet + JSP web application that computes highway toll fares based on vehicle class, journey type, and exemption status — with cash payment and change calculation. Built for **PS-08 · Logistics & Supply Chain / Transport & Infrastructure**.

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Fare Logic](#fare-logic)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Usage](#usage)
- [Contributing](#contributing)
- [License](#license)

## Overview

The Highway Toll Fare Computation System replaces manual toll calculation at a plaza booth with a deterministic, rule-based web form. An operator selects the vehicle class and journey type, applies any exemptions, enters the cash tendered, and the servlet computes the final fare, payment status, and change due — all rendered on a styled results/receipt page.

## Features

- Base toll fare lookup by vehicle class
- Journey-type pricing rules (one-way, return trip discount, monthly pass)
- Emergency/government vehicle exemptions (fare waived to ₹0)
- Cash payment validation with automatic change calculation
- Client-side form validation (required fields, non-negative cash amount)
- Animated, responsive dashboard UI with a receipt-style results page
- Clear error handling for invalid vehicle, journey, or cash input

## Fare Logic

**Base fares by vehicle class:**

| Vehicle Class | Base Fare |
|---|---|
| Car | ₹100 |
| LCV (Light Commercial) | ₹150 |
| Bus / Truck | ₹250 |
| Multi-Axle | ₹400 |

**Journey type adjustments:**

| Journey Type | Rule |
|---|---|
| One Way | Base fare, no adjustment |
| Return Trip | `fare × 2 × 0.9` (10% off round trip) |
| Monthly Pass | `fare × 20` |

**Exemptions:** If the *Emergency Vehicle* or *Official Government Vehicle* checkbox is selected, the fare is waived to ₹0 regardless of vehicle class or journey type.

**Payment status:**
- `Payment Successful` — cash paid ≥ final fare (change is returned)
- `Insufficient Cash` — cash paid < final fare
- `Invalid Cash Amount` — cash field couldn't be parsed as a number
- `Invalid Vehicle` / `Invalid Input` — missing or unrecognized form fields

## Tech Stack

- **Backend:** Java, Jakarta Servlet API
- **View Layer:** JSP (`result.jsp`)
- **Server:** Apache Tomcat
- **Frontend:** HTML5, CSS3 (custom properties, animations), vanilla JavaScript
- **Build Tool:** Maven
- **IDE Config:** Eclipse (`.project`, `.classpath`, `.settings`)

## Project Structure

```
HighwayTollFareComputation/
├── src/
│   └── main/
│       ├── java/com/toll/
│       │   └── TollServlet.java     # Fare calculation logic
│       └── webapp/
│           ├── index.html            # Toll fare calculator form
│           ├── result.jsp            # Receipt / results page
│           └── css/
│               └── style.css         # Dashboard theme
├── build/            # Build output
├── target/           # Maven build artifacts
├── .settings/        # IDE-specific settings
├── pom.xml           # Maven project configuration
├── .classpath        # Eclipse classpath config
└── .project          # Eclipse project config
```

## Getting Started

### Prerequisites

- Java JDK 11 or higher
- Apache Maven 3.x
- Apache Tomcat 10.x (Jakarta EE namespace — `jakarta.servlet.*`)
- (Optional) Eclipse IDE for project import

### Installation

1. Clone the repository
   ```bash
   git clone https://github.com/yourusername/HighwayTollFareComputation.git
   cd HighwayTollFareComputation
   ```

2. Build the WAR file with Maven
   ```bash
   mvn clean package
   ```

3. Deploy the generated `.war` file (from `target/`) to your Tomcat `webapps/` directory, then start Tomcat.

4. Open the app in your browser:
   ```
   http://localhost:8080/HighwayTollFareComputation/
   ```

## Usage

1. Open the **Toll Fare Calculator** form on the homepage.
2. Select a **Vehicle Class** (Car, LCV, Bus/Truck, Multi-Axle).
3. Select a **Journey Type** (One Way, Return Trip, Monthly Pass).
4. Optionally check **Emergency Vehicle** or **Official Government Vehicle** to apply an exemption.
5. Enter the **Cash Payment** amount.
6. Click **Calculate Fare** to see the computed fare, payment status, and change due on the receipt page.

Example:
```
Input:  Vehicle Class = Bus/Truck, Journey = Return Trip, Cash Paid = ₹500
Fare:   250 × 2 × 0.9 = ₹450
Status: Payment Successful
Change: ₹50
```

## Contributing

Contributions are welcome. Please fork the repository, create a feature branch, and submit a pull request with a clear description of your changes.

## License

This project currently has no license specified. Add one (e.g., MIT, Apache 2.0) if you intend to share or open-source this code.

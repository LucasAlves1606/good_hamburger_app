Good Hamburger - Ordering App (Test)
This is a hamburger ordering application built in Flutter as part of a technical test. The app allows users to browse a menu, add items to a cart (with complex business rules), apply combo discounts, submit an order, and view a history of submitted orders.

--Key Features

Menu Navigation: A main screen that displays all items, with filters for "Sandwiches" and "Extras." 


Simulated Loading: The app simulates a 1-second network delay with a "Loading..." screen when fetching the menu. 


Smart Cart: Allows adding/removing items. The cart enforces business rules that prevent duplicate item types (max 1 sandwich, 1 fries, 1 soft drink per order). 



Discount Calculation: Discount logic is applied automatically in the cart based on combinations: 

Sandwich + Fries + Soft Drink = 20% discount 

Sandwich + Soft Drink = 15% discount 

Sandwich + Fries = 10% discount 


Simple Checkout: The user only needs to provide a name to submit the order. No payment is required. 



Order History: A separate screen displays all orders that have been finalized. 

Notification Badges: The AppBar shows notification "pins" on the cart icon (with the item count) and the orders icon (if any previous orders exist).


Responsive Design: The app was tested to work on different screen sizes (mobile and tablet) using the device_preview package. 

--Technologies and Libraries Used

Framework: Flutter 3.19+ 


Language: Dart 3+ 


State Management: flutter_riverpod - Used to manage the menu, cart, and order state in a reactive and scalable way. 



Testing: flutter_test - Used for unit testing the discount logic. 


Utilities:

device_preview: To test responsiveness across multiple devices.

intl: For formatting dates on the "Submitted Orders" screen.

--How to Run the Project
Prerequisites
You must have the Flutter SDK (version 3.19 or higher) installed. 

1.Clone and Install
Clone the repository:

Bash

git clone [YOUR_REPOSITORY_URL_HERE]
Navigate into the project directory:

Bash

cd good_hamburger
Install the dependencies:

Bash

flutter pub get

2.Run the Application
Connect a device or launch an emulator/simulator.

Run the app:

Bash

flutter run
The application will launch in debug mode with DevicePreview enabled, allowing you to switch between different device types (iPhone, Pixel, Tablet, etc.) to verify the layout.

--How to Run Tests
The project includes unit tests for the discount calculation logic (Bonus Requirement). 

To run all unit tests, execute the following command in your terminal:

Bash

flutter test
The tests are located in test/cart_provider_test.dart.

--Limitations and Assumptions

Data Persistence: As per the guidelines, there is no external database. The cart and order history are stored in memory (using Riverpod) and will be lost if the application is fully closed. 



Menu Data: The menu is loaded from a local menu.json file, as requested, not from a live API. 

Images: Product images are loaded locally from the assets/images/ folder.

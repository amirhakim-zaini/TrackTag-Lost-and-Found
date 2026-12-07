# TrackTag-Lost-and-Found
A web-based lost and found system where owners register a lost item, and a QR code is used to confirm the item has been returned. Built as my Final Year Project for the Diploma in Computer Science at UMPSA.

**Live demo:** http://tracktag.somee.com/

## How it works
1. The owner signs up, registers the lost item with a photo, and downloads a generated QR code.
2. A finder sees the item on the dashboard and clicks **Contact Owner**. The finder and owner exchange a proof photo by email to verify the item.
3. Once verified, the owner shows the QR code to the finder. The finder scans it, and the item's status changes from **Lost** to **Found**.

## Features
- User sign-up and login
- Item registration with photo upload
- QR code generation for each item
- Shared dashboard of lost items
- Home page with live counts of registered, found and still-missing items
- Contact Owner flow with email-based verification
- Status update (Lost to Found) through QR scan

## Tech stack
- ASP.NET (C#), .NET Framework 4.7.2
- SQL Server (LocalDB)
- HTML and CSS
- Figma (interface wireframes)
- Hosted on somee.com

## Screenshots
<img width="1888" height="850" alt="image" src="https://github.com/user-attachments/assets/e98bdd23-090b-4b4f-b2f6-c55f8c66439f" />
<img width="1893" height="847" alt="image" src="https://github.com/user-attachments/assets/ef0b32d5-f862-46a7-90a4-6741038ab91a" />
<img width="1904" height="844" alt="image" src="https://github.com/user-attachments/assets/b5cb2f17-9556-4bab-8287-fe74cdbba47a" />
<img width="1898" height="840" alt="image" src="https://github.com/user-attachments/assets/33b75440-1d6d-4ceb-80dd-c386d8476ca2" />


## Running it locally
1. Open the solution in Visual Studio 2022.
2. Make sure SQL Server LocalDB is installed. The connection string in `Web.config` points to a database named `FypDB`.
3. In `Web.config`, set `BaseUrl` to your own site address.
4. Run the project.

## Notes
This is a solo student project, built without an admin panel because it wasn't required by the assignment.

## Author
Muhammad Amir Hakim Bin Mohd Zaini
Diploma in Computer Science, UMPSA
[LinkedIn](https://www.linkedin.com/in/amir-hakim-a0a15a35b/)

# Bank-Management-System

This is a Bank Management System Database Project.



Abstract: The main aim of Bank Management Mini DBMS project is to keep record of customer transactions in the bank. 

We aim to demonstrate the use of create, read, update and delete MySQL operations through this project.

Firstly, employee registration is done in the concern bank branch. 

Branch employee creates customer account in the bank, then customer can credit amount, debit amount and check balance. 

Customer can even use different services like insurance, loan, bill payments etc.




Modules:


Bank Management Mini DBMS Project contains 4 modules:



1.	Account Holder: As the name suggests, a record of customer details.

2.	Transaction: Transactions to be made by the customer (credit amount, debit etc).

3.	Services: Additional services that customer may want like (insurance, loan etc.).

4.	Branch/Employee : Manager/Employee details of the concern bank.




SOFTWARE REQUIREMENTS:



•	Operating system 		: 	Windows XP/7/10.

•	Language		       	:	  Java ( Install JDK 8 version)

•	IDE				          :	  Netbeans 8.2 / Eclipse

•	Database			      :	  MYSQL (Install XAMPP)





# Bank-Management-System

This is a Bank Management System Database Project.


Abstract: The main aim of Bank Management Mini DBMS project is to keep record of customer transactions in the bank. 

We aim to demonstrate the use of create, read, update and delete MySQL operations through this project.

Firstly, employee registration is done in the concern bank branch. 

Branch employee creates customer account in the bank, then customer can credit amount, debit amount and check balance. 

Customer can even use different services like insurance, loan, bill payments etc.




Modules:


Bank Management Mini DBMS Project contains 4 modules:



1.	Account Holder: As the name suggests, a record of customer details.

2.	Transaction: Transactions to be made by the customer (credit amount, debit etc).

3.	Services: Additional services that customer may want like (insurance, loan etc.).

4.	Branch/Employee : Manager/Employee details of the concern bank.



SOFTWARE REQUIREMENTS:



•	Operating system 		: 	Windows 10 or later

•	Language			: 	Java (JDK 20 or 21 recommended)

•	IDE					: 	NetBeans / Eclipse / VS Code

•	Database			: 	MySQL (Install XAMPP or MySQL Server)



Technologies used:

•	JavaFX

•	MySQL



Getting started (build & run)

1. Install a JDK 20 or 21 and ensure `java -version` prints the installed version.
2. Optionally install Apache Ant or let the helper script download a portable Ant.
3. If the project uses JavaFX (it does), download the matching JavaFX SDK (e.g. JavaFX 21) and note its lib path.

Build using the provided PowerShell helper (Windows PowerShell):

```powershell
# From the project root in PowerShell
# To run using an existing Ant installation:
.\setup-and-build.ps1

# To let the script download a portable Ant and then build:
.\setup-and-build.ps1 -InstallAnt
```

If the build fails due to missing JavaFX on the classpath/module-path, run Ant with a property pointing to your JavaFX lib folder (example):

```powershell
ant -Djavafx.lib='C:\\javafx-sdk-21\\lib' clean jar
```

Run the jar (if a runnable jar is generated under `dist`):

```powershell
cd dist
java --module-path 'C:\\javafx-sdk-21\\lib' --add-modules javafx.controls,javafx.fxml -jar BankManagement.jar
```

If you prefer to open the project in NetBeans, set the project's Java platform to the installed JDK and use the IDE run action.

If you run into compilation errors, paste the Ant output here and I will help fix the code or project settings.




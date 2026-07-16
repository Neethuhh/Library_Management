create database LibraryManagement;
use LibraryManagement;

create table Branch (
Branch_Number varchar(30) primary key, 
Manager_ID varchar(30), 
Branch_Address varchar(30), 
Contact_Number varchar(15));

create table Employee(
Employee_ID varchar(30) primary key,
Employee_Name varchar(30),
Position varchar(30),
Salary int);

create table Customer(
Customer_ID varchar(30) primary key, 
Customer_Name varchar(30),
Customer_Address varchar(30),
Registration_Date Date);

create table Books(
ISBN_Number varchar(30) primary key,
Book_Title varchar(50),
Category varchar(30),
 Rental_Price float,
 status varchar(30),
 Author varchar(30));
 
 create table IssueStatus(
 Issue_ID varchar(30) primary key, 
 Customer_ID varchar(30),
 Book_Name varchar(70),
 Issue_Date date,
 ISBN_of_the_issued_book varchar(30),
 foreign key( Customer_ID) references Customer(Customer_ID));
 
 create table ReturnStatus(
 Return_ID varchar(30) primary key,
 Customer_ID varchar(30),
 Book_Name varchar(30),
 Return_Date date,
 ISBN_of_the_returned_book varchar(30),
 foreign key( Customer_ID) references Customer(Customer_ID));
 
 insert into Branch values("B001","M101","123 Main St","+919099988676"); 
 insert into Branch values("B002","M102","456 Elm St","+919099988677"); 
 insert into Branch values("B003","M103","789 Oak St","+919099988678");
 insert into Branch values("B004","M104","567 Pine St","+919099988679"); 
 insert into Branch values("B005","M105","890 Maple St","+919099988680");
 
 insert into Employee values("E101","John Doe","Manager", 60000 );
 insert into Employee values("E102","Jane Smith","Clerk" ,45000); 
 insert into Employee values("E103","Mike Johnson","Librarian",55000);
 insert into Employee values("E104","Emily Davis", "Assistant",40000); 
 insert into Employee values("E105","Sarah Brown" ,"Assistant", 42000);
 insert into Employee values("E106","Michelle Ramirez","Assistant",43000 );
 insert into Employee values("E107","Michael Thompson", "Manager" ,62000); 
 insert into Employee values("E108","Jessica Taylor","Clerk",46000); 
 insert into Employee values("E109","Daniel Anderson", "Librarian", 57000);
 insert into Employee values("E110","Laura Martinez", "Assistant",41000);
 insert into Employee values("E111", "Christopher Lee", "Manager",65000); 
 
 insert into Customer values("C101","Alice Johnson","123 Main St","2021-05-15"); 
 insert into Customer values("C102","Bob Smith","456 Elm St", "2021-06-20");
 insert into Customer values("C103","Carol Davis","789 Oak St","2021-07-10");
 insert into Customer values("C104", "Dave Wilson" ,"567 Pine St","2021-08-05"); 
 insert into Customer values("C105","Eve Brown","890 Maple St","2021-09-25"); 
 insert into Customer values("C106","Frank Thomas", "234 Cedar St","2021-10-15"); 
 insert into Customer values("C107","Grace Taylor","345 Walnut St","2021-11-20"); 
 insert into Customer values("C108", "Henry Anderson","456 Birch St","2021-12-10");
 insert into Customer values("C109","Ivy Martinez","567 Oak St","2022-01-05");
 insert into Customer values("C110" ,"Jack Wilson","678 Pine St","2022-02-25"); 
 
  
 insert into Books values("978-0-553-29698-2","The Catcher in the Rye", "Classic", 7,"Yes", "J.D. Salinger"); 
 insert into Books values("978-0-330-25864-8","Animal Farm", "Classic",5.5, "Yes","George Orwell"); 
 insert into Books values("978-0-14-118776-1","One Hundred Years of Solitude Literary","Fiction", 6.5,"Yes","Gabriel Garcia Marquez"); 
 insert into Books values("978-0-525-47535-5" ,"The Great Gatsby" ,"Classic", 8,"Yes","F. Scott Fitzgerald"); 
 insert into Books values("978-0-141-44171-6","Jane Eyre", "Classic", 4 ,"Yes","Charlotte Bronte"); 
insert into Books values("978-0-307-37840-1", "The Alchemist", "Fiction", 2.5,"Yes","Paulo Coelho"); 
insert into Books values("978-0-679-76489-8","Harry Potter and the Sorcerer's Stone","Fantasy" ,7,"Yes", "J.K. Rowling"); 
insert into Books values("978-0-7432-4722-4","The Da Vinci Code","Mystery", 8 ,"Yes","Dan Brown"); 
insert into Books values("978-0-09-957807-9","A Game of Thrones","Fantasy", 7.5,"Yes","George R.R. Martin"); 
insert into Books values("978-0-393-05081-8","A People's History of the United States","History",9 ,"Yes","Howard Zinn"); 


insert into IssueStatus values("IS101","C101" ,"The Catcher in the Rye" ,"2023-05-01","978-0-553-29698-2");
insert into IssueStatus values("IS102","C102","The Da Vinci Code", "2023-05-02"," 978-0-7432-4722-4");
insert into IssueStatus values("IS103","C103","1491:New Revelations of the Americas Before Columbus","2023-05-03","978-0-7432-7357-1");
insert into IssueStatus values("IS104","C104","Sapiens: A Brief History of Humankind","2023-05-04","978-0-307-58837-1");
insert into IssueStatus values("IS105","C105","The Diary of a Young Girl","2023-05-05","978-0-375-41398-8"); 


insert into ReturnStatus values("RS101","C101","The Catcher in the Rye","2023-06-06","978-0-553-29698-2"); 
insert into ReturnStatus values("RS102", "C102", "The Da Vinci Code", "2023-06-07","978-0-7432-4722-4"); 
insert into ReturnStatus values("RS103", "C105", "The Diary of a Young Girl", "2023-06-08", "978-0-375-41398-8"); 
insert into ReturnStatus values("RS104", "C108", "The Histories" ,"2023-06-09", "978-0-14-044930-3"); 
insert into ReturnStatus values("RS105", "C110", "A Game of Thrones", "2023-06-10", "978-0-09-957807-9");

select * from Branch;
select * from Employee;
select * from Customer;
select * from Books;
select * from  IssueStatus;
select * from ReturnStatus;
 
#QUERY
#1. Retrieve the book title, category, and rental price of all available books.
select Book_Title, Category, Rental_Price from Books where status = 'Yes';
 
#2. List the employee names and their respective salaries in descending order of salary. 
select Employee_Name,salary from Employee order by salary desc;

#3. Display the total count of books in each category. 
select Category,count(*) as Number_of_books from Books group by Category;

#4. Retrieve the employee names and their positions for employees whose salaries are above ₹50,000.
 select Employee_Name,Position from Employee where salary>50000;
 
#5. List the customer names who registered before 01-JAN-2022 and have not issued any books yet. 
select Customer_Name from Customer where Registration_Date<"2022-01-01" and Customer_ID not in (select Customer_ID from IssueStatus);

#6. Retrieve the titles of all books belonging to the History category. 
select Book_Title from Books where Category="History";

#7. Display the titles and rental prices of books whose rental price is greater than ₹7. 
select Book_Title,Rental_Price from Books where Rental_Price>7;

#8. Count the total number of customers registered in the library. 
select count(*) as total_number_of_customer from Customer;

#9. Display all employees in descending order of salary.
select * from Employee order by salary DESC; 
 
#10. Find the average salary of employees. 
select avg(salary) from Employee;

#11. Display the names of customers whose names start with the letter 'A'.
select Customer_Name from Customer where Customer_Name LIKE 'A%';
 
#12. Determine how many books are available and unavailable in the library. 
select count(*) as Available_books from Books group by status ;

#13. Display all employees working as Managers. 
select Employee_Name from Employee where position="Manager";

#14. Display the titles and authors of all books.
select Book_Title,Author from Books; 

#15. Display all customers who registered after 31-DEC-2021.
select * from Customer where Registration_Date > '2021-12-31';


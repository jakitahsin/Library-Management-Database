# Presentation Script (about 2 minutes)

**Slide 1: Title** (15 sec)
Assalamu Alaikum. Good morning, sir and everyone.
My name is Jaki Tahsin. My ID is 253-35-603, from Software Engineering, Batch 46, Section A.
Today I will present my database project. It is a Library Management Database.

**Slide 2: The problem** (12 sec)
In many libraries, records are kept in a paper register.
So it is hard to find a book, the same data is written again and again, and late returns are missed.
A database solves these problems.

**Slide 3: Six tables** (15 sec)
My database has six tables: Category, Book, Member, Staff, Borrow, and Fine.
The main table is Borrow. It shows which member took which book, and when.
Each table has a primary key, like book_id or member_id.

**Slide 4: ER diagram** (15 sec)
This is my ER diagram.
One category has many books. One member can borrow many times.
Member and Book have a many-to-many relationship, so the Borrow table sits in the middle.
And one late borrow has only one fine.

**Slide 5: Normalization** (15 sec)
At first, all data was in one messy sheet.
In 1NF, I kept one value in each cell.
In 2NF, I moved book details to the Book table.
In 3NF, I made separate tables for Category, Member, Staff, and Fine.
Now no data is repeated.

**Slide 6: Constraints** (12 sec)
I used constraints to keep the data correct.
For example, a book price can not be negative. MySQL shows an error.
And a borrowed book can not be deleted, because of the foreign key.

**Slide 7: Queries** (15 sec)
I ran all my SQL code in MySQL using XAMPP.
I used JOIN, GROUP BY, HAVING, subqueries, and functions like COUNT and AVG.
For example, the average book price is 575 taka.

**Slide 8: Challenges and learning** (10 sec)
My challenges were creating the tables in the right order and handling books that are not returned yet.
From this project, I learned ER diagrams, normalization, and SQL.

**Slide 9: Thank you** (6 sec)
That's all from my side. Thank you for listening.
If you have any questions, I am happy to answer.

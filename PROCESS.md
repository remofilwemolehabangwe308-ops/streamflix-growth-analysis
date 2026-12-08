## My Learning Process

I started by setting up the database in SQLiteOnline, importing the project database and checking that the tables were available before writing my analysis queries.

One of the first challenges I faced was working with dates and times. This was my first time using these concepts in SQL, so understanding how to work with dates, calculate differences and use date functions was confusing at first. I used AI to explain the concepts and provide examples, which helped me become more comfortable as I continued practising.

CTEs were another concept I initially struggled with. Even though I had covered them in previous tutorials, I still found the syntax confusing. I revisited my tutorials, searched for additional explanations and used AI tools such as ChatGPT and Gemini to understand how CTEs work. I asked for explanations and examples rather than asking AI to write my project queries. One thing that helped me understand CTEs was writing the query structure in my notebook first, making sure I understood each part before trying it in SQLiteOnline.

I also spent time reviewing window functions before attempting the questions. I compared concepts such as `ROW_NUMBER()`, `RANK()` and `DENSE_RANK()` to understand their differences. When I struggled to apply them, I asked AI for simple examples and then used what I had learned to work on my own queries. Surprisingly, `LAG()` and `NTILE()` were easier for me to understand than I expected. However, `PARTITION BY` is still a concept I need more practice with, especially knowing when to use it.

Some questions required more problem-solving than others. For example, I struggled with Question 19, where I had to calculate retention percentages. I tried different approaches but could not figure out how to calculate the number of active users correctly. I asked AI for guidance on which SQL concept could help. It suggested using a `CASE` statement to count active users, and I then used that idea to build my own query and calculate the retention percentage.

Whenever I got stuck, I tried to break the question into smaller parts, examine the tables, identify the information I needed and plan the query in my notebook before writing it in SQLiteOnline.

Overall, this project helped me understand that learning SQL is not just about knowing the syntax. It is about understanding the problem, choosing the right concepts and learning how to combine them. I still need more practice with `PARTITION BY`, but I am more confident working with CTEs, date functions and window functions than I was when I started.

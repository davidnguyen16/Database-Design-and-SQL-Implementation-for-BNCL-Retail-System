<h1>Database-Design-and-SQL-Implementation-for-BNCL-Retail-System</h1>

<h2 style="font-size:26px; font-weight:700;"> <b>Project Summary</b></h2>

<p>
The project <b>“BNCL Retail Database Automation & Optimization”</b> focuses on enhancing operational accuracy, consistency, 
and efficiency for BuyNowCryLater Retail (BNCL). By designing a structured database architecture supported by SQL Functions, 
Stored Procedures, and Triggers, the project directly addresses BNCL’s requirements for order management, payment processing, 
stock control, and loyalty program automation.
</p>

<p>The project unfolds in several key stages:</p>

<h3><b>1. BNCL Database Requirement Analysis</b></h3>
<p>
This phase examines BNCL’s operational background and identifies the need for automated database mechanisms. 
With BNCL transitioning from manual workflows to a structured SQL-driven system, the analysis highlights the necessity 
of incorporating strong business rules, payment constraints, stock validation, gift card logic, and loyalty point management.
This step lays the foundation for a fully optimized retail workflow.
</p>

<h3><b>2. SQL Functions, Procedures, and Trigger Design</b></h3>
<p>
This section introduces a comprehensive collection of SQL components that support BNCL’s automation needs:
</p>

<ul>
  <li>Functions to validate gift cards and calculate loyalty points</li>
  <li>Procedures to automate checkout, redeem gift cards, and enforce business workflow logic</li>
  <li>Triggers to ensure data integrity, prevent invalid transactions, and maintain consistent order state management</li>
</ul>

<p>
These elements are designed to align with BNCL’s business rules (BR1–BR10), ensuring accuracy and consistency throughout the retail process.
</p>

<h3><b>3. Implementation of BNCL SQL Database</b></h3>
<p>
Building on the defined business rules and functional specifications, the project then materializes into a fully 
implemented SQL database. This includes:
</p>

<ul>
  <li>Table creation & population</li>
  <li>Logic-driven SQL functions</li>
  <li>Procedural automation</li>
  <li>Real-time triggers</li>
</ul>

<p>
The result is a robust SQL environment tailored to support BNCL’s end-to-end retail operations.
</p>

<h3><b>4. Querying BNCL Database for Insights</b></h3>
<p>
The project concludes with the development of SQL test scripts and analytical queries used to validate business rules 
and uncover meaningful operational insights. These queries help BNCL identify issues in stock, customer spending trends, 
payment behavior, loyalty point usage, and return/refund patterns—empowering data-driven decision-making.
</p>

<p>
By seamlessly integrating requirement analysis, SQL logic design, implementation, and insights extraction, the 
<b>BNCL Retail Database Automation</b> project provides BNCL with a reliable, scalable, and efficient database foundation.
</p>

<hr/>

<h2 style="font-size:26px; font-weight:700;">📘 <b>Notebook Structure</b></h2>

- [**BNCL Database Requirement Analysis**](https://github.com/davidnguyen16/Database-Design-and-SQL-Implementation-for-BNCL-Retail-System/blob/main/BCNL%20Business%20Rules%20and%20Requirements.pdf). - An overview of BNCL’s background and operational needs, outlining the importance of SQL automation for customer management, order processing, payment validation, stock deduction, and loyalty program control.
  
- [**Functions, Procedures & Trigger Design**](https://github.com/davidnguyen16/Database-Design-and-SQL-Implementation-for-BNCL-Retail-System/blob/main/Functions%20-%20Procedure%20-%20Trigger%20design.sql) - A detailed section presenting each SQL component—Functions, Procedures, and Triggers, demonstrating how they support BNCL’s business rules and automate key retail processes.

- [**Design Document + SQL Code + Test Cases**](https://github.com/davidnguyen16/Database-Design-and-SQL-Implementation-for-BNCL-Retail-System/blob/main/Design%20Code%20and%20Test%20Cases.pdf) - A complete document containing the full SQL implementation for BNCL’s system, including database design specifications, function and procedure logic, trigger behavior, and all associated test cases.


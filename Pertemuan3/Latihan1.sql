SELECT *
FROM Production.Product;

SELECT Name, ProductNumber, ListPrice
FROM Production.Product;

SELECT Name AS [Nama Barang], 
ListPrice AS 'Harga Jual'
FROM Production.Product;

SELECT Name, ListPrice, (ListPrice * 1.1)
AS HargaBaru
FROM Production.Product;

SELECT Name + ' (' + ProductNumber +')'
AS ProdukLengkap
FROM Production.Product;
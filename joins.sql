-- 1
Select p.productId, p.productName, p.UnitPrice, c.CategoryName
from products p
Inner join categories c on p.CategoryID = c.CategoryID;

-- 2
Select p.productId, p.productName, p.UnitPrice, s.CompanyName
from products p
inner join suppliers s on p.SupplierID = s.SupplierID;

-- 3
Select p.productId, p.productName, p.UnitPrice, c.CategoryName, s.CompanyName
from products p
Inner join categories c on p.CategoryID = c.CategoryID
inner join suppliers s on p.SupplierID = s.SupplierID;

-- 4
Select p.productName, c.CategoryID, c.categoryname, c.`description`
from products p
inner join categories c on p.CategoryID = c.CategoryID
where p.unitprice = (Select Max(unitPrice)
					From products);
                    
-- 5
Select o.OrderID, o.shipname, o.ShipAddress, s.CompanyName
from orders o
inner join shippers s on o.shipvia = s.ShipperID
where o.ShipCountry = "Germany";

-- 6 
Select o.orderid, o.OrderDate, o.shipname, o.ShipAddress
from orders o
inner join `order details` od on o.orderid = od.orderid
inner join products p on od.ProductID = p.ProductID
where p.ProductName = "Sasquatch Ale";
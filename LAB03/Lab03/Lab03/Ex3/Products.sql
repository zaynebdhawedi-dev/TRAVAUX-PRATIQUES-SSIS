SELECT Product.ProductKey,
	Product.ProductName,
	Product.StandardCost,
	Product.Color,
	Product.ListPrice,
	Product.[Size],
	Product.Weight,
	Product.Description, 
	ProductSubcategory.ProductSubCategoryKey,
	ProductSubcategory.ProductSubcategoryName,
	ProductCategory.ProductCategoryKey, 
	ProductCategory.ProductCategoryName
FROM Product
INNER JOIN ProductSubcategory ON Product.ProductSubcategoryKey = ProductSubcategory.ProductSubCategoryKey
INNER JOIN ProductCategory ON ProductSubcategory.ProductCategoryKey = ProductCategory.ProductCategoryKey
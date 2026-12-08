/* Write your T-SQL query statement below */
WITH ProPair AS(
SELECT 
	P1.product_id product1,P1.category category1  ,P2.product_id product2,P2.category category2 
FROM 
	ProductInfo P1
	JOIN
	ProductInfo P2 ON P1.product_id < P2.product_id
)

SELECT 
	C.product1 product1_id,C.product2 product2_id ,C.category1 product1_category ,C.category2 product2_category ,COUNT(P1.user_id) customer_count 
FROM 
	ProPair C
	JOIN
	ProductPurchases P1 ON C.product1 = P1.product_id
	JOIN
	ProductPurchases P2 ON C.product2 = P2.product_id
WHERE P1.user_id = P2.user_id
GROUP BY C.product1,C.product2,C.category1,C.category2
HAVING COUNT(P1.user_id)>=3
ORDER BY COUNT(P1.user_id) DESC,C.product1 ,C.product2

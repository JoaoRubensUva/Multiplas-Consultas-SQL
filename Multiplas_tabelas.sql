/*
Restaurante
*/

SELECT 
    p.id_pedido AS id,
    p.quantidade,
    p.data_pedido AS data,
    (SELECT c.nome FROM clientes c WHERE c.id_cliente = p.id_cliente) AS nome_cliente,
    (SELECT c.email FROM clientes c WHERE c.id_cliente = p.id_cliente) AS email_cliente
FROM pedidos p;



SELECT 
    pe.id_pedido AS id,
    pe.quantidade,
    pe.data_pedido AS data,
    c.nome AS nome_cliente,
    c.email AS email_cliente
FROM pedidos pe
INNER JOIN clientes c 
    ON pe.id_cliente = c.id_cliente;


SELECT 
    pe.id_pedido AS id,
    pe.quantidade,
    pe.data_pedido AS data,
    c.nome AS nome_cliente,
    c.email AS email_cliente,
    f.nome AS nome_funcionario
FROM pedidos pe
INNER JOIN clientes c 
    ON pe.id_cliente = c.id_cliente
INNER JOIN funcionarios f 
    ON pe.id_funcionario = f.id_cliente;  
    

SELECT 
  pe.id_pedido AS id,
  pe.quantidade,
  pe.data_pedido AS data,
  c.nome AS nome_cliente,
  c.email AS email_cliente,
  f.nome AS nome_funcionario,
  pr.nome AS nome_produto,
  pr.preco AS preco_produto
FROM pedidos pe
INNER JOIN clientes c 
  ON pe.id_cliente = c.id_cliente
INNER JOIN funcionarios f 
  ON pe.id_funcionario = f.id_cliente        -- <--- usar id_cliente aqui
INNER JOIN produtos pr 
  ON pe.id_produto = pr.id_produto;


SELECT 
    c.nome AS nome_cliente,
    p.id_pedido,
    p.status
FROM pedidos p
INNER JOIN clientes c 
    ON p.id_cliente = c.id_cliente
WHERE p.status = 'Pendente'
ORDER BY p.id_pedido DESC;


SELECT 
    c.id_cliente,
    c.nome,
    c.email
FROM clientes c
LEFT JOIN pedidos p 
    ON c.id_cliente = p.id_cliente
WHERE p.id_pedido IS NULL;


SELECT 
    c.nome AS nome_cliente,
    COUNT(p.id_pedido) AS total_pedidos
FROM clientes c
LEFT JOIN pedidos p 
    ON c.id_cliente = p.id_cliente
GROUP BY c.id_cliente, c.nome
ORDER BY total_pedidos DESC;


SELECT 
    id_pedido,
    id_cliente,
    quantidade,
    preco AS preco_unitario,
    ROUND(quantidade * preco, 2) AS preco_total
FROM pedidos
ORDER BY id_pedido;










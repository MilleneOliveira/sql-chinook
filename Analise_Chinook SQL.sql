--Quantos Clientes existem por Pais ?
select country as Pais, count(*) as total_clientes
from Customer
group by Country
order by total_clientes desc;

--Quais paises mais faturam ?
select BillingCountry as Pais, round(sum(Total), 2) as faturamento
from Invoice
group by BillingCountry
order by faturamento desc
limit 10;

--Como o faturamento evoluiu por ano?
select year(invoiceDate) as Ano, round(sum(Total),2) as faturamento
from Invoice
group by year(InvoiceDate)
order by Ano;

--Quais os 10 clientes que mais gastaram?
select concat(c.FirstName, ' ', c.LastName) as Clientes, c.Country as Pais, round(sum(i.Total),2) as Total_gasto
from Customer c
join Invoice i on c.CustomerId = i.CustomerId
group by c.CustomerId, c.FirstName, c.LastName, c.Country
order by total_gasto desc
limit 10;


--Qual o ticket medio (valor medio por compra)?
select round(avg(Total), 2) as ticket_medio
from Invoice;

--Quais os 10 artistas que mais faturam?
select ar.Name as Artista, round(sum(il.UnitPrice * il.Quantity), 2) as faturamento
from InvoiceLine il
join Track t on il.TrackId = t.TrackId
join Album al on t.AlbumId = al.AlbumId
join Artist ar on al.ArtistId = ar.ArtistId
group by ar.ArtistId, ar.Name
order by faturamento desc
limit 10;


--Qual o artista que mais fatura em cada genero musical?
with vendas as (
  select g.Name as Genero, ar.Name as Artista, sum(il.UnitPrice * il.Quantity) as faturamento
  from InvoiceLine il
  join Track t on il.TrackId = t.TrackId
  join Genre g on t.GenreId = g.GenreId
  join Album al on t.AlbumId = al.AlbumId
  join Artist ar on al.ArtistId = ar.ArtistId
  group by g.Name, ar.Name
),
ranking as (
  select Genero, Artista, faturamento,
         rank() over (partition by Genero order by faturamento desc) as posicao
  from vendas
)
select Genero, Artista, round(faturamento, 2) as faturamento
from ranking
where posicao = 1
order by faturamento desc;
# portfolio

Lo que realiza este proyecto es:

1. Cuenta con tres vistas 
    Vista 1: Muestra las collecciones de acciones que actualmente tiene.
    Vista 2: Muestra el objetivo de acciones asignadas.
    Vista 3: Muestra el rebalance de las acciones para llegar al objetivo definido.

2. Los datos se consumen del archivo, portafolio_simulado.


3. Proceso para los calculos del rebalance
    Screen Collection of stocks
    1. Primero defines cuales es tu lista de acciones, cada accion debe tener el thicker, company, quantity, current_price.
    2. Apartir de esta lista, para sacar el valor total de acciones que tienes por cada compañia, se multiplica el quantity por el current_price (totalByStock).
    3. Total del portafolio, es la suma del total de cada acción (totalStocks).
    
    Screen Allocated
    1. En el mismo datasource añadi una propiedad mas llamada allocated, que representa el porcentaje objetivo que quieres de esa acción.
    2. En la vista muestro el thicker, company y allocated.

    Screen Balanced Portfolio
    1. Muestro una tabla con los valores objetivos por cada empresa, el valor lo saco de la siguiente forma (targetValueByStock):
        allocated (valor objetivo empresa) * total de stocks / 100
    2. Muestro otra tabla con el rebalance de cada empresa, indicando cual se necesita vender acciones y en cual se requiere comprar (rebalanceByStock).
    3. Total a comprar y total a vender del portafolio.


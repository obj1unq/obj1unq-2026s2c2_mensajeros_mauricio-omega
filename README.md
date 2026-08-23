# Mensajeros de Película
## Contexto

  Steven Spielberg está por cumplir años y George Lucas quiere realizarle un regalo. 
  Por eso compró un álbum de figuritas de ET y lo envolvió en un paquete para ser entregado por una empresa de mensajería, que tiene 3 personas empleadas: Jean Gray, Neo y Sara Connor. 
  George pagó $10 por el envío, pero no estaba seguro del paradero de Steven, pues es posible que ande paseando por Brooklyn o que esté haciendo de las suyas en la matrix. 

## Requerimiento del sistema:  

La empresa utiliza un sistema desarrollado en objetos para identificar que persona llevará ese paquete.

### Pagar el paquete
El precio de un paquete depende del destino a dónde será entregado.
- El paquete que se envía a **la matrix** vale 500 
- El paquete que envía al **puente de brooklyn** vale 150 

Se pide:
- saber el precio del paquete
- marcar que el paquete se ha pagado

**Algunas pruebas**
- preguntarle el precio al paquete, que contestará 500 o 150 según el destino a donde se envía
- al inicio el paquete no está pago, luego de que se marca como pago ya sí lo está.

### Saber si se puede entregar un paquete
Determinar **si ese _paquete_ puede ser entregado por una _persona_ en un determinado _destino_**, teniendo en cuenta las siguientes reglas.

  - Para que el paquete pueda ser entregado debe estar pago. En el ejemplo mencionado está pago, pero no siempre es así. Puede variar. 
  - Cada destino le pone restricciones a las personas que quieren llegar a él. Existen dos destinos posibles:
    1. *Puente de Brooklyn*: deja pasar a todo lo que pese hasta una tonelada (1000 kilos).
    2. *La Matrix*: deja entrar a quien pueda hacer una llamada.

 - Las personas mensajeras tienen características particulares:
   1. *Jean Gray*:Posee poderes telepáticos y telequinesicos, es decir que puede comunicarse con cualquier persona en cualquier momento (puede llamar siempre). Su peso es de 65 kg.
   2. *Neo*: Neo vuela, así que no pesa nada. Y anda con celular, el muy canchero. El tema es que a veces no puede llamar porque se queda sin crédito.
   3. *Sara Connor*:  Tiene un peso propio que varía con el tiempo (es configurable). Viaja en moto ó camión. A ese peso propio se le suma el peso de su vehículo. La moto pesa 100kg. En cambio, el camión pesa media tonelada. Si el camión tiene acoplados, hay que agregar media tonelada adicional por cada uno de ellos. Sara no puede llamar a nadie.

**Aclaración:** Para el cálculo del peso, el peso del paquete es despreciable.

### Algunos casos de prueba:
1. El paquete de George que no está pago no puede ser llevado por Neo a la matrix.
2. El paquete de George que sí está pago puede ser llevado por Jean a la matrix
3. El paquete de George que sí está pago no puede ser llevado por Sara (que pesa 70kg) a Brooklyn si es que utiliza un camión con un acoplado .
4. La entrega anterior puede hacerse si Sara usa una moto

### Para pensar:
- Cuales son los polimorfismos?
  - definir Tipo de los objetos polimórficos
  - mensajes de los tipos de los obejtos polimorficos
  - quienes usan los mensajes polimórficos
    
- Dibujar un diagrama estático en que se vea la relación entre los objetos y los tipos polimórficos
- Mencionar un mensaje que sea una orden y otro que sea una consulta
- En tu solución, el mensajero es un atributo del paquete o no? Por qué? Pensar como sería la manera alternativa.
- Revisá que no haya quedado precálculo en el peso de Sara

### Respuestas

## ¿Cuáles son los polimorfismos?

- **Tipo polimórfico:** el **destino** de entrega (`matrix` y `puenteDeBrooklyn`).
- **Tipo polimórfico:** el **mensajero** (`jeanGray`, `neo`, `saraConnor`).

**Mensajes polimórficos:**
- `puedeEntregarElPaqueteElMensajero(mensajero)` y `precioDeEnvio()`: implementados por `matrix` y `puenteDeBrooklyn`, cada uno con su propia lógica de negocios.
- `puedeLlamar()` y `peso()`: implementados por `jeanGray`, `neo` y `saraConnor`, cada uno con su propia forma de responder al metodo consulta.

**Quiénes usan los mensajes polimórficos:**
- `paquete` envía `puedeEntregarElPaqueteElMensajero(mensajero)` y `precioDeEnvio()` a su `destinoDeEntrega`.
- `matrix` y `puenteDeBrooklyn` envían `puedeLlamar()` y `peso()` al `mensajero` recibido por parámetro.

**Quiénes implementan los mensajes polimórficos:**
- `matrix` y `puenteDeBrooklyn` implementan `puedeEntregarElPaqueteElMensajero(mensajero)` y `precioDeEnvio()`.
- `jeanGray`, `neo` y `saraConnor` implementan `puedeLlamar()` y `peso()`.

## Mensaje de orden y mensaje de consulta

- **Orden:** `saraViajaEnMoto()` — modifica el estado interno de `saraConnor` (su peso y su vehículo actual) y no devuelve/retorna un valor.
- **Consulta:** `estaEnUnVehiculo()` — devuelve un valor booleano sin modificar el estado interno del objeto.

## ¿En tu solución, el mensajero es un atributo del paquete o no? ¿Por qué? Pensar como sería la manera alternativa.

En mi solución el mensajero se pasa como **parámetro** en cada mensaje (por ejemplo, en `paquetePuedeSerEntregadoPor(mensajero)`), no se guarda como atributo
 del `paquete`. La razón fue que en la relación entre un `paquete` y un `mensajero` es **eventual**, no duradera, ya que un mismo paquete puede ser evaluado 
 en distintos momentos por distintos mensajeros (Neo, Jean Gray, Sara Connor) para ver quién puede entregarlo, y no existe una pertenencia fija de un paquete
 a un mensajero en particular. Al ser una relación **eventual**, considere que corresponde usar un parámetro para `mensajero` y no un atributo.

La alternativa de usar un atributo (`var mensajero`) requeriría además decidir con qué valor inicializarlo y agregar un método para cambiarlo entre los tres 
mensajeros existentes, lo cual complica el diseño sin necesidad, ya que el enunciado solo pide identificar si un mensajero puede entregar el paquete, no 
que el paquete recuerde a uno en particular.
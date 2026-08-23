object paquete {
	var destinoDeEntrega = null
	var estaPago = false
	
	method estaPago() = estaPago
	method destinoDeEntrega () = destinoDeEntrega
	
	method destinoDeEntrega(_destinoDeEntrega) {
		destinoDeEntrega = _destinoDeEntrega
	}
	
	method precioDelPaquete(){
		return if(destinoDeEntrega != null){
					destinoDeEntrega.precioDeEnvio()
				}else{0}
	}
	
	method pagarPaquete(){
		estaPago = true
	}
	
	method paquetePuedeSerEntregadoPor(mensajero) = self.puedeEntregarPaqueteASuDestinoElMensajero(mensajero) && estaPago
	
	method puedeEntregarPaqueteASuDestinoElMensajero(mensajero) = destinoDeEntrega != null && destinoDeEntrega.puedeEntregarElPaqueteElMensajero(mensajero)
	
}

object jeanGray{
	const puedeLlamar = true
	const peso = 65
	
	method puedeLlamar() = puedeLlamar
	method peso() = peso
	
}

object neo{
	//se Presupone que Neo tiene credito en su celular para llamar
	var puedeLlamar = true
	const peso = 0
	
	method puedeLlamar() = puedeLlamar
	method peso() = peso
	
	method sinCredito(){
		puedeLlamar = false
	}
	method cargarCredito(){
		puedeLlamar = true
	}
}

object saraConnor{
	var peso = 0
	const puedeLlamar = false
	/*El atributo pesoDeVehiculo lo agregue debido a que el enunciado hace mención que sara solo puede estar en 1 vehiculo
	a la ves y no en ambos, asi que considere necesario recordar el peso del vehiculo para implementar el metodo:
	cambiarDeVehiculoSiSaraEstaEnUnVehiculo() y estaEnUnVehiculo()*/
	var pesoDeVehiculo = 0


	method peso() = peso
	method puedeLlamar() = puedeLlamar
	
	method peso(_pesoDeSara){
		peso = _pesoDeSara
	} 
	
	method saraViajaEnMoto(){
		self.cambiarDeVehiculoSiSaraEstaEnUnVehiculo()
		pesoDeVehiculo += self.pesoDeLaMoto()
		peso += pesoDeVehiculo
	}
	method pesoDeLaMoto()= 100
	
	method saraViajaEnCamionConAcoplados(cantidadDeAcoplados){
		self.cambiarDeVehiculoSiSaraEstaEnUnVehiculo()
		pesoDeVehiculo += self.pesoDelCamion() + cantidadDeAcoplados * 500
		peso += pesoDeVehiculo
	}
	method pesoDelCamion() = 500
	
	//Con ese metodo permito que sara cambie de vehiculo y que no acumule el peso del vehiculo anterior con el nuevo, usando el
	//atributo pesoDeVehiculo para saber si sara ya estaba en un vehiculo.
	method cambiarDeVehiculoSiSaraEstaEnUnVehiculo(){
		if(self.estaEnUnVehiculo()){
			peso -= pesoDeVehiculo
			pesoDeVehiculo = 0
		}
	}
	
	method estaEnUnVehiculo() = pesoDeVehiculo > 0
	
}

//Considere hacer que matrix y puente de brooklyn sean objetos para que cada uno pudiera implementar su logica de negocio, como 
//sus restricciones para entrar y los mismos puedan definir sus propios precios, ya que esa información les pertenece a ellos
object matrix{
	method precioDeEnvio () = 500
	method puedeEntregarElPaqueteElMensajero(mensajero) = mensajero.puedeLlamar()  
}

object puenteDeBrooklyn{
	method precioDeEnvio () = 150
	method puedeEntregarElPaqueteElMensajero(mensajero) = mensajero.peso() <= 1000 
}
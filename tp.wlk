object guitarraFenderStratocaster {

  var property color = "negro"
  const property estaAfinada = true
  var property familia = cuerdas

  method costo() =
    if(self.color() == "negro"){
      15
    }
    else
      10
  
  method esValiosa() = true

}

object trompetaJupiter {

  var property tieneSordina = true
  const costoBase = 30
  var property familia = viento

  var property estaAfinada = false

  method afinar(temperatura){
    if(temperatura >= 20 && temperatura <= 25){
      estaAfinada = true
    }
    else{
      estaAfinada = false
    }
  }
    
  method afinarManualmente() {
      estaAfinada = true
    }

  method costo() =
    if(self.tieneSordina()){
      costoBase + 5
    }
    else
      costoBase

  method esValiosa() = false

  method esCopado() = tieneSordina
}

object pianoBechstein {

  var property costoBase = 2 * habitacion.ancho()
  var property ubicacion = habitacion
  var property familia = percusion


  method estaAfinada() = (habitacion.largo() * habitacion.ancho()) > 20
  
  method esValiosa() = self.estaAfinada()
  
  method costo() = costoBase + Instrumento.costo()
  
  method esCopado() = habitacion.largo() > 6 || habitacion.ancho() > 6


}

object habitacion{

  var property ancho = 5
  var property largo = 5

}

object violinStagg {

  var property estaAfinada = true
  var property cantidadDeTremolo = 0
  const costoBase = 20 
  var property pintura = "laca Acrilica"
  var property familia = cuerdas

  method hacerTremolo() {
    cantidadDeTremolo += 1
    if(cantidadDeTremolo >= 10) estaAfinada = false
  }
  
  method costo() = costoBase -
    if(cantidadDeTremolo < 5) cantidadDeTremolo
    else 5
  
  method esValiosa() = pintura == "laca Acrilica"
}

/* MUSICOS */
object johann {
  var property instrumento = trompetaJupiter
  const property familiaPreferida = cuerdas

  method esExperto() = instrumento.familia() == familiaPreferida

  method tieneIntrumentoCaro() = instrumento.costo() > 20
    
  method esFeliz() = self.tieneIntrumentoCaro()

}

object wolfgang {
  
  var property instrumento = trompetaJupiter
  const property familiaPreferida = cuerdas

  method esExperto() = instrumento.familia() == familiaPreferida
  method esFeliz() = johann.esFeliz()

}

object antonio {

  var property instrumento = pianoBechstein 
  const property familiaPreferida = cuerdas

  method esExperto() = instrumento.familia() == familiaPreferida
  method esFeliz() = instrumento.esValiosa()
  
}

object giuseppe {
  var property instrumento = guitarraFenderStratocaster 
  const property familiaPreferida = cuerdas

  method esExperto() = instrumento.familia() == familiaPreferida
  method esFeliz() = instrumento.estaAfinada()
}

object maddalena {
  var property instrumento = violinStagg
  const property familiaPreferida = cuerdas

  method esExperto() = instrumento.familia() == familiaPreferida
  method esFeliz() = instrumento.costo().even()
}

/*Entrega 2*/

//Asociacion Musical

class AsociacionMusical{

  const property musicos = []

  method agregarMusico (musico){
    musicos.add(musico)
  }

  method quienesSonFelices(){

    return musicos.filter({musico => musico.esFeliz()})
  }

}

//Familias

object cuerdas{
  
  const property listaDeInstrumentos = #{guitarraFenderStratocaster, violinStagg }
  const property nombre = "Cuerdas"
  method agregarInstrumentos(instrumento) {
    listaDeInstrumentos.add(instrumento)
  }

  method longitud() = listaDeInstrumentos.size()
  
}

object viento {
  const property listaDeInstrumentos = #{trompetaJupiter}
  const property nombre = "Viento"
  method agregarInstrumentos(instrumento) {
    listaDeInstrumentos.add(instrumento)
  }

  method longitud() = listaDeInstrumentos.size()
}

object percusion {
  const property listaDeInstrumentos = #{pianoBechstein}
  const property nombre = "Percusion"
  method agregarInstrumentos(instrumento) {
    listaDeInstrumentos.add(instrumento)
  }

  method longitud() = listaDeInstrumentos.size()
}

//Musico Generico y Orquesta

class Musico{
  
  const property familiaPreferida
  var property instrumento

  method esExperto() = instrumento.familia() == familiaPreferida

  method esFeliz() = self.tocaInstrumentoCopado()  

  method tocaInstrumentoCopado() {
    if(instrumento == trompetaJupiter || instrumento == pianoBechstein){
      return instrumento.esCopado() 
    }
    else{
      return false
    }
  }
}

class Orquesta{
  
  var property cantidadMusicos 
  const property listaDeMusicos = #{}

  method noSuperaElLimite() = listaDeMusicos.size() < cantidadMusicos 

  method agregarMusico(musico) {
    if(listaDeMusicos.contains(musico)) self.error("Este Musico ya esta en la lista")
    if(self.noSuperaElLimite()){
      listaDeMusicos.add(musico)
      }
    else {
      self.error("Supera el limite de la lista")
    }
    // ver de agregar una excepcion por si se agregua un objeto que ya estaban en el set
  }
  method estaBienConformada() = listaDeMusicos.all({musico => musico.esFeliz()})

// esDiversa no devuelve false si en la lista hay personas con instrumentos que pertenecen a la misma familia de cuerdas
  method esDiversa() {
    const familiasUnicas = #{}
    listaDeMusicos.forEach({musico => familiasUnicas.add(musico.instrumento().familia())})
    return familiasUnicas.size() == listaDeMusicos.size()
  }
}

class Instrumento{

const property familia
const property numeros = [1,2,3,4,5,6,7,8,9,10]

method costo() = familia.longitud() * self.cosaRara()

method cosaRara() {

  if(numeros.anyOne().isEven())
    return 2
  else
    return 3
  }

method esSensitivo() = familia.nombre().size() == 7
}

class Tecnico {
  var nombre
  method sabeAfinarFamilia() 

  method pasoUnaSemana()

  method afinar(instrumento)

  method registrarVerificacion(tecnico, fecha)
}

//el costo que está en función de la longitud de la familia * 2 ó 3 en base a un número al azar del 1 al 10: si ese número es par multiplica por 2 o en caso contrario multiplica por 3.
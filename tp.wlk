const pianoBechstein = new PianoBechstein(familia = percusion)
const trompetaJupiter = new TrompetaJupiter(familia = viento)
const guitarraFenderStratocaster = new GuitarraFenderStratocaster(familia = cuerdas)
const violinStagg = new ViolinStagg(familia = cuerdas)

const johann = new Johann(familiaPreferida = cuerdas, instrumento = trompetaJupiter)
const wolfgang = new Wolfgang(familiaPreferida = cuerdas, instrumento = trompetaJupiter)
const antonio = new Antonio(familiaPreferida = cuerdas, instrumento = pianoBechstein)
const giuseppe = new Giuseppe(familiaPreferida = cuerdas, instrumento = guitarraFenderStratocaster)
const maddalena = new Maddalena(familiaPreferida = cuerdas, instrumento = violinStagg)


class Instrumento{

  const property familia
  const property verificaciones = []
//ver si la lista de numeros hay que pasarla como parametro al metodo costo
  
  method costo() = familia.longitud() * self.condicionAleatoriaDeCosto()
  method costo(num) = familia.longitud() * self.condicionAleatoriaDeCosto(num)
  
  method condicionAleatoriaDeCosto(){
    if([1,2,3,4,5,6,7,8,9,10].anyOne().isEven())
      return 2
    else
      return 3
  }

  method condicionAleatoriaDeCosto(num) {
    
    if (num.isEven()) return 2
    else return 3
  }

    method esSensitivo() = familia.nombre().size() == 7

    method esCopado() = false

    method revisar(tecnico, fecha){

      if(tecnico.sabeAfinarFamilia(familia) && self.pasoUnaSemanaDesdeLaUltimaVerificacion(fecha)){
        self.afinar()
        self.registrarVerificacion(tecnico, fecha)
      }
      else
        self.error("El instrumento no paso la revision")

    }

    method pasoUnaSemanaDesdeLaUltimaVerificacion(fecha){
      if(verificaciones.isEmpty())
        return true
      else
        return fecha - verificaciones.last().fecha() > 7
    }

    method afinar() {}

    method registrarVerificacion(tecnico, fecha) { 
      verificaciones.add(new Verificacion (tecnico = tecnico, fecha = fecha))
    }

    method obtenerRevisionesDesde(fecha) = verificaciones.filter({verificacion => fecha - verificacion.fecha() < 60})

}

class Verificacion{

  const property tecnico
  const property fecha

}

class Tecnico {
  const nombre
  const familiaQueSabeAfinar
  
  method sabeAfinarFamilia(familia) = familia == familiaQueSabeAfinar

}

class GuitarraFenderStratocaster inherits Instrumento{

  var property color = "negro"
  const property estaAfinada = true

  override method costo() =
    if(self.color() == "negro"){
      15
    }
    else{
      10
    }
  
  method esValiosa() = true

  override method esSensitivo() = super() && self.costo() > 12
  
}

class TrompetaJupiter inherits Instrumento{

  var property tieneSordina = true
  const costoBase = 30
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

  override method costo() =
    if(self.tieneSordina()){
      costoBase + 5
    }
    else
      costoBase

  method esValiosa() = false

  override method esCopado() = tieneSordina
}

class PianoBechstein inherits Instrumento{

  var property costoBase = 2 * habitacion.ancho()
  var property ubicacion = habitacion

  method estaAfinada() = (habitacion.largo() * habitacion.ancho()) > 20
  
  method esValiosa() = self.estaAfinada()
  
  override method costo() = costoBase + Instrumento.costo()
  
  override method esCopado() = habitacion.largo() > 6 || habitacion.ancho() > 6

  override method afinar(){

    ubicacion.ancho(8)
    ubicacion.largo(4)

  }

}

object habitacion{

  var property ancho = 5
  var property largo = 5

}

class ViolinStagg inherits Instrumento{

  var property estaAfinada = true
  var property cantidadDeTremolo = 0
  const costoBase = 20 
  var property pintura = "laca Acrilica"

  method hacerTremolo() {
    cantidadDeTremolo += 1
    if(cantidadDeTremolo >= 10) estaAfinada = false
  }
  
  override method costo() = costoBase -
    if(cantidadDeTremolo < 5) cantidadDeTremolo
    else 5
  
  method esValiosa() = pintura == "laca Acrilica"

  override method afinar(){
    cantidadDeTremolo = 0
  }
}

class Musico{
  
  const property familiaPreferida
  var property instrumento

  method esExperto() = instrumento.familia() == familiaPreferida

  method esFeliz() = self.tocaInstrumentoCopado()  

  method tocaInstrumentoCopado() = instrumento.esCopado() 

  
}

class Johann inherits Musico {

  method tieneIntrumentoCaro() = instrumento.costo() > 20
    

}

class Wolfgang inherits Musico {
  
  override method esFeliz() = johann.esFeliz()

}

class Antonio inherits Musico {

  override method esFeliz() = instrumento.esValiosa()
  
}

class Giuseppe inherits Musico {

  override method esFeliz() = instrumento.estaAfinada()
}

class Maddalena inherits Musico {

  override method esFeliz() = instrumento.costo().even()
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
  method agregarInstrumento(instrumento) {
    listaDeInstrumentos.add(instrumento)
  }

  method longitud() = listaDeInstrumentos.size()
  
}

object viento {
  const property listaDeInstrumentos = #{trompetaJupiter}
  const property nombre = "Viento"
  method agregarInstrumento(instrumento) {
    listaDeInstrumentos.add(instrumento)
  }

  method longitud() = listaDeInstrumentos.size()
}

object percusion {
  const property listaDeInstrumentos = #{pianoBechstein}
  const property nombre = "Percusion"
  method agregarInstrumento(instrumento) {
    listaDeInstrumentos.add(instrumento)
  }

  method longitud() = listaDeInstrumentos.size()
}

//Musico Generico y Orquesta



//ver si tiene que ser una clase o un objeto
class Orquesta{
  
  var property cantidadMusicos 
  const property listaDeMusicos = []

  method noSuperaElLimite() = listaDeMusicos.size() < cantidadMusicos 

  method agregarMusico(musico) {
    if(listaDeMusicos.contains(musico)) 
      self.error("Este Musico ya esta en la lista")
    if(self.noSuperaElLimite()){
      listaDeMusicos.add(musico)
      }
    else {
      self.error("Supera el limite de la lista")
    }
  }
  method estaBienConformada() = listaDeMusicos.all({musico => musico.esFeliz()})

// esDiversa no devuelve false si en la lista hay personas con instrumentos que pertenecen a la misma familia de cuerdas
  method esDiversa() {

    return listaDeMusicos.map({musico => musico.instrumento().familia()}).size() == listaDeMusicos.map({musico => musico.instrumento().familia()}).asSet().size()

  }
}






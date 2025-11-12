const pianoBechstein = new PianoBechstein(familia = percusion)
const trompetaJupiter = new TrompetaJupiter(familia = viento, temperatura = 20)
const trompetaJupiter2 = new TrompetaJupiter(tieneSordina = false, familia = viento, temperatura = 20)
const guitarraFenderStratocaster = new GuitarraFenderStratocaster(familia = cuerdas)
const guitarraFenderStratocaster2 = new GuitarraFenderStratocaster(color = "blanco", familia = cuerdas)
const violinStagg = new ViolinStagg(familia = cuerdas)
const violinStagg2 = new ViolinStagg(familia = cuerdas, pintura = "Vinílica")
const instrumentoGenerico = new Instrumento(familia = cuerdas)

const johann = new Johann(familiaPreferida = cuerdas, instrumento = trompetaJupiter)
const wolfgang = new Wolfgang(familiaPreferida = cuerdas, instrumento = trompetaJupiter)
const antonio = new Antonio(familiaPreferida = cuerdas, instrumento = pianoBechstein)
const giuseppe = new Giuseppe(familiaPreferida = cuerdas, instrumento = guitarraFenderStratocaster)
const maddalena = new Maddalena(familiaPreferida = cuerdas, instrumento = violinStagg)

const cuerdas = new Familia(nombre = "cuerdas", listaDeInstrumentos = #{guitarraFenderStratocaster, violinStagg })
const percusion = new Familia(nombre = "percusion", listaDeInstrumentos = #{pianoBechstein})
const viento = new Familia(nombre = "viento", listaDeInstrumentos = #{trompetaJupiter})

class Instrumento{

  const property familia
  const property verificaciones = []
  
  method costo() = familia.longitud() * self.condicionAleatoriaDeCosto()
  
  method condicionAleatoriaDeCosto(){
    if([1,2,3,4,5,6,7,8,9,10].anyOne().even())
      return 2
    else
      return 3
  }

    method esSensitivo() = familia.nombre().size() == 7

    method esCopado() = false

    method revisar(tecnico, fecha){
      if(tecnico.quiereAfinar(self) && self.pasoUnaSemanaDesdeLaUltimaVerificacion(fecha)){
        self.afinar()
        self.registrarVerificacion(tecnico, fecha)
      }
      else
        self.error("No se puede hacer la revision")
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

class GuitarraFenderStratocaster inherits Instrumento{

  var property color = "negro"
  const property estaAfinada = true

  override method costo(){
    if(self.color() == "negro")
      return 15
    else
      return 10
  }
    
  method esValiosa() = true

  override method esSensitivo() = super() && self.costo() > 12
  
}

class TrompetaJupiter inherits Instrumento{

  var property tieneSordina = true
  const costoBase = 30
  var property temperatura

  method estaAfinada() = temperatura >= 20 && temperatura <= 25
  
  override method afinar() {
      temperatura = [20,21,22,23,24,25].anyOne()
    }

  override method costo(){
    if(self.tieneSordina())
      return costoBase + 5
    else
      return costoBase
  }

  method esValiosa() = false

  override method esCopado() = tieneSordina
}

class PianoBechstein inherits Instrumento{

  var property costoBase = 2 * habitacion.ancho()
  var property ubicacion = habitacion

  method estaAfinada() = (habitacion.largo() * habitacion.ancho()) > 20
  
  method esValiosa() = self.estaAfinada()
  
  override method costo() = costoBase + super()
  
  override method esCopado() = habitacion.largo() > 6 || habitacion.ancho() > 6

  override method afinar(){
    ubicacion.ancho(8)
    ubicacion.largo(4)
  }

}

class ViolinStagg inherits Instrumento{

  var property estaAfinada = true
  var property cantidadDeTremolo = 0
  const costoBase = 20 
  var property pintura = "laca Acrilica"

  method hacerTremolo() {
    cantidadDeTremolo += 1
    if(cantidadDeTremolo >= 10) 
      estaAfinada = false
  }
  
  override method costo() = costoBase -
    if(cantidadDeTremolo < 5) 
      cantidadDeTremolo
    else 5
  
  method esValiosa() = pintura == "laca Acrilica"

  override method afinar(){
    cantidadDeTremolo = 0
  }

}

class Verificacion{

  const property tecnico
  const property fecha

}

class Tecnico {

  const nombre
  var property preferencias = #{}
  
/*
Si la lista solo tiene una opreferencia, el metodo lo acepta y toma valo en base a esa unica preferencia
Si la lista tiene mas de una preferencia (o sea es una preferencia combinada), con que alguna de las preferencias que la componen se cumpla, el metodo va a devolver true.
Por ende, abarca todos los posibles caminos
}*/

  method quiereAfinar(instrumento) = preferencias.any({p => p.condicionDeCumplimiento(instrumento)})
  
  method agregarPreferencia(preferencia){
    preferencias.add(preferencia)
  }

  method quitarPreferencia(preferencia){
    if(!preferencias.contains(preferencia)){
      self.error("No se púede quitar una preferencia que no tiene el tecnico")
    }
    else{
      preferencias.remove(preferencia)
    }
  }

}

class EnBaseAFamilia {

  const property familiaDeseada 
  
  method condicionDeCumplimiento(instrumento) = instrumento.familia() == familiaDeseada
  
}

object queSeanValiosos {

  method condicionDeCumplimiento(instrumento) = instrumento.esValiosa()

}

object queTengaCostoImpar {

  method condicionDeCumplimiento(instrumento) = !(instrumento.costo().even())

}


object habitacion{

  var property ancho = 5
  var property largo = 5

}

object serUnicoEnTocarInstrumento{

  method condicionParaSumarse(orquesta, musico) = orquesta.listaDeMusicos().all({m => m.instrumento() != musico.instrumento()})
  
}

object bienConformada{

  method condicionParaSumarse(orquesta, musico) = orquesta.listaDeMusicos().all({m => m.esFeliz()})
  
}

class SoloBFF{

  const property listaBFF = []

  method condicionParaSumarse(orquesta, musico) = listaBFF.all({m => orquesta.listaDeMusicos().contains(m)}) && orquesta.listaDeMusicos().all({mu => listaBFF.contains(mu)})
  
}

object daLoMismo{

  method condicionParaSumarse(orquesta, musico) = true

}

class Musico{
  
  const property familiaPreferida
  var property instrumento
  const property preferencias = #{}

  method esExperto() = instrumento.familia() == familiaPreferida

  method esFeliz() = self.tocaInstrumentoCopado()  

  method tocaInstrumentoCopado() = instrumento.esCopado() 

  method quiereSumarse(orquesta) = preferencias.all({p => p.condicionParaSumarse(orquesta, self)})

  method agregarPreferencia(preferencia){
    preferencias.add(preferencia)
  }

  method quitarPreferencia(preferencia){
    if(!preferencias.contains(preferencia))
      self.error("No se púede quitar una preferencia que no tiene el musico")
    else
      preferencias.remove(preferencia)
  }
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

class AsociacionMusical{

  const property musicos = []

  method agregarMusico (musico){
    musicos.add(musico)
  }

  method quienesSonFelices() = musicos.filter({musico => musico.esFeliz()})
  
}

class Familia{

  const property listaDeInstrumentos = #{}
  const property nombre

  method agregarInstrumento(instrumento) {
    listaDeInstrumentos.add(instrumento)
  }

  method longitud() = nombre.size()

}

class Orquesta{
  
  var property cantidadMusicos 
  const property listaDeMusicos = []

  var property presentacion

  method agregarMusico(musico) {
    self.elMusicoNoEsta(musico)
    self.noSuperaElLimite()
    self.sumarMusico(musico)
  }

  method sumarMusico(musico){
    if(musico.quiereSumarse(self)){
      listaDeMusicos.add(musico)
    }
    else 
      self.error("No se quiere sumar")
  }

  method noSuperaElLimite(){
    if(listaDeMusicos.size() == cantidadMusicos)
      self.error("Supera el limite de la lista")
    else
      return true
  }

  method elMusicoNoEsta(musico){
    if(listaDeMusicos.contains(musico)) 
      self.error("Este Musico ya esta en la lista")
    else
      return true
  }
  
  method estaBienConformada() = listaDeMusicos.all({musico => musico.esFeliz()})

  method esDiversa() = self.cantidadDeFamiliasDeInstrumentosDeMusicos() == self.cantidadDeFamiliasDeInstrumentosDeMusicosSinRepetidos()

  method cantidadDeFamiliasDeInstrumentosDeMusicos() = listaDeMusicos.map({musico => musico.instrumento().familia()}).size() 

  method cantidadDeFamiliasDeInstrumentosDeMusicosSinRepetidos() = listaDeMusicos.map({musico => musico.instrumento().familia()}).asSet().size()

  method cobroPorPresentacion() = 10 * listaDeMusicos.size()
  
}
class Presentacion{

  const property fecha
  const property localidades

}

class Tipica inherits Orquesta{

  override method cobroPorPresentacion() = super() + self.condicionSobreFinDeSemana()

  method condicionSobreFinDeSemana(){
    if(self.presentacionEsEnFinDeSemana())
      return 30
    else
      return 20
  }

  method presentacionEsEnFinDeSemana() = self.esSabado() || self.esDomingo()
  
  method esSabado() = presentacion.fecha().dayOfWeek() == "saturday"

  method esDomingo() = presentacion.fecha().dayOfWeek() == "sunday"

}

class Estable inherits Orquesta{

  override method cobroPorPresentacion() = super() + self.condicionSobreLocalidades()

  method condicionSobreLocalidades() = (presentacion.localidades()/5000).ceil()*5
  
}

class Camerata inherits Orquesta{

  override method cobroPorPresentacion() = super() + 7
  
}
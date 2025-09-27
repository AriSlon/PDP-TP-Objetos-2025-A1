object guitarraFenderStratocaster {
  var property color = "negro"
  const property estaAfinada = true
  
  method costo() =
    if(self.color() == "negro"){
       15
    }
    else
      10
  
  method esValiosa() = true
   
}

object trompetaJupiter {

  const costoBase = 30
  var property estaAfinada = false
/*
  method estaAfinada(temperatura) = 
    if(temperatura.temperatura() >= 20 && temperatura.temperatura() <= 25){
      true
    }
    else
     false  


  method estaAfinada(temperatura) =
    temperatura >= 20 && temperatura <= 25
*/
/*Agrego a esta afinada como una variable como hicimos en la guitarra para que se 
pueda modificar dependiendo de la temperatura del ambiente. Faltaria un method
que afine la trompeta para uno de los test*/
  method temperaturaAmbiente(temperatura) { 
    if(temperatura >= 20 && temperatura <= 25){
      estaAfinada = true
    }
    else
     estaAfinada = false  }

    method afinarManualmente() {
      estaAfinada = true
    }

  var property tieneSordina = true

  method costo() =
    if(self.tieneSordina()){
       costoBase + 5
    }
    else
      costoBase

  method esValiosa() = false

}

object pianoBechstein {
  var property estaAfinada =  false
  var property costoBase = 2 * ancho
  var property ancho = 5
  var property largo = 5

  method habitacion() {
    
    if((largo * ancho) > 20){
      estaAfinada = true
    }
    else {
    estaAfinada = false
    }
  }
  method esValioso() {
    estaAfinada
  }
  method costo() = costoBase
  


}

object violinStagg {
  var property estaAfinada = true
  var property cantidadDeTremolo = 0
  const costoBase = 20 
  var property pintura = "laca Acrilica"

  method hacerTremolo() {
    cantidadDeTremolo += 1
    if(cantidadDeTremolo >= 10) estaAfinada = false
  }
  
  method costo() = costoBase -
    if(cantidadDeTremolo < 5) cantidadDeTremolo
    else 5
  
  method esValiosa() = pintura == "laca Acrilica"
}

object johann {
  var property instrumento = trompetaJupiter
  var instrumentoCaro = false
  
  method esCaro() {
    if(instrumento.costoBase() > 20){
       instrumentoCaro = true
    } else {
      instrumentoCaro = false
    }  
  }
  method esFeliz(){
    instrumentoCaro
  }

}

object wolfgang {
  
  method esFeliz(){
    johann.esFeliz()
  }
}

object antonio {
  var property instrumento = pianoBechstein 

  method esFeliz(){
    instrumento.esValiosa()
  }
}

object giuseppe {
  var property instrumento = guitarraFenderStratocaster 

  method esFeliz() = instrumento.estaAfinada()
}

object maddalena {
  var property instrumento = violinStagg
  
  method esFeliz() = (instrumento.costo() % 2) == 0
}
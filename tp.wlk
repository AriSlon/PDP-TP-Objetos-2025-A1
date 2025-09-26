/*
la guitarra Fender Stratocaster, de color negra, ni hay que afinarla porque siempre suena bien. Su costo es de 15 chelines cuando es negra o 10 en caso contrario. La Fender es valiosa.

la trompeta Jupiter al igual que todas las trompetas necesita afinarse en base a la temperatura ambiente. Si la temperatura está de 20 a 25 grados no hace falta afinarla, en caso contrario el músico que la toca deberá soplar la trompeta para ir calentando el metal hasta lograr la afinación deseada. Sabemos si tiene puesta la sordina, que es un elemento que atenúa o cambia la calidad del sonido que se propaga por la trompeta. Su costo es 30 chelines al que hay que agregarle 5 si tiene puesta la sordina. La trompeta Jupiter no es considerada valiosa.

el piano Bechstein, que por el momento está ubicado en una habitación de 5x5, suena afinado mientras se mantenga en una habitación de más de 20 metros cuadrados. También sabemos la última fecha en que lo revisó un técnico afinador (el piano sale de fábrica revisado por primera vez). Su costo es 2 chelines por el ancho de la habitación en donde está. El piano Bechstein es valioso si está afinado.

el violín Stagg, que comienza afinado pero cada vez que se hace un trémolo (implica mover el arco arriba y abajo muy rápido) comienza a perder algo de afinación: cuando se llega al décimo trémolo el violín queda desafinado. Sabemos el tipo de pintura con el que está laqueado. Su costo es 20 chelines al que le restamos los trémolos que tenga en el momento, pero nunca baja de 15. El violín es valioso si está pintado con laca acrílica.

*/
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

  method tieneSordina() = true

  method costo() =
    if(self.tieneSordina()){
       costoBase + 5
    }
    else
      costoBase

  method esValiosa() = false

}

/*
object temperatura {

  var temperatura = 10

 
}
*/

object pianoBechstein {
/*
 method esValioso() =
    if(estaAfinada(habitacion) = true) {
      true
    } else {
      false
    }
  */  
}

object habitacion {
  /* pense en especificar bien las condiciones de la habitacion (tamaño) para despues usarlo por
  referencia en la afinacion y en base en eso en esValiosa*/
}

/*
el piano Bechstein, que por el momento está ubicado en una habitación de 5x5, suena 
afinado mientras se mantenga en una habitación de más de 20 metros cuadrados. También 
sabemos la última fecha en que lo revisó un técnico afinador (el piano sale de fábrica 
revisado por primera vez). Su costo es 2 chelines por el ancho de la habitación en donde 
está. El piano Bechstein es valioso si está afinado. */
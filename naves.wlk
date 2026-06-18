

class Nave {
    var velocidad = 0
    var direccion = 0
    var combustible = 0 

    method cargarCombustible(litros) {
        combustible = combustible + litros
    }

    method descargarCombustible(litros) {
        combustible = combustible - litros
    }

    method velocidad() = velocidad

    method direccion() = direccion

    method acelerar(cuanto) {
     velocidad = (velocidad + cuanto).min(100000)
    }

    method desacelerar(cuanto) {
        velocidad = (velocidad - cuanto).max(0)
    }

    method irHaciaElSol(){
      direccion = 10
    } 

    method escaparDelSol() {
        direccion = -10
    }

    method ponerseParaleloAlSol() {
        direccion = 0
    }

method acercarseUnPocoAlSol() {
    direccion = (direccion + 1).min(10)
}

method alejarseUnPocoDelSol() {
    direccion = (direccion - 1).max(-10)
}

method prepararViaje() {
    self.cargarCombustible(30000)
    self.acelerar(5000)
}



method estaTranquila() {
     return combustible >= 4000 && velocidad <= 12000  
}


method escapar()
method avisar()


method recibirAmenaza() {
  self.escapar()
  self.avisar()
}

method tienePocaActividad()

method estaDeRelajo() {
   return self.estaTranquila() && 
   self.tienePocaActividad()
}

}










class Baliza inherits Nave {
   var color 
   var cambioDeColor = false

   method color() = color

   method cambiarColorDeBaliza(colorNuevo){
         color = colorNuevo
         cambioDeColor = true

   }

   override method prepararViaje() {
    super().prepararViaje()
    self.cambiarColorDeBaliza("verde")
    self.ponerseParaleloAlSol()
   }

   

   override method estaTranquila() {
    return super().estaTranquila() &&
     color != "rojo"
   }



    override method escapar() {
       self.irHaciaElSol()
    }

    override method avisar() {
         self.cambiarColorDeBaliza("rojo")
    }

    override method tienePocaActividad() {
         return !cambioDeColor
    }
}

class Pasajeros inherits Nave {
    const pasajeros
    var racionesDeComida  = 0
    var racionesDeBebida = 0
    var comidaServida = 0

    method pasajeros() = pasajeros

    method cargarRacionDeComida(unaCantidad) {
       racionesDeComida = racionesDeComida + unaCantidad
    }
    
    method descargarRacionDeComida(unaCantidad) {
        racionesDeComida = racionesDeComida - unaCantidad
        comidaServida += unaCantidad
    }
    method cargarRacionDeBebida(unaCantidad) {
       racionesDeBebida = racionesDeBebida + unaCantidad
    }

    method descargarRacionDeBebida(unaCantidad) {
        racionesDeBebida = racionesDeBebida - unaCantidad
    }

    override method prepararViaje() {
        super().prepararViaje()
        self.cargarRacionDeComida(self.pasajeros() * 4)
        self.cargarRacionDeBebida(self.pasajeros() * 6)
        self.acercarseUnPocoAlSol()
    }

    override method escapar() {
    self.acelerar(self.velocidad())
}

    override method avisar() {
        self.descargarRacionDeComida(self.pasajeros())
        self.descargarRacionDeBebida(self.pasajeros() * 2)
}


override method tienePocaActividad() {
    return comidaServida < 50
}
}























class Combate inherits Nave {

    var visible = true

    var misilesDesplegados = false

    const mensajes = []

    method ponerseVisible() {
         visible = true
    }


    method ponerseInvisible() {
         visible = false
    }


    method estaInvisible() {
      return not visible
    }


    method desplegarMisiles() {
          misilesDesplegados = true
    }
    method replegarMisiles() {
         misilesDesplegados = false
    }
    method misilesDesplegados() {
        return misilesDesplegados
    }

    method emitirMensaje(mensaje) {
        mensajes.add(mensaje)
    }

    method mensajesEmitidos() {
        return mensajes
    }

    method primerMensajeEmitido() {
        mensajes.first()
    }

    method ultimoMensajeEmitido() {
        mensajes.last()
    }

    method esEscueta() {
        return mensajes.all({ elMensaje => elMensaje.size() <= 30 })
    }

    method emitioMensaje(mensaje) {
        mensajes.contains(mensaje)
    }

 override method prepararViaje() {
         super().prepararViaje()
         self.ponerseVisible()
         self.replegarMisiles()
         self.acelerar(15000)
         self.emitirMensaje("Saliendo en misión")
 }


 override method estaTranquila(){
    return super().estaTranquila() &&
    !misilesDesplegados
 }



   override method escapar() {
    self.acercarseUnPocoAlSol()
    self.acercarseUnPocoAlSol()
   }


   override method avisar() {
        self.emitirMensaje("Amenaza recibida")
        }
}

class Hospital inherits Pasajeros {
    var tieneQuirofanosPreparados = false
    

    method prepararQuirofanos() {
    tieneQuirofanosPreparados = true
}

method desarmarQuirofanos() {
    tieneQuirofanosPreparados = false
}
override method estaTranquila() {
    return super().estaTranquila() &&
           !tieneQuirofanosPreparados
}

 override method recibirAmenaza() {
    super().recibirAmenaza()
    self.prepararQuirofanos()
}
}

class Sigilosa inherits Combate {
 override method estaTranquila(){
    return super().estaTranquila() &&
    !self.estaInvisible()
 }

override method escapar() {
    super().escapar()
    self.desplegarMisiles()
    self.ponerseInvisible()
}

}
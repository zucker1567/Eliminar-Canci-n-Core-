package com.johan.canciones.controladores;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;

import com.johan.canciones.modelos.Cancion;
import com.johan.canciones.servicios.ServicioCanciones;

import jakarta.validation.Valid;

import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;



@Controller
public class ControladorCanciones {
    @Autowired
    private final ServicioCanciones servicioCanciones;

    public ControladorCanciones(ServicioCanciones servicioCanciones){
        this.servicioCanciones = servicioCanciones;
    }

    @GetMapping("/canciones")
    public String desplegarCanciones(Model modelo) {
        List<Cancion> listaCanciones = this.servicioCanciones.obtenerTodasLasCanciones();
        modelo.addAttribute("listaCancions", listaCanciones);
        return "canciones";
    }


    @GetMapping("/canciones/detalle/{idCancion}")
    public String desplegarDetalleCancion(@PathVariable Long idCancion, 
                                            Model model) {
        Cancion cancion =servicioCanciones.obtenerCancionPorId(idCancion);
        if (cancion != null) {
            model.addAttribute("cancion", cancion);
            return "detalleCancion";
        }
        return "redirect:/canciones";
    }
    
    

    @GetMapping("/canciones/formulario/agregar")
    public String formularioAgregarCancion(@ModelAttribute("nuevaCancion") Cancion nuevaCancion) {
        return "agregarCancion";
    }
    
    @PostMapping("/canciones/procesa/agregar") /* tiene que ser la misma que el formulario : action="/canciones/procesa/agregar" */
    public String postMethodName(@Valid @ModelAttribute("nuevaCancion") Cancion nuevaCancion,
                                BindingResult validaciones) {

        if (validaciones.hasErrors()) {
            return "agregarCancion";
        }
        this.servicioCanciones.agregarCancion(nuevaCancion);
        return "redirect:/canciones";
    }
    

    @GetMapping("/canciones/formulario/editar/{idCancion}")
    public String formularioEditarCancion(@PathVariable("idCancion") Long idCancion,
                                            Model modelo) {
        Cancion cancionExistente = servicioCanciones.obtenerCancionPorId(idCancion);
        if (cancionExistente != null) {
            modelo.addAttribute("cancion", cancionExistente);
            return "editarCancion"; // JSP que mostrará el formulario con los datos precargados
        }
        return "redirect:/canciones"; // Si no se encuentra, redirige a la lista
    }



    @PutMapping("/canciones/procesa/editar/{idCancion}")
    public String procesarEditarCancion(@Valid @ModelAttribute("cancion") Cancion cancion,
                                        BindingResult validaciones,
                                        @PathVariable("idCancion") Long idCancion) {
        if (validaciones.hasErrors()) {
            return "editarCancion";
        }
        cancion.setId(idCancion);
        this.servicioCanciones.actualizarCancion(cancion);
        return "redirect:/canciones";
    }

    

    @DeleteMapping("/eliminar/cancion/{idCancion}")
    public String eliminarCancion(@PathVariable Long idCancion){
        this.servicioCanciones.procesarEliminarCancion(idCancion);
        return "redirect:/canciones";
    }

}

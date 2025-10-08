package com.johan.canciones.repositorios;

import java.util.List;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.johan.canciones.modelos.Cancion;

@Repository
public interface RepositorioCanciones extends CrudRepository<Cancion, Long>{
    List<Cancion> findAll();
    

    //metodo save no se indica ya en el repositorio 

    Cancion save(Cancion nuevaCancion);


    public void deleteById(Long idCancion);//necesario plao para elimnar 

}

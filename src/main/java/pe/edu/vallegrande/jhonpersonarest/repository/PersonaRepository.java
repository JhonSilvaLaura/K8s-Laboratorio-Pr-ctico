package pe.edu.vallegrande.jhonpersonarest.repository;

import org.springframework.data.repository.reactive.ReactiveCrudRepository;
import pe.edu.vallegrande.jhonpersonarest.model.Persona;

public interface PersonaRepository extends ReactiveCrudRepository<Persona,Long> {

}

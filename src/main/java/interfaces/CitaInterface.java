package interfaces;

import java.util.List;
import modelo.Cita;

public interface CitaInterface {
	
	public List<Cita> listar();
    public int registrar(Cita c);
    public int cambiarEstado(int idCita, String nuevoEstado);
    public int eliminar(int idCita);

}

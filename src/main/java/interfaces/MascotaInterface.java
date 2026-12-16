package interfaces;

import java.util.List;
import modelo.Mascota;

public interface MascotaInterface {
	
	public List<Mascota> listar();
    public int registrar(Mascota m);
    public Mascota obtenerPorId(int id);
    public int actualizar(Mascota m);
    public int eliminar(int id);
	
}

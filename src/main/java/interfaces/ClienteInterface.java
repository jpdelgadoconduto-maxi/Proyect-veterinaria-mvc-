package interfaces;

import java.util.List;
import modelo.Cliente;

public interface ClienteInterface {
	
	public List<Cliente> listar();
    public int registrar(Cliente c);
    public Cliente obtenerPorId(int id);
    public int actualizar(Cliente c);
    public int eliminar(int id);

}

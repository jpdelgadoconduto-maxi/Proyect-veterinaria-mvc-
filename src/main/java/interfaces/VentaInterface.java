package interfaces;

import java.util.List;
import modelo.ServicioProducto;
import modelo.Venta;

public interface VentaInterface {
    public List<ServicioProducto> listarServiciosProductos();
    public List<Venta> listarVentas();
    public int registrarVentaMultiple(int idCliente, String dniNuevo, String nomNuevo, String apeNuevo, 
                                        String mascotaInfo, String detalleIndicaciones, int idUsuario, 
                                        String[] idsItems, String[] cantidades);
    public int registrarItem(ServicioProducto sp);
    public int actualizarItem(ServicioProducto sp);
    public int eliminarItem(int idServProd);

}

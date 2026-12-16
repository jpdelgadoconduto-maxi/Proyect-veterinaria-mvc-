package modelo;

public class ServicioProducto {
	 private int idServProd;
	    private String nombre;
	    private String tipo;
	    private double precio;
	    private int stock;
	    private String especie;   // PERROS, GATOS, AVES, CONEJOS, TODOS
	    private String categoria;
	    
		public String getEspecie() {
			return especie;
		}

		public void setEspecie(String especie) {
			this.especie = especie;
		}

		public String getCategoria() {
			return categoria;
		}

		public void setCategoria(String categoria) {
			this.categoria = categoria;
		}

		public ServicioProducto() {
			super();
		}

		public int getIdServProd() {
			return idServProd;
		}

		public void setIdServProd(int idServProd) {
			this.idServProd = idServProd;
		}

		public String getNombre() {
			return nombre;
		}

		public void setNombre(String nombre) {
			this.nombre = nombre;
		}

		public String getTipo() {
			return tipo;
		}

		public void setTipo(String tipo) {
			this.tipo = tipo;
		}

		public double getPrecio() {
			return precio;
		}

		public void setPrecio(double precio) {
			this.precio = precio;
		}

		public int getStock() {
			return stock;
		}

		public void setStock(int stock) {
			this.stock = stock;
		}
		
	    

}

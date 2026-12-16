package modelo;

public class Historial {
    private int idHistorial;
    private int idMascota;
    private String fecha;
    private String motivo;
    private String tratamiento;
    private double peso;
    private int idInternamiento;

    public Historial() {
    }

    public int getIdHistorial() {
        return idHistorial;
    }

    public int getIdInternamiento() {
		return idInternamiento;
	}

	public void setIdInternamiento(int idInternamiento) {
		this.idInternamiento = idInternamiento;
	}

	public void setIdHistorial(int idHistorial) {
        this.idHistorial = idHistorial;
    }

    public int getIdMascota() {
        return idMascota;
    }

    public void setIdMascota(int idMascota) {
        this.idMascota = idMascota;
    }

    public String getFecha() {
        return fecha;
    }

    public void setFecha(String fecha) {
        this.fecha = fecha;
    }

    public String getMotivo() {
        return motivo;
    }

    public void setMotivo(String motivo) {
        this.motivo = motivo;
    }

    public String getTratamiento() {
        return tratamiento;
    }

    public void setTratamiento(String tratamiento) {
        this.tratamiento = tratamiento;
    }

    public double getPeso() {
        return peso;
    }

    public void setPeso(double peso) {
        this.peso = peso;
    }
}

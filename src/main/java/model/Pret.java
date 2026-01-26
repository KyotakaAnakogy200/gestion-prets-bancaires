package model;

public class Pret {
    private int idPret;
    private String type;
    private double taux;
    private int duree;
    private double mensualite;
    private int idClient;

    public int getIdPret() { return idPret; }
    public void setIdPret(int idPret) { this.idPret = idPret; }
    public String getType() { return type; }
    public void setType(String type) { this.type = type; }
    public double getTaux() { return taux; }
    public void setTaux(double taux) { this.taux = taux; }
    public int getDuree() { return duree; }
    public void setDuree(int duree) { this.duree = duree; }
    public double getMensualite() { return mensualite; }
    public void setMensualite(double mensualite) { this.mensualite = mensualite; }
    public int getIdClient() { return idClient; }
    public void setIdClient(int idClient) { this.idClient = idClient; }
}

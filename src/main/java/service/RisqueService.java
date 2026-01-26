package service;

public class RisqueService {

    public static String evaluerRisque(double revenu, double mensualite) {
        double taux = (mensualite / revenu) * 100;

        if (taux <= 30) return "FAIBLE";
        if (taux <= 40) return "MOYEN";
        return "ÉLEVÉ";
    }

    public static String badgeBootstrap(String risque) {
        switch (risque) {
            case "FAIBLE": return "success";
            case "MOYEN": return "warning";
            default: return "danger";
        }
    }
}

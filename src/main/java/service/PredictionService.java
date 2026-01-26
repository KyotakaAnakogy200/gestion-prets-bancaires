package service;

public class PredictionService {

    public String risquePret(double revenu, double mensualite, int duree) {

        double tauxEndettement = (mensualite / revenu) * 100;

        if (tauxEndettement < 30 && duree < 120) {
            return "Faible";
        } else if (tauxEndettement < 45 && duree <= 240) {
            return "Moyen";
        } else {
            return "Élevé";
        }
    }

    public int scoreRisque(String risque) {
        switch (risque) {
            case "Faible": return 1;
            case "Moyen": return 2;
            default: return 3;
        }
    }

    // ⭐ NOUVEAU : score pondéré
    public double scorePondere(double revenu, double mensualite, int duree, double taux) {

        double endettement = mensualite / revenu;
        double score = 0;

        score += endettement * 0.5;
        score += (duree / 300.0) * 0.3;
        score += (taux / 10.0) * 0.2;

        return score;
    }
}

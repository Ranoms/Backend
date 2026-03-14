package com.example.service;

import com.example.models.Note;
import com.example.models.Param;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class ResolutionService {

    public double calculer(List<Note> notes, List<Param> params) {

        double min = Double.MAX_VALUE;
        double max = Double.MIN_VALUE;
        double somme = 0;

        for (Note n : notes) {
            double val = n.getNote();
            somme += val;

            if (val < min) min = val;
            if (val > max) max = val;
        }

        double moyenne = somme / notes.size();
        double ecart = max - min;

        Param meilleurParam = null;
        double meilleureDifference = Double.MAX_VALUE;

        for (Param param : params) {

            if (param.getOperateur().comparer(ecart, param.getSeuil())) {

                double difference = Math.abs(ecart - param.getSeuil());

                if (difference < meilleureDifference) {
                    meilleureDifference = difference;
                    meilleurParam = param;
                }

                else if (difference == meilleureDifference  && meilleurParam != null) {
                    if (param.getSeuil() < meilleurParam.getSeuil()) {
                        meilleurParam = param;
                    }
                }
            }
        }

        if (meilleurParam != null) {

            String resolution = meilleurParam.getResolution().getNom();

            switch (resolution) {

                case "min":
                    return min;

                case "max":
                    return max;

                case "moyenne":
                    return moyenne;
            }
        }

        return moyenne;
    }
}
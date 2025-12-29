package org.xtext.example.mydsl.validation;

import org.eclipse.xtext.validation.Check;
import org.xtext.example.mydsl.myDsl.MyDslPackage;
import org.xtext.example.mydsl.myDsl.Serveur;
import org.xtext.example.mydsl.myDsl.Reseau;

/**
 * Cette classe implémente les règles de validation personnalisées (Étape 4 du TP).
 */
public class MyDslValidator extends AbstractMyDslValidator {

    @Check
    public void checkRamPositive(Serveur serveur) {
        // Validation demandée : les valeurs doivent être cohérentes (Étape 4)
        if (serveur.getRam() <= 0) {
            error("La RAM doit être supérieure à 0 Go", 
                  MyDslPackage.Literals.SERVEUR__RAM);
        }
    }

    @Check
    public void checkCidrNotEmpty(Reseau reseau) {
        // Avertissement si une information nécessaire est manquante
        if (reseau.getCidr() == null || reseau.getCidr().isEmpty()) {
            warning("Un réseau sans CIDR pourrait ne pas fonctionner", 
                    MyDslPackage.Literals.RESEAU__CIDR);
        }
    }
}
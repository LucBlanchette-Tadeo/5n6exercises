import { logger } from "firebase-functions";
import { HttpsError, onCall } from "firebase-functions/v2/https";

export const multiplier = onCall((request) => {
    const nombre1 = request.data.nombre1;
    const nombre2 = request.data.nombre2;
    const nombre3 = request.data.nombre3;

    const resultat = nombre1 * nombre2 * nombre3;
    logger.info(`Valeurs reçues : ${nombre1}, ${nombre2}, ${nombre3}, valeur calculée : ${resultat}`);
    return resultat;

});
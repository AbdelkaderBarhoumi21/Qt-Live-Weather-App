pragma Singleton

import QtQuick

QtObject {

    function sendRequest(url, callback) {

        let req = new XMLHttpRequest()
        req.timeout = 1000
        //req.onerror est exécuté quand il y a un problème avec la connexion réseau, par exemple si l'URL n'est pas valide
        //Dans ce gestionnaire, si une fonction callback a été fournie, celle-ci est appelée avec un objet d'erreur qui contient
        req.onerror = function () {
            if (typeof callback === "function")
                callback({
                             "status": 0,
                             "error": "network error"
                         })
        }
        //gère les délai d'attente : si la requête prend trop de temps pour répondre (ici plus de 10 secondes), il déclenche ce gestionnaire.
        //Il appelle également la fonction callback, mais avec un objet d'erreur indiquant un timeout
        req.ontimeout = function () {
            if (typeof callback === "function")
                callback({
                             "status": 0,
                             "error": "timeout"
                         })
        }

        req.onreadystatechange = function () {
            if (req.readyState === XMLHttpRequest.DONE) {
                const response = {
                    "status": req.status,
                    "headers": req.getAllResponseHeaders(),
                    "contentType": req.getResponseHeader("Content-Type") || "",
                    "content": req.response
                }
                console.log("URL:", url)
                console.log("Response:", response.content)
                if (typeof callback === "function")
                    callback(response)
            }
        }

        req.open("GET", url)
        //Envoie la requête. La suite (réception) déclenchera onreadystatechange plus tard.
        req.send()
    }
}

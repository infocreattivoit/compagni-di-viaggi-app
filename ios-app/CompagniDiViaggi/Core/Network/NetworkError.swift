//
//  NetworkError.swift
//  Compagni di Viaggi
//
//  Network Error Handling
//

import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case invalidResponse
    case noData
    case decodingError(Error)
    case serverError(Int, String?)
    case unauthorized
    case forbidden
    case notFound
    case timeout
    case noInternet
    case unknown(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "URL non valido"
        case .invalidResponse:
            return "Risposta del server non valida"
        case .noData:
            return "Nessun dato ricevuto"
        case .decodingError(let error):
            return "Errore nella decodifica dei dati: \(error.localizedDescription)"
        case .serverError(let code, let message):
            return message ?? "Errore del server (\(code))"
        case .unauthorized:
            return "Non autorizzato. Effettua nuovamente il login"
        case .forbidden:
            return "Accesso negato"
        case .notFound:
            return "Risorsa non trovata"
        case .timeout:
            return "Timeout della richiesta"
        case .noInternet:
            return "Nessuna connessione internet"
        case .unknown(let error):
            return "Errore sconosciuto: \(error.localizedDescription)"
        }
    }
}

// MARK: - API Error Response
struct APIErrorResponse: Codable {
    let success: Bool
    let error: String?
    let message: String?
}

import Foundation

// MARK: - DoctorService

class DoctorService {

    static let shared = DoctorService()
    private init() {}

    private let apiKey  = "hk_mohll0c61be48c3874623aa36bd945a9cf0c40d8ddd3611e73c9e7b19691e36dcb177c8e"
    private let baseURL = "https://doctorsapi.com/api"

  
    func fetchDoctors(
        name:      String? = nil,
        specialty: String? = nil,
        city:      String? = nil,
        state:     String? = nil,
        page:      Int = 1,
        limit:     Int = 10,
        completion: @escaping (Result<[DoctorAPIModel], Error>) -> Void
    ) {
        var components = URLComponents(string: "\(baseURL)/doctors")!
        var queryItems: [URLQueryItem] = [
            URLQueryItem(name: "page",  value: "\(page)"),
            URLQueryItem(name: "limit", value: "\(limit)"),
        ]
        if let name      = name      { queryItems.append(URLQueryItem(name: "name",      value: name)) }
        if let specialty = specialty { queryItems.append(URLQueryItem(name: "specialty", value: specialty)) }
        if let city      = city      { queryItems.append(URLQueryItem(name: "city",      value: city)) }
        if let state     = state     { queryItems.append(URLQueryItem(name: "state",     value: state)) }
        components.queryItems = queryItems

        guard let url = components.url else {
            completion(.failure(DoctorServiceError.invalidURL))
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue(apiKey, forHTTPHeaderField: "api-key")
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                DispatchQueue.main.async { completion(.failure(error)) }
                return
            }
            guard let data = data else {
                DispatchQueue.main.async { completion(.failure(DoctorServiceError.noData)) }
                return
            }
            do {
                let result = try JSONDecoder().decode(DoctorsAPIResponse.self, from: data)
                DispatchQueue.main.async { completion(.success(result.doctors)) }
            } catch {
                DispatchQueue.main.async { completion(.failure(error)) }
            }
        }.resume()
    }

    // MARK: - Search Doctors 
    func searchDoctors(
        query: String,
        completion: @escaping (Result<[DoctorAPIModel], Error>) -> Void
    ) {
       
        fetchDoctors(name: query, completion: completion)
    }

    // MARK: - Fetch by Specialty
    func fetchDoctors(
        specialty: String,
        completion: @escaping (Result<[DoctorAPIModel], Error>) -> Void
    ) {
        fetchDoctors(specialty: specialty, limit: 25, completion: completion)
    }
}

// MARK: - Errors
enum DoctorServiceError: LocalizedError {
    case invalidURL
    case noData

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Invalid API URL."
        case .noData:     return "No data returned from server."
        }
    }
}

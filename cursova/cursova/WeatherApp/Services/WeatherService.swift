import Foundation

class WeatherService {
    private let apiKey = "ab0069499127cfcfd1acbb1b07b084ed"
    private let baseURL = "https://api.openweathermap.org/data/2.5"
    private let geoURL = "https://api.openweathermap.org/geo/1.0"

    func fetchWeather(city: String) async throws -> WeatherResponse {
        let urlString = "\(baseURL)/weather?q=\(city)&appid=\(apiKey)&units=metric&lang=uk"
        guard let encodedString = urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: encodedString) else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(WeatherResponse.self, from: data)
    }

    func fetchForecast(city: String) async throws -> ForecastResponse {
        let urlString = "\(baseURL)/forecast?q=\(city)&appid=\(apiKey)&units=metric&lang=uk"
        guard let encodedString = urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: encodedString) else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(ForecastResponse.self, from: data)
    }
    
    // Новий метод для пошуку міст
    func searchCities(query: String) async throws -> [CitySearchResult] {
        let urlString = "\(geoURL)/direct?q=\(query)&limit=8&appid=\(apiKey)"
        guard let encodedString = urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: encodedString) else {
            return []
        }

        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode([CitySearchResult].self, from: data)
    }
}

// Модель для результатів пошуку міст
struct CitySearchResult: Codable {
    let name: String
    let country: String
    let state: String?
    
    var displayName: String {
        if let state = state {
            return "\(name), \(state), \(country)"
        }
        return "\(name), \(country)"
    }
}

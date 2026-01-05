import UIKit

class ViewController: UIViewController {
    
    
    @IBOutlet weak var cityTextField: UITextField!           // შეყვანის ველი
    
    @IBOutlet weak var searchButton: UIButton!               // "ძებნა" ღილაკი
    
    @IBOutlet weak var cityNameField: UITextField!           // "ქალაქი
    @IBOutlet weak var temperatureField: UITextField!        // "ტემპერატურა
    @IBOutlet weak var descriptionField: UITextField!        // "აღწერა
    @IBOutlet weak var humidityField: UITextField!           // "ტენიანობა
    @IBOutlet weak var windField: UITextField!               // "ქარი
    
  
    let apiKey = "ef01d3d76d05e676a597fd388c272fac"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        clearWeatherFields()
        
        
        makeResultFieldsReadOnly()
        
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        view.addGestureRecognizer(tap)
    }
    
    func makeResultFieldsReadOnly() {
        cityNameField.isUserInteractionEnabled = false
        temperatureField.isUserInteractionEnabled = false
        descriptionField.isUserInteractionEnabled = false
        humidityField.isUserInteractionEnabled = false
        windField.isUserInteractionEnabled = false
    }
    
    func clearWeatherFields() {
        cityNameField.text = ""
        temperatureField.text = "--°"
        descriptionField.text = "--"
        humidityField.text = "--%"
        windField.text = "-- კმ/სთ"
    }
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    
   
    @IBAction func searchButtonTapped(_ sender: UIButton) {
        guard let city = cityTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines),
              !city.isEmpty else {
            return
        }
        
        let encodedCity = city.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? city
        fetchWeather(for: encodedCity)
    }
    

    func fetchWeather(for city: String) {
        let urlString = "https://api.openweathermap.org/data/2.5/weather?q=\(city)&appid=\(apiKey)&units=metric&lang=ka"
        
        guard let url = URL(string: urlString) else {
            print("Invalid URL")
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                print("Network error: \(error.localizedDescription)")
                return
            }
            
            guard let data = data else {
                print("No data received")
                return
            }
            
            
            DispatchQueue.main.async {
                do {
                    let weatherData = try JSONDecoder().decode(WeatherResponse.self, from: data)
                    
                    self.cityNameField.text = weatherData.name
                    self.temperatureField.text = "\(Int(weatherData.main.temp))°"
                    self.descriptionField.text = weatherData.weather.first?.description.capitalized ?? "--"
                    self.humidityField.text = "\(weatherData.main.humidity)%"
                    self.windField.text = "\(Int(weatherData.wind.speed)) კმ/სთ"
                } catch {
                    print("JSON parsing error: \(error)")
                    self.clearWeatherFields()
                }
            }
        }.resume()
    }
    
    struct WeatherResponse: Decodable {
        let name: String
        let main: Main
        let weather: [Weather]
        let wind: Wind
    }
    
    struct Main: Decodable {
        let temp: Double
        let humidity: Int
    }
    
    struct Weather: Decodable {
        let description: String
    }
    
    struct Wind: Decodable {
        let speed: Double
    }
}

//
//  FahrenheitViewController.swift
//  WeatherAppFinal
//
//  Created by mac on 08/05/2024.
//

import UIKit

class FahrenheitViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    
    @IBOutlet weak var cityTextField: UITextField!
    
    @IBOutlet weak var showAverageWeather: UISwitch!
    
    
    @IBOutlet weak var temperatureView: UITableView!
    
    let temperatureTableIdentifier = "TemperatureTableIdentifier"
    
    let days = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]
    
    let tempBeirut = [70, 71, 72, 74, 77, 75, 76]
    let tempKoura = [71, 72, 78, 79, 74, 73, 71]
    let tempTripoli = [72, 73, 71, 76, 78, 76, 73]
    
    let tempAverage = [71, 72, 75, 77, 74, 76, 74]
    
    var tempShown: [Int] = []


    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
    }


    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return days.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        var cell = tableView.dequeueReusableCell(withIdentifier: temperatureTableIdentifier)
        if (cell == nil) {
            cell = UITableViewCell(
                style: UITableViewCell.CellStyle.subtitle,
                reuseIdentifier: temperatureTableIdentifier)
        }

        cell?.textLabel?.text = days[indexPath.row]
        
        if tempShown.indices.contains(indexPath.row) {
            cell?.detailTextLabel?.text = "\(tempShown[indexPath.row])°F"
        } else {
            cell?.detailTextLabel?.text = " "
        }
        
        let image = UIImage(named: "fahrenheit")
            cell?.imageView?.image = image
            let highlightedImage = UIImage(named: "fahrenheit")
            cell?.imageView?.highlightedImage = highlightedImage
        
        return cell!
    }
    
    @IBAction func checkWeather(_ sender: UIButton) {
        let selectedCity = cityTextField.text
        if showAverageWeather.isOn {
            tempShown = tempAverage
        }
        else {
            switch selectedCity {
            case "Beirut":
                tempShown = tempBeirut
            case "Tripoli":
                tempShown = tempTripoli
            default:
                tempShown = tempKoura
            }
        }
        temperatureView.reloadData()
    }
}

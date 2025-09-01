//
//  CelsiusViewController.swift
//  WeatherAppFinal
//
//  Created by mac on 08/05/2024.
//

import UIKit

class CelsiusViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    
    @IBOutlet weak var cityTextField: UITextField!
    
    @IBOutlet weak var showAverageTemperature: UISwitch!
    
    @IBOutlet weak var temperatureView: UITableView!
    
    
    let temperatureTableIdentifier = "TemperatureTableIdentifier"
    let days = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]
    
    let tempBeirut = [22, 22, 23, 24, 26, 25, 27]
    let tempKoura = [20, 21, 22, 23, 25, 24, 22]
    let tempTripoli = [22, 22, 23, 24, 26, 23, 25]
    
    let tempAverage = [21, 22, 23, 24, 26, 24, 24]
    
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
            cell?.detailTextLabel?.text = "\(tempShown[indexPath.row])°C"
        } else {
            cell?.detailTextLabel?.text = " "
        }
        
        let image = UIImage(named: "celsius")
            cell?.imageView?.image = image
            let highlightedImage = UIImage(named: "celsius")
            cell?.imageView?.highlightedImage = highlightedImage
        
        return cell!
    }
    
    @IBAction func checkWeather(_ sender: UIButton) {
        let selectedCity = cityTextField.text
        if showAverageTemperature.isOn {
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

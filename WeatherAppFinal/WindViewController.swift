//
//  WindViewController.swift
//  WeatherAppFinal
//
//  Created by mac on 08/05/2024.
//

import UIKit

class WindViewController: UIViewController , UITableViewDelegate, UITableViewDataSource {

    
    @IBOutlet weak var cityTextField: UITextField!
    
    
    @IBOutlet weak var showAverageWind: UISwitch!
    
    
    @IBOutlet weak var windView: UITableView!
    
    let windTableIdentifier = "WindTableIdentifier"
    let days = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]
    
    let windBeirut = [27, 21, 16, 16, 18, 20, 23]
    let windKoura = [34, 24, 18, 14, 14, 16, 20]
    let windTripoli = [35, 24, 19, 14, 14, 15, 18]
    
    let windAverage = [30, 22, 19, 16, 20, 19, 15]
    
    var windShown: [Int] = []


    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
    }


    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return days.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        var cell = tableView.dequeueReusableCell(withIdentifier: windTableIdentifier)
        if (cell == nil) {
            cell = UITableViewCell(
                style: UITableViewCell.CellStyle.subtitle,
                reuseIdentifier: windTableIdentifier)
        }

        cell?.textLabel?.text = days[indexPath.row]
        
        if windShown.indices.contains(indexPath.row) {
            cell?.detailTextLabel?.text = "\(windShown[indexPath.row]) km/h"
        } else {
            cell?.detailTextLabel?.text = " "
        }
        
        let image = UIImage(named: "wind")
            cell?.imageView?.image = image
            let highlightedImage = UIImage(named: "wind")
            cell?.imageView?.highlightedImage = highlightedImage
        
        return cell!
    }
    
    @IBAction func checkWeather(_ sender: UIButton) {
        let selectedCity = cityTextField.text
        if showAverageWind.isOn {
            windShown = windAverage
        }
        else {
            switch selectedCity {
            case "Beirut":
                windShown = windBeirut
            case "Tripoli":
                windShown = windTripoli
            default:
                windShown = windKoura
            }
        }
        windView.reloadData()
    }
}




//
//  ViewController.swift
//  SimpsonBook
//
//  Created by Nigar Bozbaş on 3.02.2026.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var tableView: UITableView!
    
    var MySimpsons = [Simpsons]()
    var chosenSimspon : Simpsons?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.delegate = self
        tableView.dataSource = self
        
        let homer = Simpsons.init(initName: "Homer Simpson", initJob: "Nuclear Safety", initImage: UIImage.homerSimpson)
        let marge = Simpsons.init(initName: "Marge Simpson", initJob: "Housewife", initImage: UIImage.margeSimpson)
        let bart = Simpsons.init(initName: "Bart Simpson", initJob: "Student", initImage: UIImage.bartSimpson)
        let lisa = Simpsons.init(initName: "Lisa Simpson", initJob: "Student", initImage: UIImage.lisaSimpson)
        let maggie = Simpsons.init(initName: "Maggie Simpson", initJob: "Baby", initImage: UIImage.maggieSimpson)
        
        MySimpsons.append(homer)
        MySimpsons.append(marge)
        MySimpsons.append(bart)
        MySimpsons.append(lisa)
        MySimpsons.append(maggie)

        
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return MySimpsons.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        
        cell.textLabel?.text = MySimpsons[indexPath.row].name
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        chosenSimspon = MySimpsons[indexPath.row]
        self.performSegue(withIdentifier: "toDetailsVC", sender: nil)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        
        if segue.identifier == "toDetailsVC" {
            let destinationVC = segue.destination as! detailsVC
            destinationVC.selectedSimpson = chosenSimspon
        }
    }
}


//
//  ViewController.swift
//  VoiceOverLabels
//
//  Created by MD RASHID IQUBAL on 03/10/25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    
    let data = [["phone.connection", "phone.connectio", "Phone Connection and Settings here!"], ["phone.circle", "phone.circle", "Circular phone you can use here!"], ["phone.badge.plus", "phone.badge.plus", "Phone badge plus you can use here!"]]
    
    let reuseIdentifier = "CustomTableViewCell"
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
        //tableView.register(UINib(nibName: reuseIdentifier, bundle: nil), forCellReuseIdentifier: reuseIdentifier)
        tableView.dataSource = self
        tableView.delegate = self
        
        print(#function)
    }
}


extension ViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: reuseIdentifier, for: indexPath) as! CustomTableViewCell
        cell.populate(data: data[indexPath.row])
        return cell
    }
}

extension ViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print(#function)
    }
}


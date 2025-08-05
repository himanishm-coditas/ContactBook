//
//  DetailsViewController.swift
//  ContactBook
//
//  Created by Coditas-Admin on 28/07/25.
//

import UIKit

class DetailsViewController: UIViewController {
    var contact: ContactModel?
    
    @IBOutlet weak var fullNameLabel: UILabel!
    @IBOutlet weak var companyLabel: UILabel!
    @IBOutlet weak var phoneNoLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()

        guard let contact = self.contact else{
            return
        }
        
        fullNameLabel.text = "\(contact.firstName) \(contact.lastName)"
        companyLabel.text = contact.companyName
        phoneNoLabel.text = String(contact.contactNumber)
    }
}

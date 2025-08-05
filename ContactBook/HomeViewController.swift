//
//  HomeViewController.swift
//  ContactBook
//
//  Created by Coditas-Admin on 28/07/25.
//

import UIKit

class HomeViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    @IBOutlet weak var contactsTable: UITableView!
    var contacts:[ContactModel] = loadContacts()
     
    override func viewDidLoad() {
        super.viewDidLoad()
        contactsTable.delegate = self
        contactsTable.dataSource = self
    }
    
    // MARK: - UITableViewDataSource
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return contacts.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ContactCell", for: indexPath)
        let contact = contacts[indexPath.row]
        cell.textLabel?.text = "\(contact.firstName) \(contact.lastName)"
        return cell
    }
    
    // MARK: - UITableViewDelegate
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedContact = contacts[indexPath.row]
        performSegue(withIdentifier: "showContactDetail", sender: selectedContact)
        tableView.deselectRow(at: indexPath, animated: true)
    }

    // MARK: - Navigation
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showContactDetail" {
            if let detailVC = segue.destination as? DetailsViewController,
               let selectedContact = sender as? ContactModel {
                detailVC.contact = selectedContact
            }
        }
    }
}

func loadContacts() -> [ContactModel] {
    guard let url = Bundle.main.url(forResource: "contacts", withExtension: "json") else {
        fatalError("Failed to locate contacts.json in bundle.")
    }

    guard let data = try? Data(contentsOf: url) else {
        fatalError("Failed to load contacts.json from bundle.")
    }

    do {
        let decoder = JSONDecoder()
        let contacts = try decoder.decode([ContactModel].self, from: data)
        return contacts
    } catch {
        fatalError("Failed to decode contacts.json: \(error)")
    }
}

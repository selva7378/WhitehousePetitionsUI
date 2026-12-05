//
//  ViewController.swift
//  WhitehousePetitionsUI
//
//  Created by Remitbee on 02/12/26.
//

import UIKit

class ViewController: UITableViewController {
    var petitions = [Petition]()
    var filteredPetitions = [Petition]()
    private var currentFilter = ""
    private var defaultTitle = "Whitehouse Petitions"

    override func viewDidLoad() {
        super.viewDidLoad()

        navigationItem.leftBarButtonItem = UIBarButtonItem(
            title: "Filter",
            style: .plain,
            target: self,
            action: #selector(promptForFilter)
        )
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Credits",
            style: .plain,
            target: self,
            action: #selector(showCredits)
        )

        // let urlString = "https://api.whitehouse.gov/v1/petitions.json?limit=100"
        let urlString: String

        if navigationController?.tabBarItem.tag == 0 {
            defaultTitle = "Most Recent"
            // urlString = "https://api.whitehouse.gov/v1/petitions.json?limit=100"
            urlString = "https://www.hackingwithswift.com/samples/petitions-1.json"
        } else {
            defaultTitle = "Top Rated"
            // urlString = "https://api.whitehouse.gov/v1/petitions.json?signatureCountFloor=10000&limit=100"
            urlString = "https://www.hackingwithswift.com/samples/petitions-2.json"
        }
        navigationItem.title = defaultTitle

        // Previous DispatchQueue GCD approach:
        // DispatchQueue.global(qos: .userInitiated).async { [weak self] in
        //     if let url = URL(string: urlString),
        //        let data = try? Data(contentsOf: url) {
        //         DispatchQueue.main.async {
        //             self?.parse(json: data)
        //         }
        //         return
        //     }
        //
        //     DispatchQueue.main.async {
        //         self?.showError()
        //     }
        // }

        performSelector(inBackground: #selector(fetchJSON), with: urlString)
    }

    @objc nonisolated func fetchJSON(_ urlString: String) {
        if let url = URL(string: urlString),
           let data = try? Data(contentsOf: url) {
            performSelector(onMainThread: #selector(parse(json:)), with: data, waitUntilDone: false)
            return
        }

        performSelector(onMainThread: #selector(showError), with: nil, waitUntilDone: false)
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredPetitions.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        let petition = filteredPetitions[indexPath.row]
        cell.textLabel?.text = petition.title
        cell.detailTextLabel?.text = petition.body
        return cell
    }

    @objc func parse(json: Data) {
        let decoder = JSONDecoder()

        if let jsonPetitions = try? decoder.decode(Petitions.self, from: json) {
            petitions = jsonPetitions.results
            applyFilter(currentFilter)
        } else {
            showError()
        }
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = DetailViewController()
        vc.detailItem = filteredPetitions[indexPath.row]
        navigationController?.pushViewController(vc, animated: true)
    }

    @objc func showCredits() {
        let ac = UIAlertController(
            title: "Credits",
            message: "The data comes from the We The People API of the Whitehouse.",
            preferredStyle: .alert
        )
        ac.addAction(UIAlertAction(title: "OK", style: .default))
        present(ac, animated: true)
    }

    @objc func promptForFilter() {
        let ac = UIAlertController(
            title: "Filter Petitions",
            message: "Enter a keyword to search titles or descriptions.",
            preferredStyle: .alert
        )
        ac.addTextField { [weak self] textField in
            textField.placeholder = "Keyword"
            textField.text = self?.currentFilter
            textField.clearButtonMode = .whileEditing
        }

        ac.addAction(UIAlertAction(title: "Filter", style: .default) { [weak self, weak ac] _ in
            let query = ac?.textFields?[0].text ?? ""
            self?.applyFilter(query)
        })

        if !currentFilter.isEmpty {
            ac.addAction(UIAlertAction(title: "Show All", style: .destructive) { [weak self] _ in
                self?.applyFilter("")
            })
        }

        ac.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(ac, animated: true)
    }

    private func applyFilter(_ query: String) {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        currentFilter = trimmed
        let sourcePetitions = petitions
        let baseTitle = defaultTitle

        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            let matchingPetitions: [Petition]
            if trimmed.isEmpty {
                matchingPetitions = sourcePetitions
            } else {
                matchingPetitions = sourcePetitions.filter {
                    $0.title.localizedCaseInsensitiveContains(trimmed)
                        || $0.body.localizedCaseInsensitiveContains(trimmed)
                }
            }

            DispatchQueue.main.async {
                guard let self, self.currentFilter == trimmed else { return }
                self.filteredPetitions = matchingPetitions

                if trimmed.isEmpty {
                    self.navigationItem.title = baseTitle
                    self.navigationItem.leftBarButtonItem?.title = "Filter"
                } else {
                    self.navigationItem.title = "\"\(trimmed)\" (\(matchingPetitions.count))"
                    self.navigationItem.leftBarButtonItem?.title = "Filtered"
                }

                self.tableView.reloadData()
            }
        }
    }

    @objc func showError() {
        // Previous DispatchQueue main-thread wrapper:
        // DispatchQueue.main.async {
        //     let ac = UIAlertController(title: "Loading error", message: "There was a problem loading the feed; please check your connection and try again.", preferredStyle: .alert)
        //     ac.addAction(UIAlertAction(title: "OK", style: .default))
        //     self.present(ac, animated: true)
        // }

        let ac = UIAlertController(title: "Loading error", message: "There was a problem loading the feed; please check your connection and try again.", preferredStyle: .alert)
        ac.addAction(UIAlertAction(title: "OK", style: .default))
        present(ac, animated: true)
    }
}


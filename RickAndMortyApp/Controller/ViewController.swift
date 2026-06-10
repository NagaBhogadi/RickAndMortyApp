import UIKit

// MARK: - CharacterNavigationProtocol
////protocol CharacterNavigationProtocol: AnyObject {
//    func navigateToCharacterDetails(character: CharacterModel)
//}
class ViewController: UIViewController {

    // MARK: - Outlets
    
    @IBOutlet weak var tableView: UITableView!
    
    // MARK: - Properties
    
    var characters: [CharacterModel] = []
    
    // MARK: - Life Cycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("Loded")
        title = "Rick and Morty"
        fetchCharacters()
        setupTableView()
      
    }
    
    // MARK: - Setup TableView
    
    func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 90
    }

    // MARK: - API Call
    
    func fetchCharacters() {
        guard let url = URL(string: "https://rickandmortyapi.com/api/character") else {
            print("Invalid URL")
            return
        }
        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            if let error = error {
                print("API Error: \(error.localizedDescription)")
                return
            }
            guard let data = data else {
                print("No data found")
                return
            }
            do {
                let response = try JSONDecoder().decode(CharacterResponse.self, from: data)
                DispatchQueue.main.async {
                    self?.characters = response.results
                    self?.tableView.reloadData()
                }
            } catch {
                print("Decoding Error: \(error.localizedDescription)")
            }
        }.resume()
    }
}

// MARK: - CharacterNavigationProtocol

extension ViewController {

    func navigateToCharacterDetails(character: CharacterModel) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        guard let detailVC = storyboard.instantiateViewController(withIdentifier: "CharacterDetailViewController") as? CharacterDetailViewController else {
            print("Detail screen not found")
            return
        }
        detailVC.character = character
        navigationController?.pushViewController(detailVC, animated: true)
    }
}

// MARK: - UITableViewDataSource
extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return characters.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CharacterCell", for: indexPath)
        let character = characters[indexPath.row]
        cell.textLabel?.text = character.name
        cell.detailTextLabel?.text = "\(character.species) - \(character.status)"
        cell.imageView?.image = nil
        if let url = URL(string: character.image) {
            URLSession.shared.dataTask(with: url) { data, _, error in
                if let error = error {
                    print("Image Error: \(error.localizedDescription)")
                    return
                }
                guard let data = data else {
                    return
                }
                DispatchQueue.main.async {
                    cell.imageView?.image = UIImage(data: data)
                    cell.imageView?.layer.cornerRadius = 15
                    cell.imageView?.clipsToBounds = true
                    cell.imageView?.contentMode = .scaleAspectFill
                    cell.setNeedsLayout()
                }
            }.resume()
        }
        return cell
    }
}

// MARK: - UITableViewDelegate

extension ViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let selectedCharacter = characters[indexPath.row]
        navigateToCharacterDetails(character: selectedCharacter)
    }
}

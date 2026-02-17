import UIKit

final class CoffeeListViewController: UIViewController {

    @IBOutlet private weak var tableView: UITableView!


    private let spots: [CoffeeSpot] = [
        CoffeeSpot(name: "Brew Lab", location: "Student Center", hours: "7:00 AM – 6:00 PM", note: "Fast service, great cold brew."),
        CoffeeSpot(name: "Tiger Espresso", location: "Engineering Hall", hours: "8:00 AM – 4:00 PM", note: "Best for a quick pre-class shot."),
        CoffeeSpot(name: "Library Latte", location: "Main Library", hours: "9:00 AM – 9:00 PM", note: "Study-friendly, lots of seating."),
        CoffeeSpot(name: "Corner Café", location: "Dorm Commons", hours: "6:30 AM – 2:00 PM", note: "Breakfast sandwiches + coffee."),
        CoffeeSpot(name: "Roast & Relax", location: "Rec Center", hours: "10:00 AM – 8:00 PM", note: "Smoothies + espresso drinks."),
        CoffeeSpot(name: "Oak Walk Coffee", location: "Campus Green", hours: "7:30 AM – 5:30 PM", note: "Nice outdoor vibe."),
        CoffeeSpot(name: "Skyline Beans", location: "Business Building", hours: "8:00 AM – 3:00 PM", note: "Quiet, great for meetings."),
        CoffeeSpot(name: "Moonlight Mocha", location: "Arts District", hours: "11:00 AM – 10:00 PM", note: "Late hours, specialty drinks."),
        CoffeeSpot(name: "Java Junction", location: "Science Complex", hours: "7:00 AM – 5:00 PM", note: "Strong drip coffee, quick lines."),
        CoffeeSpot(name: "Cocoa & Co.", location: "Downtown Shuttle Stop", hours: "6:00 AM – 1:00 PM", note: "Perfect grab-and-go spot.")
    ]

    private let cellID = "SpotCell"

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Coffee Spots"

        tableView.dataSource = self
        tableView.delegate = self


        tableView.rowHeight = 70
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == "ShowSpotDetail",
              let detailVC = segue.destination as? CoffeeDetailViewController,
              let indexPath = tableView.indexPathForSelectedRow else { return }

        detailVC.spot = spots[indexPath.row]
    }
}

extension CoffeeListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        spots.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: cellID, for: indexPath)

        let spot = spots[indexPath.row]
        var content = cell.defaultContentConfiguration()
        content.text = spot.name
        content.secondaryText = spot.location
        cell.contentConfiguration = content

        cell.accessoryType = .disclosureIndicator
        return cell
    }
}

extension CoffeeListViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        performSegue(withIdentifier: "ShowSpotDetail", sender: self)
    }
}

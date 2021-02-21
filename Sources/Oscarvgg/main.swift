import Foundation
import Publish
import Plot

// This type acts as the configuration for your website.
struct Oscarvgg: Website {
    
    enum SectionID: String, WebsiteSectionID {
        // Add the sections that you want your website to contain here:
        case posts
        case about
    }

    struct ItemMetadata: WebsiteItemMetadata {
        // Add any site-specific metadata that you want to use here.
    }

    // Website Configuration:
    var url = URL(string: "https://oscarvgg.com")!
    var name = "OscarVGG"
    var description = "A blog about iOS, Swift and the developer lifestyle"
    var language: Language { .english }
    var imagePath: Path? { nil }
}

// This will generate your website using the built-in Foundation theme:
try Oscarvgg().publish(withTheme: .oscarvgg)

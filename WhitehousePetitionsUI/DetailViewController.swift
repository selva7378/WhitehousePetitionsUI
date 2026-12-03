//
//  DetailViewController.swift
//  WhitehousePetitionsUI
//
//  Created by Remitbee on 02/12/26.
//

import UIKit
import WebKit

class DetailViewController: UIViewController {
    var webView: WKWebView!
    var detailItem: Petition?

    override func loadView() {
        webView = WKWebView()
        webView.isOpaque = false
        webView.backgroundColor = .systemBackground
        view = webView
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        navigationItem.largeTitleDisplayMode = .never
        title = "Petition"

        guard let detailItem = detailItem else { return }

        let titleHTML = escapingHTML(detailItem.title)
        let formattedCount = NumberFormatter.localizedString(
            from: NSNumber(value: detailItem.signatureCount),
            number: .decimal
        )
        let paragraphsHTML = detailItem.body
            .components(separatedBy: .newlines)
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
            .map { "<p>\(escapingHTML($0))</p>" }
            .joined(separator: "\n")

        let html = """
        <!DOCTYPE html>
        <html>
        <head>
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <style>
            :root {
                color-scheme: light dark;
            }
            body {
                font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text", sans-serif;
                font-size: 17px;
                line-height: 1.6;
                margin: 0;
                padding: 20px 20px 40px;
                color: #1c1c1e;
                background-color: transparent;
            }
            h1 {
                font-size: 24px;
                line-height: 1.25;
                font-weight: 700;
                margin: 0 0 14px;
            }
            .meta {
                display: inline-block;
                font-size: 14px;
                font-weight: 600;
                color: #0a84ff;
                background-color: rgba(10, 132, 255, 0.12);
                padding: 6px 12px;
                border-radius: 999px;
                margin-bottom: 18px;
            }
            hr {
                border: none;
                border-top: 1px solid rgba(128, 128, 128, 0.25);
                margin: 0 0 18px;
            }
            p {
                margin: 0 0 14px;
            }
            @media (prefers-color-scheme: dark) {
                body {
                    color: #f2f2f7;
                }
            }
        </style>
        </head>
        <body>
            <h1>\(titleHTML)</h1>
            <div class="meta">\(formattedCount) signatures</div>
            <hr>
            \(paragraphsHTML)
        </body>
        </html>
        """

        webView.loadHTMLString(html, baseURL: nil)
    }

    private func escapingHTML(_ text: String) -> String {
        text
            .replacingOccurrences(of: "&", with: "&amp;")
            .replacingOccurrences(of: "<", with: "&lt;")
            .replacingOccurrences(of: ">", with: "&gt;")
            .replacingOccurrences(of: "\"", with: "&quot;")
            .replacingOccurrences(of: "'", with: "&#39;")
    }
}

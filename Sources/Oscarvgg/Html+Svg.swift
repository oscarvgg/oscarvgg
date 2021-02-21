//
//  File.swift
//  
//
//  Created by Oscar Gonzalez on 21/02/21.
//

import Foundation
import Plot

public extension HTML {
    
    enum SvgContext: HTMLStylableContext {}
    
}

public extension Node where Context == HTML.BodyContext {
    /// Add a `<svg>` HTML element within the current context.
    /// - parameter nodes: The element's attributes and child elements.
    static func svg(_ nodes: Node<HTML.SvgContext>...) -> Node {
        .element(named: "svg", nodes: nodes)
    }
}

public extension Node where Context == HTML.AnchorContext {
    /// Add a `<svg>` HTML element within the current context.
    /// - parameter nodes: The element's attributes and child elements.
    static func svg(_ nodes: Node<HTML.SvgContext>...) -> Node {
        .element(named: "svg", nodes: nodes)
    }
}

public extension Node where Context == HTML.SvgContext {
    /// Add an `<use>` HTML element within the current context.
    static func use(_ attributes: Attribute<HTML.LinkContext>...) -> Node {
        .selfClosedElement(named: "use", attributes: attributes)
    }
}

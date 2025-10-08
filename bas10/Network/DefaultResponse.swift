import Foundation

protocol DefaultResponseProtocol {
    associatedtype DataType: Codable
    var data: DataType { get }
}

struct DefaultResponse<T: Codable>: DefaultResponseProtocol, Codable {
    let data: T
}

struct DefaultResponseWithToken<T: Codable>: DefaultResponseProtocol, Codable {
    let data: T
    let token: String
}

struct DefaultResponseWithColor<T: Codable>: DefaultResponseProtocol, Codable {
    let data: T
    let color: String
}

extension DefaultResponse: Sequence where T: Collection {
    typealias Element = T.Element
    typealias Iterator = T.Iterator
    
    func makeIterator() -> T.Iterator {
        data.makeIterator()
    }
}

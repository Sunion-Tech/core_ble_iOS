//
//  CredentialStructModel.swift
//  SunionBluetoothTool
//
//  Created by Sunion User 2 on 2024/1/29.
//

import Foundation



public class CredentialStructModel: NSObject {

    public enum CredentialTypeEnum: UInt8 {
        case programmingPIN = 0x00
        case pin = 0x01
        case rfid = 0x02
        case fingerprint = 0x03
        case fingerVein = 0x04
        case face = 0x05
        // 0x06～0x08：新版 Matter SDK 新增的 Aliro credential；unknownEnumValue 由原本的 0x06 改為 0x09
        case aliroCredentialIssuerKey = 0x06
        case aliroEvictableEndpointKey = 0x07
        case aliroNonEvictableEndpointKey = 0x08
        case unknownEnumValue = 0x09

        /// 把回應裡的 type byte 解成 enum。缺 byte 或協定未定義的值一律回 `.unknownEnumValue`。
        /// 所有 credential 回應模型都走這裡，enum 改值時只需改上面的 case。
        static func from(_ byte: UInt8?) -> CredentialTypeEnum {
            guard let byte = byte else { return .unknownEnumValue }
            return CredentialTypeEnum(rawValue: byte) ?? .unknownEnumValue
        }

        public var description: String {
            switch self {
            case .programmingPIN:
                return "Programming PIN"
            case .pin:
                return "PIN"
            case .rfid:
                return "RFID"
            case .fingerprint:
                return "Fingerprint"
            case .fingerVein:
                return "Finger Vein"
            case .face:
                return "Face"
            case .aliroCredentialIssuerKey:
                return "Aliro Credential Issuer Key"
            case .aliroEvictableEndpointKey:
                return "Aliro Evictable Endpoint Key"
            case .aliroNonEvictableEndpointKey:
                return "Aliro Non-Evictable Endpoint Key"
            case .unknownEnumValue:
                return "Unknown"
            }
        }
    }
    
    private var response:[UInt8]

    init(response:[UInt8]) {
        self.response = response
    }
    
    var command:[UInt8] {
        self.getCommand()
    }
    
    public var type: CredentialTypeEnum {
        self.getCredentialTypeEnum()
    }
    
    public var index: Int? {
        self.getIndex()
    }
    

    private func getCredentialTypeEnum() -> CredentialTypeEnum {
        CredentialTypeEnum.from(response[safe: 0])
    }
    
    private func getIndex() -> Int? {
        guard let firstByte = response[safe: 1],
                let secondByte = response[safe: 2] else {
              return nil
          }
        
        let data = Data([firstByte, secondByte])
        let uint32 = data.leUInt32
        let intValue = Int32(bitPattern: UInt32(uint32))
        return Int(intValue)
    }
    
    private func getCommand()-> [UInt8] {
        var byteArray:[UInt8] = []
        byteArray.append(self.type.rawValue)
 
        
        // index
        if let index = self.index {
            let index1 = Int32(index)
            withUnsafeBytes(of: index1) { bytes in
           
                for byte in bytes {
                    let stringHex = String(format: "%02x", byte)
                    let uint8 = UInt8(stringHex, radix: 16) ?? 0x00
                  
                    byteArray.append(uint8)
                }
            }
            // index has 4 byte command just need 2 byte
            // remove last two byte
            byteArray.removeLast(2)
            
        }
  
        
        return byteArray
    }
    
}

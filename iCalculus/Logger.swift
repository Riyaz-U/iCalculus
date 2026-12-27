//
//  Logger.swift
//  iCalculus
//
//  Created by Riyazuddin on 31/12/26.
//
import OSLog

struct MyLogger{
    let logger = Logger(subsystem: "com.wiseowl.iCalculus", category: "Debugging")
    func debug(message: String){
        logger.debug("\(message)")
    }
}

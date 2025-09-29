//
//  HTTPNetworkManager.h
//  Expense
//
//  Created by Natwar Anil on 29/09/25.
//

#ifndef HTTPNetworkManager_h
#define HTTPNetworkManager_h


#endif /* HTTPNetworkManager_h */

#import <Foundation/Foundation.h>

typedef void (^HTTPCompletionHandler)(NSData * _Nullable data,
                                      NSError * _Nullable error,
                                      NSInteger statusCode);

typedef void (^DownloadCompletionHandler)(NSURL * _Nullable fileURL,
                                          NSError * _Nullable error);

@interface HTTPNetworkManager : NSObject

- (void)requestWithURL:(NSString *)urlString
                method:(NSString *)method
            parameters:(NSDictionary * _Nullable)parameters
              encoding:(NSString * _Nullable)encoding 
               headers:(NSDictionary * _Nullable)headers
            completion:(HTTPCompletionHandler)completion;

- (void)downloadFileFromURL:(NSString *)urlString
                 completion:(DownloadCompletionHandler)completion;

@end

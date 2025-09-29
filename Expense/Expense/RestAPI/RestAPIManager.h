//
//  RestAPIManager.h
//  Expense
//
//  Created by Natwar Anil on 29/09/25.
//

#ifndef RestAPIManager_h
#define RestAPIManager_h


#endif /* RestAPIManager_h */

#import <Foundation/Foundation.h>
#import "HTTPNetworkManager.h"

typedef void (^RestAPICompletion)(id _Nullable responseObject, NSError * _Nullable error);

@interface RestAPIManager : NSObject

@property (nonatomic, copy) NSString *path;
@property (nonatomic, copy) NSString *authData;
@property (nonatomic, copy) NSString *method;      // "GET", "POST"...
@property (nonatomic, strong) NSDictionary *parameters;
@property (nonatomic, copy) NSString *requestEncoding; // "url" or "json"

- (instancetype)init;

- (void)performRequestWithCompletion:(RestAPICompletion)completion;
- (void)downloadFileWithURL:(NSString *)urlString
                 completion:(DownloadCompletionHandler)completion;

@end

//
//  RestAPIManager.m
//  Expense
//
//  Created by Natwar Anil on 29/09/25.
//

#import <Foundation/Foundation.h>

#import "RestAPIManager.h"

static NSString * const BaseURL = @"https://www.jsonkeeper.com/b/DYZJF";

@implementation RestAPIManager {
    HTTPNetworkManager *_httpNetworkManager;
}

- (instancetype)init {
    if (self = [super init]) {
        _httpNetworkManager = [[HTTPNetworkManager alloc] init];
        _method = @"GET";
        _parameters = @{};
        _requestEncoding = @"url";
        _authData = @"";
        _path = @"";
    }
    return self;
}

- (void)performRequestWithCompletion:(RestAPICompletion)completion {
    NSString *urlString = [NSString stringWithFormat:@"%@%@", BaseURL, self.path ?: @""];
    NSDictionary *headers = [self headerFields];
    
    [_httpNetworkManager requestWithURL:urlString
                                 method:self.method
                             parameters:self.parameters
                               encoding:self.requestEncoding
                                headers:headers
                             completion:^(NSData * _Nullable data, NSError * _Nullable error, NSInteger statusCode) {
        if (error) {
            if (completion) completion(nil, error);
            return;
        }
        
        if (statusCode >= 200 && statusCode < 300) {
            NSError *jsonError = nil;
            id responseObject = [NSJSONSerialization JSONObjectWithData:data options:0 error:&jsonError];
            if (completion) {
                completion(responseObject, jsonError);
            }
        } else {
            NSError *serverError = [self customErrorFromData:data];
            if (completion) {
                completion(nil, serverError);
            }
        }
    }];
}

- (void)downloadFileWithURL:(NSString *)urlString
                 completion:(DownloadCompletionHandler)completion {
    [_httpNetworkManager downloadFileFromURL:urlString completion:completion];
}

#pragma mark - Helpers

- (NSDictionary *)headerFields {
    NSString *apiKey = [[[NSBundle mainBundle] infoDictionary] objectForKey:@"kWebserviceAPI"];
    
    return @{
        @"Content-Type": @"application/json",
        @"x-api-key": apiKey ?: @"",
        @"Authorization": self.authData.length > 0 ? [NSString stringWithFormat:@"Bearer %@", self.authData] : @""
    };
}

- (NSError *)customErrorFromData:(NSData *)data {
    if (!data) {
        return [NSError errorWithDomain:@"RestAPIErrorDomain"
                                   code:1001
                               userInfo:@{NSLocalizedDescriptionKey: @"Unknown error"}];
    }
    
    NSError *jsonError = nil;
    id json = [NSJSONSerialization JSONObjectWithData:data options:0 error:&jsonError];
    if ([json isKindOfClass:[NSDictionary class]]) {
        NSString *message = json[@"message"] ?: json[@"Message"];
        if (message) {
            return [NSError errorWithDomain:@"RestAPIErrorDomain"
                                       code:1002
                                   userInfo:@{NSLocalizedDescriptionKey: message}];
        }
    }
    
    return [NSError errorWithDomain:@"RestAPIErrorDomain"
                               code:1003
                           userInfo:@{NSLocalizedDescriptionKey: @"Unknown server error"}];
}

@end

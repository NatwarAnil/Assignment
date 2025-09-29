//
//  HTTPNetworkManager.m
//  Expense
//
//  Created by Natwar Anil on 29/09/25.
//

#import <Foundation/Foundation.h>

#import "HTTPNetworkManager.h"

@implementation HTTPNetworkManager

- (void)requestWithURL:(NSString *)urlString
                method:(NSString *)method
            parameters:(NSDictionary *)parameters
              encoding:(NSString *)encoding
               headers:(NSDictionary *)headers
            completion:(HTTPCompletionHandler)completion {
    
    NSURL *url = [NSURL URLWithString:urlString];
    if (!url) {
        if (completion) {
            NSError *error = [NSError errorWithDomain:@"InvalidURL"
                                                 code:1000
                                             userInfo:nil];
            completion(nil, error, 400);
        }
        return;
    }
    
    NSURL *finalURL = url;
    if ([encoding isEqualToString:@"url"] && parameters) {
        NSURLComponents *components = [NSURLComponents componentsWithURL:url resolvingAgainstBaseURL:NO];
        NSMutableArray *queryItems = [NSMutableArray array];
        for (NSString *key in parameters) {
            NSString *value = [parameters[key] description];
            [queryItems addObject:[NSURLQueryItem queryItemWithName:key value:value]];
        }
        components.queryItems = queryItems;
        finalURL = components.URL;
    }
    
    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:finalURL];
    request.HTTPMethod = method;
    request.allHTTPHeaderFields = headers;
    
    if ([encoding isEqualToString:@"json"] && parameters) {
        NSError *jsonError = nil;
        NSData *jsonData = [NSJSONSerialization dataWithJSONObject:parameters options:0 error:&jsonError];
        if (!jsonError) {
            request.HTTPBody = jsonData;
        }
    }
    
    NSURLSessionDataTask *task = [[NSURLSession sharedSession]
                                  dataTaskWithRequest:request
                                  completionHandler:^(NSData * _Nullable data,
                                                      NSURLResponse * _Nullable response,
                                                      NSError * _Nullable error) {
        NSInteger statusCode = 0;
        if ([response isKindOfClass:[NSHTTPURLResponse class]]) {
            statusCode = [(NSHTTPURLResponse *)response statusCode];
        }
        if (completion) {
            completion(data, error, statusCode);
        }
    }];
    
    [task resume];
}

- (void)downloadFileFromURL:(NSString *)urlString
                 completion:(DownloadCompletionHandler)completion {
    NSURL *url = [NSURL URLWithString:urlString];
    if (!url) {
        return;
    }
    
    NSURLSessionDownloadTask *task = [[NSURLSession sharedSession]
                                      downloadTaskWithURL:url
                                      completionHandler:^(NSURL * _Nullable location,
                                                          NSURLResponse * _Nullable response,
                                                          NSError * _Nullable error) {
        if (completion) {
            completion(location, error);
        }
    }];
    
    [task resume];
}

@end

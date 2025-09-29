//
//  ExpenseDataModel.m
//  Expense
//
//  Created by Natwar Anil on 29/09/25.
//

#import <Foundation/Foundation.h>
#import "ExpenseDataModel.h"

@implementation ExpenseDataModel

- (instancetype)initWithDictionary:(NSDictionary *)dict {
    if (self = [super init]) {
        _expenseId = [dict[@"id"] copy];
        _title = [dict[@"title"] copy];
        _amount = [dict[@"amount"] doubleValue];
        
        NSString *dateString = dict[@"date"];
        if (dateString) {
            NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
            formatter.dateFormat = @"yyyy-MM-dd'T'HH:mm:ssZ";
            _date = [formatter dateFromString:dateString];
        }
    }
    return self;
}

@end



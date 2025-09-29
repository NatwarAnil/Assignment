//
//  ExpenseDataAPI.m
//  Expense
//
//  Created by Natwar Anil on 29/09/25.
//

#import <Foundation/Foundation.h>
#import "ExpenseDataAPI.h"
#import "ExpenseDataModel.h"

@implementation ExpenseDataAPI

-(instancetype)init {
    if (self = [super init]) {
        self.path = @"";
        self.method = @"GET";
    }
    
    return self;
}

- (void)fetchExpensesWithCompletion:(ExpenseCompletion)completion {
    
    [self performRequestWithCompletion:^(id  _Nullable responseObject, NSError * _Nullable error) {
        if (error) {
            if (completion) completion(nil, error);
            return;
        }
        
        NSMutableArray<ExpenseDataModel *> *result = [NSMutableArray array];
        if ([responseObject isKindOfClass:[NSArray class]]) {
            for (NSDictionary *dict in (NSArray *)responseObject) {
                ExpenseDataModel *model = [[ExpenseDataModel alloc] initWithDictionary:dict];
                [result addObject:model];
            }
        }
        
        if (completion) {
            completion([result copy], nil);
        }
    }];
}

@end

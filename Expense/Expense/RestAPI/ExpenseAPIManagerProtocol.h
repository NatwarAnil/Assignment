//
//  ExpenseAPIManagerProtocol.h
//  Expense
//
//  Created by Natwar Anil on 29/09/25.
//


#import <Foundation/Foundation.h>
@class ExpenseDataModel;

typedef void (^ExpenseCompletion)(NSArray<ExpenseDataModel *> * _Nullable expenses,
                                  NSError * _Nullable error);

@protocol ExpenseAPIManagerProtocol <NSObject>

- (void)fetchExpensesWithCompletion:(ExpenseCompletion)completion;

@end

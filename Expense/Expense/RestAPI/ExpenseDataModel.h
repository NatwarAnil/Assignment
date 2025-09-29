//
//  ExpenseDataModel.h
//  Expense
//
//  Created by Natwar Anil on 29/09/25.
//

#import <Foundation/Foundation.h>

@interface ExpenseDataModel : NSObject

@property (nonatomic, copy) NSString *expenseId;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, assign) double amount;
@property (nonatomic, strong) NSDate *date;

- (instancetype)initWithDictionary:(NSDictionary *)dict;

@end



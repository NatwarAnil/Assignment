//
//  ExpenseDataAPI.h
//  Expense
//
//  Created by Natwar Anil on 29/09/25.
//

#ifndef ExpenseDataAPI_h
#define ExpenseDataAPI_h


#endif /* ExpenseDataAPI_h */

// ExpenseDataAPI.h
#import <Foundation/Foundation.h>
#import "ExpenseAPIManagerProtocol.h"
#import "RestAPIManager.h"

@interface ExpenseDataAPI : RestAPIManager <ExpenseAPIManagerProtocol>
@end

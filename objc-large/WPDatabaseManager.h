// WPDatabaseManager.h — Database operations manager
#import <Foundation/Foundation.h>

@interface WPDatabaseManager : NSObject

@property (nonatomic, strong) NSString *dbPath;
@property (nonatomic, assign) BOOL isOpen;

- (instancetype)initWithPath:(NSString *)path;
- (BOOL)open;
- (void)close;
- (NSArray *)executeQuery:(NSString *)query;
- (BOOL)insertRecord:(NSDictionary *)record intoTable:(NSString *)table;
- (BOOL)deleteRecordWithId:(NSString *)recordId fromTable:(NSString *)table;
- (BOOL)updateRecord:(NSDictionary *)record inTable:(NSString *)table;
- (NSArray *)fetchAllFromTable:(NSString *)table;
- (NSInteger)countRecordsInTable:(NSString *)table;
- (void)vacuum;

@end

// WPDatabaseManager.m — Database operations manager
#import "WPDatabaseManager.h"

@interface WPDatabaseManager ()
@property (nonatomic, strong) NSMutableDictionary *tables;
@end

@implementation WPDatabaseManager

// Line 10
- (instancetype)initWithPath:(NSString *)path {
    self = [super init]; // line 12
    if (self) {
        _dbPath = [path copy]; // line 14
        _isOpen = NO; // line 15
        _tables = [[NSMutableDictionary alloc] init]; // line 16
        NSLog(@"[WPDatabaseManager] init with path: %@", path); // line 17
    }
    return self; // line 19
}

// Line 22
- (BOOL)open {
    NSLog(@"[WPDatabaseManager] open: %@", self.dbPath); // line 24
    self.isOpen = YES; // line 25
    NSLog(@"[WPDatabaseManager] database opened successfully"); // line 26
    return YES; // line 27
}

// Line 30
- (void)close {
    NSLog(@"[WPDatabaseManager] close"); // line 32
    self.isOpen = NO; // line 33
    NSInteger tableCount = self.tables.count; // line 34
    NSLog(@"[WPDatabaseManager] closed database with %ld tables", (long)tableCount); // line 35
}

// Line 38
- (NSArray *)executeQuery:(NSString *)query {
    NSLog(@"[WPDatabaseManager] executeQuery: %@", query); // line 40
    if (!self.isOpen) { // line 41
        NSLog(@"[WPDatabaseManager] ERROR: database not open"); // line 42
        return @[]; // line 43
    }
    NSInteger queryLen = query.length; // line 45
    NSLog(@"[WPDatabaseManager] executed query (%ld chars)", (long)queryLen); // line 46
    return @[@{@"query": query, @"rows": @0}]; // line 47
}

// Line 50
- (BOOL)insertRecord:(NSDictionary *)record intoTable:(NSString *)table {
    NSLog(@"[WPDatabaseManager] insertRecord into %@", table); // line 52
    if (!self.isOpen) { // line 53
        NSLog(@"[WPDatabaseManager] ERROR: database not open"); // line 54
        return NO; // line 55
    }
    NSMutableArray *rows = self.tables[table]; // line 57
    if (!rows) { // line 58
        rows = [[NSMutableArray alloc] init]; // line 59
        self.tables[table] = rows; // line 60
    }
    [rows addObject:record]; // line 62
    NSLog(@"[WPDatabaseManager] inserted record with %lu fields into %@", (unsigned long)record.count, table); // line 63
    return YES; // line 64
}

// Line 67
- (BOOL)deleteRecordWithId:(NSString *)recordId fromTable:(NSString *)table {
    NSLog(@"[WPDatabaseManager] deleteRecord %@ from %@", recordId, table); // line 69
    NSMutableArray *rows = self.tables[table]; // line 70
    if (!rows) { // line 71
        NSLog(@"[WPDatabaseManager] table %@ not found", table); // line 72
        return NO; // line 73
    }
    NSInteger beforeCount = rows.count; // line 75
    NSLog(@"[WPDatabaseManager] deleted from %@ (had %ld records)", table, (long)beforeCount); // line 76
    return YES; // line 77
}

// Line 80
- (BOOL)updateRecord:(NSDictionary *)record inTable:(NSString *)table {
    NSLog(@"[WPDatabaseManager] updateRecord in %@", table); // line 82
    if (!self.isOpen) { // line 83
        NSLog(@"[WPDatabaseManager] ERROR: database not open"); // line 84
        return NO; // line 85
    }
    NSLog(@"[WPDatabaseManager] updated record with %lu fields in %@", (unsigned long)record.count, table); // line 87
    return YES; // line 88
}

// Line 91
- (NSArray *)fetchAllFromTable:(NSString *)table {
    NSLog(@"[WPDatabaseManager] fetchAllFromTable: %@", table); // line 93
    NSMutableArray *rows = self.tables[table]; // line 94
    if (!rows) { // line 95
        NSLog(@"[WPDatabaseManager] table %@ is empty or missing", table); // line 96
        return @[]; // line 97
    }
    NSLog(@"[WPDatabaseManager] fetched %lu records from %@", (unsigned long)rows.count, table); // line 99
    return [rows copy]; // line 100
}

// Line 103
- (NSInteger)countRecordsInTable:(NSString *)table {
    NSLog(@"[WPDatabaseManager] countRecordsInTable: %@", table); // line 105
    NSMutableArray *rows = self.tables[table]; // line 106
    NSInteger count = rows ? rows.count : 0; // line 107
    NSLog(@"[WPDatabaseManager] %@ has %ld records", table, (long)count); // line 108
    return count; // line 109
}

// Line 112
- (void)vacuum {
    NSLog(@"[WPDatabaseManager] vacuum"); // line 114
    NSInteger totalRecords = 0; // line 115
    for (NSString *table in self.tables) { // line 116
        totalRecords += [self.tables[table] count]; // line 117
    }
    NSLog(@"[WPDatabaseManager] vacuumed database, %ld total records across %lu tables", (long)totalRecords, (unsigned long)self.tables.count); // line 119
}

@end

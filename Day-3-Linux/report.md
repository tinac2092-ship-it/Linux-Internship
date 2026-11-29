# Day 3 Log Analysis Report

## File analysed
`app.log` (a mock application log)

## Commands used
| Command | Purpose |
|---|---|
| `wc -l app.log` | Count total lines |
| `grep -c "INFO" app.log` | Count INFO lines |
| `grep -c "WARNING" app.log` | Count WARNING lines |
| `grep -c "ERROR" app.log` | Count ERROR lines |
| `grep "ERROR" app.log \| sort \| uniq -c \| sort -nr` | Count repeated errors |

## Findings
| Log type | Count |
|---|---|
| INFO | 4 |
| WARNING | 1 |
| ERROR | 3 |
| **Total** | **8** |

### Errors
- Database connection failed: 2 times
- Payment timeout: 1 time

### Warning
- Disk space low: 1 time

## Conclusion
"Database connection failed" is the most frequent error, so the database connection should be checked first. The low disk space warning should also be checked.

## What I learned
I learned how to search a log file with `grep`, count matching lines, and use pipes with `sort` and `uniq -c` to find repeated errors.

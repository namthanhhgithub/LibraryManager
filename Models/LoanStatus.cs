namespace LibraryManager.Models
{
    public enum LoanStatus
    {
        Borrowed,  // Đang mượn
        Returned,  // Đã trả
        Overdue    // Quá hạn (chưa trả)
    }
}
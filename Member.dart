import 'dart:io' ;
import 'Book.dart' ;

class Member
{
  String id ;
  String name ;
  List<Book> borrowedBooks= [] ;


  Member(this.id , this.name) ;

  void borrow(Book book)
  {
    for(var b in borrowedBooks)
      {
        if(b.id == book.id )
          {
            print("sorry , this book is borrowed") ;
            return ;
          }
      }
    print("book is avilable") ;
    borrowedBooks.add(book) ;

  }

  void returnBook(Book book)
  {
    for(var b in borrowedBooks)
      {
        if(b.id == book.id)
          {
            borrowedBooks.remove(b) ;
            print("returned done") ;
          }
      }
  }
  void printmemberdetails()
  {
    print("mname : $name") ;
    print("mid : $id") ;
  }
  void printMbooklist()
  {
    for(var n in borrowedBooks)
      {
        n.printdetails();
      }
    print("---------------------------------") ;
  }
}
import 'dart:io' ;

class Book
{
  String id ;
  String title ;
  String author ;
 late bool isBorrowed = false ;

  Book(this.id ,this.title , this.author ) ;

  void borrowBook()
  {
    isBorrowed = true ;
  }
  void returnBook()
  {
    isBorrowed = false ;
  }
  void printdetails()
  {
    print("title is : $title") ;
    print("id is : $id") ;
    print("author is $author") ;
    print("borrowed state : $isBorrowed") ;
  }

}
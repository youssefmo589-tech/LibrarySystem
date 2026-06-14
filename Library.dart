import'dart:io' ;
import'Book.dart' ;
import'Member.dart' ;


class Library
{
  late List<Book> books = [] ;
  late List<Member> members = [] ;

  Library() ;

  void showsystem()
  {
    while(true)
      {
        print("choose an operation : ") ;
        print("1 - addbook") ;
        print("2 - addmember") ;
        print("3 - borrow book") ;
        print("4 - return book") ;
        print("5 - show all books") ;
        print("6 - show all members") ;
        print("7 - exit") ;

        int choice = int.parse(stdin.readLineSync()!) ;

        switch(choice)
        {
          case 1 :
            print("enter book title") ;
            String title = stdin.readLineSync()! ;
            print("enter book id") ;
            String id = stdin.readLineSync()! ;
            print("enter book author") ;
            String author = stdin.readLineSync()! ;
            Book b = Book(id , title , author) ;
            addbook(b);
            break ;
          case 2:
            print("enterv member name : ");
            String name = stdin.readLineSync()! ;
            print("enter id : ") ;
            String id = stdin.readLineSync()! ;
            Member m  = Member(id , name) ;
            addmember(m) ;
            break ;
          case 3:
            print("enter memberid : ") ;
            String mid = stdin.readLineSync()!;
            print("enter bookid : ") ;
            String bid = stdin.readLineSync()! ;
            borrowBook(mid, bid) ;
            break ;
          case 4 :
            print("enter memberid : ") ;
            String mid = stdin.readLineSync()!;
            print("enter bookid : ") ;
            String bid = stdin.readLineSync()! ;
            returnbook(mid, bid) ;
            break ;
          case 5:
            for(var n in books)
              {
                n.printdetails() ;
              }
            break ;
          case 6 :
            for(var n in members)
            {
              n.printmemberdetails() ;
            }
            break ;
          case 7 :
            return ;
            break ;


        }

      }

  }


  void addbook(Book book)
  {
    for(var n in books)
      {
        if (n.id == book.id)
          {
            print("this book id is not avilable") ;
            return ;
          }
      }
    books.add(book) ;
    print("added book done" ) ;
  }
  void addmember(Member member)
  {
    for(var n in members)
      {
        if(n.id == member.id)
          {
            print("this member id is not avilable") ;
            return ;
          }
      }
    members.add(member) ;
    print("added member done" ) ;
  }

  Book ? findbookbyid(String id)
  {
    for(var b in books)
      {
        if(b.id == id)
          {

            return b ;
          }
      }
    print("not founded book") ;


  }
  Member ? findmemberbyid(String id)
  {
    for(var m in members)
      {
        if(m.id  == id)
          {
            return m ;
          }
      }
    print("not founded member") ;
    return null ;

  }

  void borrowBook(String memberid , String bookid)
  {
  bool flag = false ;
       Book ? b  = findbookbyid(bookid) ;
       if(b != null)
         {
           if(b.isBorrowed)
             {
               print("sorry book is borrowed") ;
               return;
             }
          flag = true ;

         }


       Member ? m =  findmemberbyid(memberid) ;
       if(m != null && b != null)
         {
           if(m.borrowedBooks.contains(b))
             {
               print("sorry this member has a book") ;
               flag = false ;
               return ;
             }
           m.borrowedBooks.add(b) ;
           flag = true ;
         }

       if(flag)
         {
           if(b!= null)
             {
               b.borrowBook() ;
             }

           print("process done");
         }

  }
  void returnbook(String memberid , String bookid)
  {

     Book ? b = findbookbyid(bookid) ;
     if(b!= null)
       {
         if(b.isBorrowed)
         {
           b.returnBook() ;
           Member? m = findmemberbyid(memberid) ;
           if(m!= null)
             {
               print("book returned.") ;
               m.borrowedBooks.remove(b) ;
             }
         }
       }



  }


}

void main()
{
  Library l =Library() ;
  l.showsystem() ;
}
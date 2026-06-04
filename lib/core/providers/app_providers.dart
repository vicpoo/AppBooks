// lib/core/providers/app_providers.dart

import 'package:nested/nested.dart';
import 'package:provider/provider.dart';
import '../services/http_service.dart';
import '../services/token_service.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/register_usecase.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/books/data/datasources/book_remote_datasource.dart';
import '../../features/books/data/repositories/book_repository_impl.dart';
import '../../features/books/domain/usecases/create_book_usecase.dart';
import '../../features/books/domain/usecases/delete_book_usecase.dart';
import '../../features/books/domain/usecases/get_books_usecase.dart';
import '../../features/books/domain/usecases/get_my_books_usecase.dart';
import '../../features/books/domain/usecases/update_book_usecase.dart';
import '../../features/books/presentation/providers/book_provider.dart';

class AppProviders {
  static final List<SingleChildWidget> providers = [
    // Services
    Provider<TokenService>(create: (_) => TokenService()),

    Provider<HttpService>(
      create: (ctx) => HttpService(ctx.read<TokenService>()),
    ),

    // Auth datasource y repository
    ProxyProvider<HttpService, AuthRemoteDatasource>(
      update: (_, httpService, __) => AuthRemoteDatasource(httpService),
    ),
    ProxyProvider2<AuthRemoteDatasource, TokenService, AuthRepositoryImpl>(
      update: (_, remoteDS, tokenService, __) =>
          AuthRepositoryImpl(remoteDS, tokenService),
    ),
    ProxyProvider<AuthRepositoryImpl, LoginUseCase>(
      update: (_, repo, __) => LoginUseCase(repo),
    ),
    ProxyProvider<AuthRepositoryImpl, RegisterUseCase>(
      update: (_, repo, __) => RegisterUseCase(repo),
    ),

    ChangeNotifierProxyProvider2<LoginUseCase, RegisterUseCase, AuthProvider>(
      create: (ctx) => AuthProvider(
        ctx.read<LoginUseCase>(),
        ctx.read<RegisterUseCase>(),
      ),
      update: (_, loginUC, registerUC, previous) =>
      previous ?? AuthProvider(loginUC, registerUC),
    ),

    // Books datasource y repository
    ProxyProvider<HttpService, BookRemoteDatasource>(
      update: (_, httpService, __) => BookRemoteDatasource(httpService),
    ),
    ProxyProvider<BookRemoteDatasource, BookRepositoryImpl>(
      update: (_, remoteDS, __) => BookRepositoryImpl(remoteDS),
    ),
    ProxyProvider<BookRepositoryImpl, GetBooksUseCase>(
      update: (_, repo, __) => GetBooksUseCase(repo),
    ),
    ProxyProvider<BookRepositoryImpl, GetMyBooksUseCase>(
      update: (_, repo, __) => GetMyBooksUseCase(repo),
    ),
    ProxyProvider<BookRepositoryImpl, CreateBookUseCase>(
      update: (_, repo, __) => CreateBookUseCase(repo),
    ),
    ProxyProvider<BookRepositoryImpl, DeleteBookUseCase>(
      update: (_, repo, __) => DeleteBookUseCase(repo),
    ),
    // NUEVO: UpdateBookUseCase
    ProxyProvider<BookRepositoryImpl, UpdateBookUseCase>(
      update: (_, repo, __) => UpdateBookUseCase(repo),
    ),

    // BookProvider con 5 dependencias
    ChangeNotifierProxyProvider5<GetBooksUseCase, GetMyBooksUseCase,
        CreateBookUseCase, DeleteBookUseCase, UpdateBookUseCase, BookProvider>(
      create: (ctx) => BookProvider(
        getBooksUseCase: ctx.read<GetBooksUseCase>(),
        getMyBooksUseCase: ctx.read<GetMyBooksUseCase>(),
        createBookUseCase: ctx.read<CreateBookUseCase>(),
        deleteBookUseCase: ctx.read<DeleteBookUseCase>(),
        updateBookUseCase: ctx.read<UpdateBookUseCase>(),
      ),
      update: (_, getBooks, getMyBooks, createBook, deleteBook, updateBook, previous) =>
      previous ??
          BookProvider(
            getBooksUseCase: getBooks,
            getMyBooksUseCase: getMyBooks,
            createBookUseCase: createBook,
            deleteBookUseCase: deleteBook,
            updateBookUseCase: updateBook,
          ),
    ),
  ];
}
1. Собираем docker образ - песочницу для агента pi
```bash
$ make build
```
2. Устанавливаем агента pi
```bash
$ make install
```
3. Запускаем агента в sandbox, видит все содержимое sandbox
```bash
$ make pi
```
4. Запускаем агента в sandbox/test, видит только содержимое sandbox/test
```bash
$ make pi dir=test
```




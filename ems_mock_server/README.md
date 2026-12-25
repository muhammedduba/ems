# EMS mock API

A stand-in for the EMS .NET API (`Ems Server/Ems`), so the dashboard can run
and be tried while the real server is down. It answers the same routes under
`/api/` that the dashboard calls, in the same JSON shapes its models read,
with in-memory demo data: 5 cities, 6 buildings, 72 apartments, 35 meters,
alerts, readings, users, roles and reports. Charts are worked out from the
clock, so they always end at "now". Nothing is saved to disk: a restart
brings the demo data back.

## Run

```
cd ems_mock_server
dart pub get
dart run bin/server.dart --port 5080
```

Then open the dashboard, press **+** on the sign-in page, enter
`http://localhost:5080` and sign in.

To serve the built dashboard from the same address:

```
dart run bin/server.dart --port 5080 --web ../hexabitz-ems/hexabitz-ems_mqttwithapi-d3daaf965e7f/build/web
```

and open `http://localhost:5080/`.

## Demo sign-ins

| user | password | role |
|---|---|---|
| admin | Admin@2026 | Admin |
| operator | Operator@2026 | Operator |
| rami.k | Owner@2026 | Owner |
| sara.n | Rental@2026 | Rental |

## Tests

- `dart test` here checks login, tokens, lists, save, delete, charts and CORS.
- `flutter test test/server` in the dashboard runs the dashboard's own
  request code against this server over real HTTP.
- `flutter test test/live --update-goldens` in the dashboard renders every
  page against this server into `test/live/goldens/`.

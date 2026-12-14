#!/usr/bin/env bash
# checked-upload.sh — загрузка с проверкой контрольной суммы на приёме
SUM="${SUM:-9983ac195c37fb6505f71028c07601fdcfacefc38041365c4fff30cd630f02ca}"

curl -u admin \
  -H "X-Checksum-Sha256:$SUM" \
  -T myapp-1.0.1.tar.gz \
  -w "\nHTTP-код: %{http_code}\n" \
  http://localhost:8081/artifactory/myapp-local/myapp/1.0.1-checked/myapp-1.0.1.tar.gz

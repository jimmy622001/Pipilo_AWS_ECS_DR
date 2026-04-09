import json
import os
import time
from typing import Any, Dict

import boto3
import urllib3

route53 = boto3.client("route53")
http = urllib3.PoolManager()


def _check_endpoint(url: str, timeout_seconds: int = 10) -> Dict[str, Any]:
    response = http.request("GET", url, timeout=timeout_seconds)
    body = response.data.decode("utf-8", errors="ignore")
    return {
        "status_code": response.status,
        "body_preview": body[:500],
        "ok": 200 <= response.status < 300,
    }


def _wait(seconds: int) -> None:
    time.sleep(seconds)


def lambda_handler(event, context):
    primary_url = os.environ["PRIMARY_URL"]
    dr_url = os.environ["DR_URL"]
    health_check_path = os.environ.get("HEALTH_CHECK_PATH", "/")
    health_check_protocol = os.environ.get("HEALTH_CHECK_PROTOCOL", "https").lower()
    wait_seconds = int(os.environ.get("WAIT_SECONDS", "30"))

    primary_full_url = f"{health_check_protocol}://{primary_url}{health_check_path}"
    dr_full_url = f"{health_check_protocol}://{dr_url}{health_check_path}"

    results = {
        "primary_check": None,
        "dr_check": None,
        "wait_seconds": wait_seconds,
        "timestamp": int(time.time()),
    }

    try:
        results["primary_check"] = _check_endpoint(primary_full_url)

        _wait(wait_seconds)

        results["dr_check"] = _check_endpoint(dr_full_url)

        return {
            "statusCode": 200,
            "body": json.dumps(
                {
                    "message": "DR synthetic test completed successfully",
                    "results": results,
                }
            ),
        }

    except Exception as exc:
        return {
            "statusCode": 500,
            "body": json.dumps(
                {
                    "message": "DR synthetic test failed",
                    "error": str(exc),
                    "results": results,
                }
            ),
        }
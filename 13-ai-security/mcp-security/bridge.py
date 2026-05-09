import os
import sys
import json
import urllib.request
import urllib.parse
import ssl

# Load environment variables (simple fallback for lab environments)
def get_config():
    config = {
        "api_key": os.getenv("OBSIDIAN_API_KEY"),
        "url": os.getenv("OBSIDIAN_URL", "https://127.0.0.1:27124"),
    }
    # Attempt to read .env manually if not in environment
    if not config["api_key"] and os.path.exists(".env"):
        with open(".env", "r") as f:
            for line in f:
                if line.startswith("OBSIDIAN_API_KEY="):
                    config["api_key"] = line.split("=")[1].strip()
                if line.startswith("OBSIDIAN_URL="):
                    config["url"] = line.split("=")[1].strip()
    return config

def call_api(endpoint, method="GET", data=None, headers=None):
    config = get_config()
    if not config["api_key"]:
        print("Error: OBSIDIAN_API_KEY not found. Set it in .env or environment.")
        sys.exit(1)

    url = f"{config['url']}{endpoint}"
    
    default_headers = {
        "Authorization": f"Bearer {config['api_key']}",
        "Content-Type": "text/plain" if method in ["PUT", "POST", "PATCH"] else "application/json"
    }
    if headers:
        default_headers.update(headers)

    # Bypass SSL verification for local self-signed certs (standard for this plugin)
    ctx = ssl.create_default_context()
    ctx.check_hostname = False
    ctx.verify_mode = ssl.CERT_NONE

    req_data = None
    if data:
        if isinstance(data, (dict, list)):
            req_data = json.dumps(data).encode("utf-8")
            default_headers["Content-Type"] = "application/json"
        else:
            req_data = data.encode("utf-8")

    req = urllib.request.Request(url, data=req_data, headers=default_headers, method=method)
    
    try:
        with urllib.request.urlopen(req, context=ctx) as response:
            if response.status == 204:
                return True
            res_body = response.read().decode("utf-8")
            return json.loads(res_body) if res_body else True
    except Exception as e:
        print(f"API Error: {e}")
        return None

def create_note(path, content):
    return call_api(f"/vault/{urllib.parse.quote(path)}", method="PUT", data=content)

def append_to_note(path, content, heading=None):
    headers = {"Operation": "append"}
    if heading:
        headers["Target-Type"] = "heading"
        headers["Target"] = heading
    return call_api(f"/vault/{urllib.parse.quote(path)}", method="PATCH", data=content, headers=headers)

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: bridge.py <command> [args]")
        print("Commands: create <path> <content>, append <path> <content> [heading]")
        sys.exit(1)

    cmd = sys.argv[1]
    if cmd == "create":
        res = create_note(sys.argv[2], sys.argv[3])
        print(f"Result: {res}")
    elif cmd == "append":
        heading = sys.argv[4] if len(sys.argv) > 4 else None
        res = append_to_note(sys.argv[2], sys.argv[3], heading)
        print(f"Result: {res}")

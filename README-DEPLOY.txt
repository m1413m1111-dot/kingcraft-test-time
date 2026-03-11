DEPLOY NOTES (Minecraft Paper + Geyser)

1. Plugin jars
This repo does not include plugin jar files. Add your plugin jars to the /plugins
folder before running. The script install-plugins.ps1 can download some free
plugins for local use, but not all of them.

2. Docker usage (local or VPS)
Build:
  docker build -t kingcraft .
Run:
  docker run -e EULA=TRUE -p 25565:25565 -p 19132:19132/udp kingcraft
Optional env:
  PAPER_VERSION=1.21.1
  PAPER_BUILD=latest
  PAPER_JAR_URL=https://...
  JAVA_OPTS="...your flags..."

3. Railway
Railway supports a TCP proxy for raw TCP services. Java edition uses TCP 25565
and should work with the TCP proxy. Bedrock requires UDP 19132, which Railway
does not document as supported.

4. Render
Render web services are HTTP/HTTPS only and do not expose raw TCP/UDP. Render is
not suitable for public Minecraft servers.

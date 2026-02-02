FROM mcr.microsoft.com/dotnet/aspnet:10.0

# working directory
WORKDIR /app

# copy published files
COPY published/ ./

# Entry point
ENTRYPOINT [ "dotnet", "hello-docker.dll" ]




